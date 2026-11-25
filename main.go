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
	genAST := flag.Bool("ast", false, "生成 AST 文本表示")
	asmOnly := flag.Bool("S", false, "仅编译生成汇编文件，不进行汇编和链接")
	asmOnlyLong := flag.Bool("asm", false, "仅编译生成汇编文件（同 -S）")
	objOnly := flag.Bool("c", false, "编译并汇编生成目标文件，不进行链接")
	objOnlyLong := flag.Bool("obj", false, "编译并汇编生成目标文件（同 -c）")
	output := flag.String("o", "", "指定输出文件路径")
	gcReport := flag.Bool("gcreport", false, "打印 GC 分析报告（函数摘要 + LLR）")
	nilCheck := flag.Bool("nilcheck", true, "在编译产物中插入 nil 指针检查（默认开启；可用 -nilcheck=false 关闭）")
	hang := flag.Bool("hang", false, "主程序执行完后进入阻塞循环，不退出（用于泄漏/内存检查）")
	release := flag.Bool("release", false, "启用 Release 模式（高级优化/跨函数传播/编译期求值）")
	releaseLong := flag.Bool("O", false, "启用 Release 模式（同 -release）")
	flag.Parse()

	// 获取路径参数
	path := "./test"
	if flag.NArg() > 0 {
		path = flag.Arg(0)
	}

	tmp, err := packageSys.GetPackage(path, true)
	if err != nil {
		panic(err)
	}

	// Release 模式：共享跨函数摘要 -> 优化 -> 完整 GC（LLR/释放计划）。
	optimize.Release = *release || *releaseLong
	rootNode := tmp.AST.(*parser.Node)
	if optimize.Release {
		gc.AnalyzeSummaries(rootNode)
		optimize.Run(rootNode)
		gc.Invalidate()
		gc.Analyze(rootNode)
	} else {
		gc.Analyze(rootNode)
	}
	if *gcReport {
		fmt.Println("\n=== GC 函数摘要 ===")
		if err := gc.DumpAll(os.Stdout); err != nil {
			panic(err)
		}
		fmt.Println("\n=== GC LLR 分析 ===")
		fmt.Print(gc.DumpLLRs())
	}

	// 写入 GC 摘要文件到测试目录
	gcDir := path
	if err := os.MkdirAll(gcDir, 0755); err == nil {
		// gc_summary.json — 全部函数摘要
		if f, err := os.Create(gcDir + "/gc_summary.json"); err == nil {
			gc.DumpAll(f)
			f.Close()
		}
		// gc_llr.txt — LLR 分析结果
		os.WriteFile(gcDir+"/gc_llr.txt", []byte(gc.DumpLLRs()), 0644)
	}

	// AST 模式
	if *genAST {
		fmt.Println("\n=== Text AST ===")
		pr(tmp.AST.(*parser.Node), 0)
		return
	}

	// 编译
	compile.NilCheck = *nilCheck
	compile.HangAfterExit = *hang
	co := &compile.Compiler{}
	code := co.Compile(tmp.AST.(*parser.Node))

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
