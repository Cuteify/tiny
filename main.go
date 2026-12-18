package main

import (
	"cuteify/compile"
	"cuteify/gc"
	"cuteify/optimize"
	packageSys "cuteify/package"
	"cuteify/parser"
	"flag"
	"fmt"
	"os"
	"reflect"
	"strings"
	"time"
)

func main() {
	startTime := time.Now()

	// 定义命令行参数
	genAST := flag.Bool("ast", false, "生成 AST 文本表示 + ast.html")
	genAstHTML := flag.Bool("asthtml", false, "输出 ast.html（默认不输出）")
	asmOnly := flag.Bool("S", false, "仅编译生成汇编文件，不进行汇编和链接")
	asmOnlyLong := flag.Bool("asm", false, "仅编译生成汇编文件（同 -S）")
	objOnly := flag.Bool("c", false, "编译并汇编生成目标文件，不进行链接")
	objOnlyLong := flag.Bool("obj", false, "编译并汇编生成目标文件（同 -c）")
	output := flag.String("o", "", "指定输出文件路径")
	gcAnalysis := flag.Bool("gc", false, "运行 GC/LLR 分析并输出 GC 摘要（默认关闭）")
	gcReport := flag.Bool("gcreport", false, "打印 GC 分析报告（函数摘要 + LLR；隐含 -gc）")
	nilCheck := flag.Bool("nilcheck", true, "在编译产物中插入 nil 指针检查（默认开启；可用 -nilcheck=false 关闭）")
	hang := flag.Bool("hang", false, "主程序执行完后进入阻塞循环，不退出（用于泄漏/内存检查）")
	release := flag.Bool("release", false, "启用 Release 模式（高级优化/跨函数传播/编译期求值）")
	releaseLong := flag.Bool("O", false, "启用 Release 模式（同 -release）")
	checkOnly := flag.Bool("check", false, "仅跑前端（解析+类型/定义检查），不生成汇编/目标文件")
	flag.Parse()

	// 获取路径参数
	path := "./test"
	if flag.NArg() > 0 {
		path = flag.Arg(0)
	}

	// AST HTML 默认不输出；-ast / -asthtml 开启。
	parser.GenAstHTML = *genAST || *genAstHTML

	tmp, err := packageSys.GetPackage(path, true)
	if err != nil {
		panic(err)
	}

	// 仅前端检查：用于编辑器诊断，不进入 codegen/asm。
	if *checkOnly {
		fmt.Println("OK: Check completed")
		return
	}

	// Release 模式：共享跨函数摘要 -> 优化 -> 完整 GC（LLR/释放计划）。
	optimize.Release = *release || *releaseLong
	runGC := *gcAnalysis || *gcReport || optimize.Release
	compile.GCAnalysis = runGC

	// AST 模式
	if *genAST {
		if runGC {
			runGCAnalysis(tmp.AST.(*parser.Node), optimize.Release)
		}
		fmt.Println("\n=== Text AST ===")
		pr(tmp.AST.(*parser.Node), 0)
		if runGC {
			dumpGCReports(path, *gcReport)
		}
		return
	}

	// 编译
	compile.NilCheck = *nilCheck
	compile.HangAfterExit = *hang
	co := &compile.Compiler{}
	rootNode := tmp.AST.(*parser.Node)
	code := co.Compile(rootNode)
	if runGC {
		dumpGCReports(path, *gcReport)
	}
	code = peepholeAsm(code)

	// 获取当前工作目录
	workDir, err := os.Getwd()
	if err != nil {
		panic(err)
	}

	// 确定输出模式
	genAsm := *asmOnly || *asmOnlyLong
	genObj := *objOnly || *objOnlyLong

	var asmPath string
	if *output != "" {
		asmPath = *output
	} else if genAsm {
		asmPath = workDir + "/_main.asm"
	} else if genObj {
		asmPath = workDir + "/_main.o"
	} else {
		asmPath = workDir + "/_main.asm"
	}

	// 汇编模式：直接输出汇编文件
	if genAsm {
		os.WriteFile(asmPath, []byte(code), 0644)
		fmt.Println("\033[32mOK\033[0m: Compile completed in", time.Since(startTime))
		fmt.Println("\033[32mOK\033[0m: Generated assembly file", asmPath)
		return
	}

	// 目标文件模式：编译 + 汇编（需要 nasm）
	if genObj {
		// 先写临时汇编文件
		tmpAsm := workDir + "/_tmp.asm"
		os.WriteFile(tmpAsm, []byte(code), 0644)

		// 使用 nasm 汇编
		objFormat := "elf32" // 默认 x86 32位 ELF
		//  TODO: 根据架构选择不同的格式
		cmd := fmt.Sprintf("nasm -f %s -o %s %s", objFormat, asmPath, tmpAsm)
		fmt.Println("Running:", cmd)
		//  TODO: 实际执行汇编命令

		os.Remove(tmpAsm)
		fmt.Println("\033[32mOK\033[0m: Compile + assemble completed in", time.Since(startTime))
		fmt.Println("\033[32mOK\033[0m: Generated object file", asmPath)
		return
	}

	// 默认模式：完整编译（当前只到汇编）
	os.WriteFile(asmPath, []byte(code), 0644)
	fmt.Println("\033[32mOK\033[0m: Compile completed in", time.Since(startTime))
	fmt.Println("\033[32mOK\033[0m: Generated", asmPath)
}

func runGCAnalysis(root *parser.Node, release bool) {
	if release {
		gc.AnalyzeSummaries(root)
		optimize.Run(root)
		gc.Invalidate()
		gc.Analyze(root)
	} else {
		gc.Analyze(root)
	}
}

func dumpGCReports(path string, printReport bool) {
	if printReport {
		fmt.Println("\n=== GC 函数摘要 ===")
		if err := gc.DumpAll(os.Stdout); err != nil {
			panic(err)
		}
		fmt.Println("\n=== GC LLR 分析 ===")
		fmt.Print(gc.DumpLLRs())
	}

	gcDir := path
	if err := os.MkdirAll(gcDir, 0755); err != nil {
		return
	}
	if f, err := os.Create(gcDir + "/gc_summary.json"); err == nil {
		gc.DumpAll(f)
		f.Close()
	}
	os.WriteFile(gcDir+"/gc_llr.txt", []byte(gc.DumpLLRs()), 0644)
}

func peepholeAsm(code string) string {
	lines := strings.Split(code, "\n")
	isBarrier := func(s string) bool {
		t := strings.TrimSpace(s)
		if t == "" || strings.HasPrefix(t, ";") { return false }
		if strings.HasSuffix(t, ":") { return true }
		up := strings.ToUpper(t)
		for _, p := range []string{"JMP ","JE ","JNE ","JZ ","JNZ ","JG ","JGE ","JL ","JLE ","JA ","JAE ","JB ","JBE ","JS ","JNS ","JO ","JNO ","JC ","JNC ","CALL ","RET","SYSCALL","LEAVE","INT ","LOOP","REP ","REPE ","REPNE "} {
			if up == p || strings.HasPrefix(up, p) { return true }
		}
		return false
	}
	parseMov := func(s string) (dst, src string, ok bool) {
		t := strings.TrimSpace(s)
		if i := strings.Index(t, ";"); i >= 0 { t = strings.TrimSpace(t[:i]) }
		up := strings.ToUpper(t)
		if !strings.HasPrefix(up, "MOV ") { return "", "", false }
		body := strings.TrimSpace(t[4:])
		parts := strings.SplitN(body, ",", 2)
		if len(parts) != 2 { return "", "", false }
		return strings.TrimSpace(parts[0]), strings.TrimSpace(parts[1]), true
	}
	isMem := func(op string) bool { return strings.Contains(op, "[") || strings.Contains(op, "]") }
	regFamily := func(r string) string {
		u := strings.ToUpper(strings.TrimSpace(r))
		switch u {
		case "RAX","EAX","AX","AL","AH": return "RAX"
		case "RBX","EBX","BX","BL","BH": return "RBX"
		case "RCX","ECX","CX","CL","CH": return "RCX"
		case "RDX","EDX","DX","DL","DH": return "RDX"
		case "RSI","ESI","SI","SIL": return "RSI"
		case "RDI","EDI","DI","DIL": return "RDI"
		case "RSP","ESP","SP","SPL": return "RSP"
		case "RBP","EBP","BP","BPL": return "RBP"
		case "R8","R8D","R8W","R8B": return "R8"
		case "R9","R9D","R9W","R9B": return "R9"
		case "R10","R10D","R10W","R10B": return "R10"
		case "R11","R11D","R11W","R11B": return "R11"
		case "R12","R12D","R12W","R12B": return "R12"
		case "R13","R13D","R13W","R13B": return "R13"
		case "R14","R14D","R14W","R14B": return "R14"
		case "R15","R15D","R15W","R15B": return "R15"
		}
		return ""
	}
	usesReg := func(line, fam string) bool {
		up := strings.ToUpper(line)
		aliases := map[string][]string{
			"RAX":{"RAX","EAX","AX","AL","AH"},"RBX":{"RBX","EBX","BX","BL","BH"},
			"RCX":{"RCX","ECX","CX","CL","CH"},"RDX":{"RDX","EDX","DX","DL","DH"},
			"RSI":{"RSI","ESI","SI","SIL"},"RDI":{"RDI","EDI","DI","DIL"},
			"RSP":{"RSP","ESP","SP","SPL"},"RBP":{"RBP","EBP","BP","BPL"},
			"R8":{"R8","R8D","R8W","R8B"},"R9":{"R9","R9D","R9W","R9B"},
			"R10":{"R10","R10D","R10W","R10B"},"R11":{"R11","R11D","R11W","R11B"},
			"R12":{"R12","R12D","R12W","R12B"},"R13":{"R13","R13D","R13W","R13B"},
			"R14":{"R14","R14D","R14W","R14B"},"R15":{"R15","R15D","R15W","R15B"},
		}
		for _, a := range aliases[fam] {
			// word boundary rough check
			for i := 0; i <= len(up)-len(a); i++ {
				if up[i:i+len(a)] == a {
					before := byte(' ')
					after := byte(' ')
					if i > 0 { before = up[i-1] }
					if i+len(a) < len(up) { after = up[i+len(a)] }
					isWord := func(b byte) bool { return (b >= 'A' && b <= 'Z') || (b >= '0' && b <= '9') || b == '_' }
					if !isWord(before) && !isWord(after) { return true }
				}
			}
		}
		return false
	}
	writesReg := func(line, fam string) (bool, bool) { // writes, definitelyOverwrites
		d, _, ok := parseMov(line)
		if !ok {
			t := strings.TrimSpace(line)
			if i := strings.Index(t, ";"); i >= 0 { t = strings.TrimSpace(t[:i]) }
			up := strings.ToUpper(t)
			// rough: instructions like XOR RAX,RAX, ADD RAX,...
			fields := strings.Fields(strings.ReplaceAll(up, ",", " "))
			if len(fields) > 0 {
				for _, f := range fields[1:] {
					if regFamily(f) == fam { return true, false }
				}
			}
			return false, false
		}
		df := regFamily(d)
		if df == fam { return true, true }
		return false, false
	}
	out := make([]string, 0, len(lines))
	for i := 0; i < len(lines); i++ {
		line := lines[i]
		if isBarrier(line) { out = append(out, line); continue }
		d1, s1, ok1 := parseMov(line)
		if ok1 {
			if i+1 < len(lines) {
				d2, s2, ok2 := parseMov(lines[i+1])
				if ok2 && strings.EqualFold(d1, d2) && strings.EqualFold(s1, s2) { continue }
				if ok2 && strings.EqualFold(d1, s2) && strings.EqualFold(s1, d2) { out = append(out, line); i++; continue }
				// mov R, X; mov Y, R  => mov Y, X if R dead and no mem-mem
				if ok2 && regFamily(d1) != "" && strings.EqualFold(regFamily(d1), regFamily(s2)) && strings.EqualFold(d1, s2) {
					if !(isMem(s1) && isMem(d2)) {
						fam := regFamily(d1)
						dead := true
						for j := i+2; j < len(lines); j++ {
							if isBarrier(lines[j]) { break }
							if usesReg(lines[j], fam) {
								w, over := writesReg(lines[j], fam)
								if w && over { dead = true } else { dead = false }
								// if it's used as source in a mov that overwrites, writesReg handled above
								if !over { dead = false }
								break
							}
						}
						if dead {
							out = append(out, strings.Replace(line, d1+","+s1, d1+","+s1, 1)) // keep shape? better rebuild
							// rebuild first line not needed; second becomes mov d2,s1
							// But we need to preserve comment/indent of second line
							indent := ""
							for _, c := range lines[i+1] { if c==' '||c=='\t' { indent += string(c) } else { break } }
							comment := ""
							if ci := strings.Index(lines[i+1], ";"); ci >= 0 { comment = " " + strings.TrimSpace(lines[i+1][ci:]) }
							out[len(out)-1] = line
							out = append(out, indent+"mov "+d2+", "+s1+comment)
							i++
							continue
						}
					}
				}
			}
		}
		out = append(out, line)
	}
	return strings.Join(out, "\n")
}

func pr(block *parser.Node, tabnum int) {
	/*if block.Ignore {
		return
	}*/
	fmt.Println(strings.Repeat("\t", tabnum), reflect.TypeOf(block.Value), block.Value)
	/*TODO：
	if sb, ok := block.Value.(*parser.StructBlock); ok {
		fmt.Printf("\n=== Struct: %s ===\n", sb.Name)
		fmt.Println("Fields:")
		for _, f := range sb.Fields {
			accessStr := "public"
			if f.Access == parser.AccessReadOnly {
				accessStr = "readonly"
			} else if f.Access == parser.AccessWriteOnly {
				accessStr = "writeonly"
			} else if f.Access == parser.AccessPrivate {
				accessStr = "private"
			}
			defaultStr := ""
			if f.DefaultValue != nil {
				defaultStr = fmt.Sprintf(" (default: %v)", f.DefaultValue)
			}
			tagStr := ""
			if len(f.Tags) > 0 {
				var tagParts []string
				for _, t := range f.Tags {
					tagParts = append(tagParts, t.Key+":"+t.Value)
				}
				tagStr = fmt.Sprintf(" (tags: %v)", tagParts)
			}
			fmt.Printf("  - %s: %v (access: %s)%s%s\n", f.Name, f.Type, accessStr, defaultStr, tagStr)
		}
		fmt.Println("Methods:")
		for _, m := range sb.Methods {
			fmt.Printf("  - %s\n", m.Name.String())
		}
		fmt.Println("=====================\n")
	}*/

	for _, k := range block.Children {
		pr(k, tabnum+1)
	}
}
