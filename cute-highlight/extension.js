'use strict';

const vscode = require('vscode');
const childProcess = require('child_process');
const fs = require('fs');
const os = require('os');
const path = require('path');

const KEYWORDS = [
  ['fn', '声明函数、方法、闭包'],
  ['var', '声明变量'],
  ['const', '声明常量'],
  ['let', '声明变量（兼容写法）'],
  ['type', '声明别名、结构体、接口或新类型'],
  ['struct', '声明结构体'],
  ['interface', '声明接口'],
  ['enum', '声明枚举'],
  ['if', '条件分支'],
  ['else', '条件分支的否定分支'],
  ['for', '循环；支持普通 for 和单变量 range'],
  ['while', 'while 条件循环'],
  ['switch', 'switch 分支'],
  ['case', 'switch case'],
  ['default', 'switch default'],
  ['fallthrough', '进入下一个 case'],
  ['break', '退出循环或 switch'],
  ['continue', '进入下一次循环'],
  ['range', '遍历；当前可靠形式为单变量索引'],
  ['ret', '返回；return 是等价写法'],
  ['return', '返回；ret 是等价写法'],
  ['nil', '空指针常量'],
  ['true', '布尔真值'],
  ['false', '布尔假值'],
  ['self', '值接收者'],
  ['&self', '指针接收者'],
  ['import', '导入包'],
  ['build', '编译指令'],
  ['defer', '关键字保留'],
  ['try', '关键字保留'],
  ['except', '关键字保留'],
  ['finally', '关键字保留'],
];

const TYPES = [
  ['int', '架构字长整数'],
  ['uint', '架构字长无符号整数'],
  ['i8', '8 位有符号整数'],
  ['i16', '16 位有符号整数'],
  ['i32', '32 位有符号整数'],
  ['i64', '64 位有符号整数'],
  ['u8', '8 位无符号整数'],
  ['u16', '16 位无符号整数'],
  ['u32', '32 位无符号整数'],
  ['u64', '64 位无符号整数'],
  ['byte', '单字节；字符串索引返回 byte'],
  ['bool', '布尔类型'],
  ['f32', '32 位浮点'],
  ['f64', '64 位浮点'],
  ['string', '字符串'],
  ['ptr', '原始地址指针'],
  ['error', '内建错误接口'],
  ['rune', 'i32 别名'],
  ['fn', '函数类型'],
  ['map', 'map 类型；写法 map[K]V'],
  ['[]', '切片；写法 []T'],
  ['*', '指针；写法 *T'],
  ['[]int', 'int 切片'],
  ['[]string', 'string 切片'],
  ['map[string]int', 'string→int map'],
  ['*int', 'int 指针']
];

const BUILTINS = [
  ['len', 'len(x) 返回 string/list/map 长度'],
  ['cap', 'cap(x) 返回 string/list 容量'],
  ['copy', 'copy(dst, src) 复制元素并返回数量'],
  ['new', 'new(T, v...) 堆分配并返回 *T'],
  ['newRC', 'newRC(T, v...) RC 分配'],
  ['sizeof', 'sizeof[T]() 返回类型大小；必须带括号'],
  ['unsafe.cast', 'unsafe.cast[T](x) 位级重解释，不是数值转换'],
  ['print', 'print(s) 输出'],
  ['println', 'println(s) 输出一行'],
  ['panic', 'panic(msg) 终止并报告错误'],
  ['int', 'int(x) 显式数值转换'],
  ['i8', 'i8(x) 显式数值转换'],
  ['i16', 'i16(x) 显式数值转换'],
  ['i32', 'i32(x) 显式数值转换'],
  ['i64', 'i64(x) 显式数值转换'],
  ['u8', 'u8(x) 显式数值转换'],
  ['u16', 'u16(x) 显式数值转换'],
  ['u32', 'u32(x) 显式数值转换'],
  ['u64', 'u64(x) 显式数值转换'],
  ['uint', 'uint(x) 显式数值转换'],
  ['f32', 'f32(x) 显式数值转换'],
  ['f64', 'f64(x) 显式数值转换'],
  ['byte', 'byte(x) 显式数值转换'],
  ['string', 'string 类型；不把其它类型隐式转为 string']
];

const SNIPPETS = [
  {
    label: 'fn',
    detail: 'Cuteify function snippet',
    documentation: '声明函数',
    insertText: 'fn ${1:name}() {\n    ${0}\n}'
  },
  {
    label: 'fn-int',
    detail: 'Cuteify int function snippet',
    documentation: '声明 int 参数与返回值的函数',
    insertText: 'fn ${1:name}(${2:arg}: int) int {\n    ret ${3:0}\n}'
  },
  {
    label: 'main',
    detail: 'Cuteify main snippet',
    documentation: '程序入口',
    insertText: 'fn main() int {\n    ret 0\n}'
  },
  {
    label: 'if',
    detail: 'Cuteify if snippet',
    documentation: '条件分支',
    insertText: 'if ${1:condition} {\n    ${0}\n}'
  },
  {
    label: 'if-else',
    detail: 'Cuteify if / else snippet',
    documentation: '条件分支',
    insertText: 'if ${1:condition} {\n    ${2}\n} else {\n    ${0}\n}'
  },
  {
    label: 'for',
    detail: 'Cuteify for snippet',
    documentation: 'for i := 0; i < n; i = i + 1',
    insertText: 'for i := 0; i < ${1:n}; i = i + 1 {\n    ${0}\n}'
  },
  {
    label: 'for-range',
    detail: 'Cuteify range snippet',
    documentation: '单变量 range；i 是索引',
    insertText: 'for i := range ${1:list} {\n    ${0}\n}'
  },
  {
    label: 'switch',
    detail: 'Cuteify switch snippet',
    documentation: 'switch / case / default',
    insertText: 'switch ${1:value} {\ncase ${2:1}:\n    ${0}\ndefault:\n}'
  },
  {
    label: 'var',
    detail: 'Cuteify var snippet',
    documentation: '声明带类型的变量',
    insertText: 'var ${1:name}: ${2:int} = ${3:value}'
  },
  {
    label: 'const',
    detail: 'Cuteify const snippet',
    documentation: '声明常量',
    insertText: 'const ${1:name}: ${2:int} = ${3:value}'
  },
  {
    label: 'struct',
    detail: 'Cuteify struct snippet',
    documentation: '声明结构体',
    insertText: 'struct ${1:Name} {\n    ${2:field}: ${3:int}\n}'
  },
  {
    label: 'enum',
    detail: 'Cuteify enum snippet',
    documentation: '声明枚举',
    insertText: 'enum ${1:Name} { ${2:Value} }'
  },
  {
    label: 'type',
    detail: 'Cuteify type alias snippet',
    documentation: '声明别名',
    insertText: 'type ${1:Name} = ${2:int}'
  },
  {
    label: 'import',
    detail: 'Cuteify import snippet',
    documentation: '导入包',
    insertText: 'import "${1:std:console}"'
  }
];

const HOVER = new Map();
for (const [name, description] of KEYWORDS) HOVER.set(name, `**Cuteify keyword**\n\n${description}`);
for (const [name, description] of TYPES) {
  if (!HOVER.has(name)) HOVER.set(name, `**Cuteify type**\n\n${description}`);
}
for (const [name, description] of BUILTINS) {
  if (!HOVER.has(name)) HOVER.set(name, `**Cuteify built-in**\n\n\`${name}\`: ${description}`);
}

function makeCompletion(label, kind, detail, documentation) {
  const item = new vscode.CompletionItem(label, kind);
  if (detail) item.detail = detail;
  if (documentation) item.documentation = new vscode.MarkdownString(documentation);
  return item;
}

function makeSnippet(snippet) {
  const item = makeCompletion(snippet.label, vscode.CompletionItemKind.Snippet, snippet.detail, snippet.documentation);
  item.insertText = new vscode.SnippetString(snippet.insertText);
  return item;
}

function lineRange(line, lineNumber) {
  const start = new vscode.Range(lineNumber, 0, lineNumber, line.length);
  return start;
}

function selectionOn(line, lineNumber, name) {
  const character = Math.max(0, line.indexOf(name));
  const range = new vscode.Range(lineNumber, character, lineNumber, character + name.length);
  return range;
}

function documentSymbols(document) {
  const symbols = [];
  const source = typeof document.getText === 'function' ? document.getText() : '';
  const lines = source.split(/\r?\n/);

  function add(name, kind, lineNumber, line, detail) {
    if (!name) return;
    const fullRange = lineRange(line, lineNumber);
    const selectionRange = selectionOn(line, lineNumber, name);
    const symbol = new vscode.DocumentSymbol(name, detail || '', kind, fullRange, selectionRange);
    symbols.push(symbol);
  }

  for (let lineNumber = 0; lineNumber < lines.length; lineNumber++) {
    const line = lines[lineNumber];
    let match;

    match = line.match(/^\s*fn\s+([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)?)/);
    if (match) {
      const qualifiedName = match[1];
      const name = qualifiedName.includes('.') ? qualifiedName.split('.').pop() : qualifiedName;
      add(name, vscode.SymbolKind.Function, lineNumber, line, qualifiedName);
      continue;
    }

    match = line.match(/^\s*type\s+([A-Za-z_][A-Za-z0-9_]*)/);
    if (match) {
      const name = match[1];
      const kind = /\bstruct\b/.test(line)
        ? vscode.SymbolKind.Struct
        : /\binterface\b/.test(line)
          ? vscode.SymbolKind.Interface
          : vscode.SymbolKind.Class;
      add(name, kind, lineNumber, line, 'type');
      continue;
    }

    match = line.match(/^\s*struct\s+([A-Za-z_][A-Za-z0-9_]*)/);
    if (match) {
      add(match[1], vscode.SymbolKind.Struct, lineNumber, line, 'struct');
      continue;
    }

    match = line.match(/^\s*interface\s+([A-Za-z_][A-Za-z0-9_]*)/);
    if (match) {
      add(match[1], vscode.SymbolKind.Interface, lineNumber, line, 'interface');
      continue;
    }

    match = line.match(/^\s*enum\s+([A-Za-z_][A-Za-z0-9_]*)/);
    if (match) {
      add(match[1], vscode.SymbolKind.Enum, lineNumber, line, 'enum');
      continue;
    }

    match = line.match(/^\s*(var|const|let)\s+([A-Za-z_][A-Za-z0-9_]*)/);
    if (match) {
      const kind = match[1] === 'const' ? vscode.SymbolKind.Constant : vscode.SymbolKind.Variable;
      add(match[2], kind, lineNumber, line, match[1]);
    }
  }

  return symbols;
}

function symbolsFromSource(source, detailPrefix) {
  const fake = { getText() { return String(source || ''); } };
  return documentSymbols(fake).map(symbol => ({ symbol, detailPrefix: detailPrefix || '包内' }));
}

function packageSymbols(document) {
  const out = [];
  const seen = new Set();
  for (const symbol of documentSymbols(document)) {
    seen.add(symbol.name);
    out.push({ symbol, detailPrefix: '当前文档' });
  }
  const sourcePath = document && document.fileName;
  if (!sourcePath || sourcePath === 'Untitled' || !fs.existsSync(sourcePath)) return out;
  try {
    const dir = path.dirname(sourcePath);
    for (const entry of fs.readdirSync(dir)) {
      if (!/\.cute$/i.test(entry)) continue;
      const src = path.join(dir, entry);
      if (src === sourcePath || !fs.statSync(src).isFile()) continue;
      const text = fs.readFileSync(src, 'utf8');
      for (const item of symbolsFromSource(text, `包内: ${entry}`)) {
        if (seen.has(item.symbol.name)) continue;
        seen.add(item.symbol.name);
        out.push(item);
      }
    }
  } catch (_) { /* ignore */ }
  return out;
}

function documentCompletions(document) {
  return packageSymbols(document).map(({ symbol, detailPrefix }) => {
    let kind = vscode.CompletionItemKind.Variable;
    if (symbol.kind === vscode.SymbolKind.Function) kind = vscode.CompletionItemKind.Function;
    else if (symbol.kind === vscode.SymbolKind.Constant) kind = vscode.CompletionItemKind.Constant;
    else if (
      symbol.kind === vscode.SymbolKind.Class ||
      symbol.kind === vscode.SymbolKind.Struct ||
      symbol.kind === vscode.SymbolKind.Enum ||
      symbol.kind === vscode.SymbolKind.Interface
    ) kind = vscode.CompletionItemKind.Class;
    const detail = detailPrefix === '当前文档'
      ? `当前文档: ${symbol.detail || symbol.name}`
      : `${detailPrefix}: ${symbol.detail || symbol.name}`;
    return makeCompletion(symbol.name, kind, detail);
  });
}

function completionProvider() {
  return {
    provideCompletionItems(document) {
      const keywordItems = KEYWORDS.map(([name, description]) => makeCompletion(name, vscode.CompletionItemKind.Keyword, 'Cuteify keyword', description));
      const typeItems = TYPES.map(([name, description]) => makeCompletion(name, vscode.CompletionItemKind.TypeParameter, 'Cuteify type', description));
      const builtinItems = BUILTINS.map(([name, description]) => makeCompletion(name, vscode.CompletionItemKind.Function, 'Cuteify built-in', description));
      const snippetItems = SNIPPETS.map(makeSnippet);
      return [...keywordItems, ...typeItems, ...builtinItems, ...snippetItems, ...documentCompletions(document)];
    }
  };
}

function hoverProvider() {
  return {
    provideHover(document, position) {
      if (!document || typeof document.getWordRangeAtPosition !== 'function') return undefined;
      const range = document.getWordRangeAtPosition(position, /[A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)?|&self/);
      if (!range) return undefined;
      const word = document.getText(range);
      const shortName = word.includes('.') ? word.split('.').pop() : word;
      const contents = HOVER.get(word) || HOVER.get(shortName);
      if (contents) return new vscode.Hover(new vscode.MarkdownString(contents), range);

      const source = typeof document.getText === 'function' ? document.getText() : '';
      const sig = parseFunctionSignatures(source).get(word) || parseFunctionSignatures(source).get(shortName);
      if (sig) return new vscode.Hover(new vscode.MarkdownString(`**Cuteify function**\n\n\`${sig.label}\``), range);
      for (const extra of readSiblingSources(document)) {
        const found = parseFunctionSignatures(extra).get(word) || parseFunctionSignatures(extra).get(shortName);
        if (found) return new vscode.Hover(new vscode.MarkdownString(`**Cuteify function**\n\n\`${found.label}\``), range);
      }
      return undefined;
    }
  };
}

function symbolProvider() {
  return {
    provideDocumentSymbols(document) {
      return documentSymbols(document);
    }
  };
}

const BUILTIN_SIGNATURES = new Map([
  ['len', { label: 'len(x)', params: ['x: string|list|map'], doc: '返回 string/list/map 长度。' }],
  ['cap', { label: 'cap(x)', params: ['x: string|list'], doc: '返回 string/list 容量。' }],
  ['copy', { label: 'copy(dst, src)', params: ['dst', 'src'], doc: '复制元素并返回数量。' }],
  ['new', { label: 'new(T, v...)', params: ['T: type', 'v...: init values'], doc: '堆分配并返回 *T。' }],
  ['newRC', { label: 'newRC(T, v...)', params: ['T: type', 'v...: init values'], doc: 'RC 分配并返回 *T。' }],
  ['sizeof', { label: 'sizeof[T]()', params: [], doc: '返回类型大小；必须写成 sizeof[T]()。' }],
  ['unsafe.cast', { label: 'unsafe.cast[T](x)', params: ['T: target type', 'x: value'], doc: '位级重解释，不是数值转换。' }],
  ['print', { label: 'print(s)', params: ['s'], doc: '输出到控制台。' }],
  ['println', { label: 'println(s)', params: ['s'], doc: '输出一行。' }],
  ['panic', { label: 'panic(msg)', params: ['msg'], doc: '终止并报告错误。' }],
  ['int', { label: 'int(x)', params: ['x: number'], doc: '显式数值转换为 int。' }],
  ['i8', { label: 'i8(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['i16', { label: 'i16(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['i32', { label: 'i32(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['i64', { label: 'i64(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['u8', { label: 'u8(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['u16', { label: 'u16(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['u32', { label: 'u32(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['u64', { label: 'u64(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['uint', { label: 'uint(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['f32', { label: 'f32(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['f64', { label: 'f64(x)', params: ['x: number'], doc: '显式数值转换。' }],
  ['byte', { label: 'byte(x)', params: ['x: number'], doc: '显式数值转换。' }]
]);

function parseFunctionSignatures(source) {
  const sigs = new Map();
  const text = String(source || '');
  const re = /^\s*fn\s+([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)?)\s*(\[[^\]]*\])?\s*\(([^)]*)\)\s*([^\{]*)/gm;
  let m;
  while ((m = re.exec(text))) {
    const name = m[1];
    const generic = m[2] || '';
    const paramsRaw = (m[3] || '').trim();
    const ret = (m[4] || '').trim();
    const params = paramsRaw ? paramsRaw.split(',').map(s => s.trim()).filter(Boolean) : [];
    const label = `fn ${name}${generic}(${params.join(', ')})${ret ? ' ' + ret : ''}`;
    const sig = { label, params, doc: ret ? `返回 ${ret}` : '无返回值声明' };
    sigs.set(name, sig);
    const short = name.includes('.') ? name.split('.').pop() : name;
    if (!sigs.has(short)) sigs.set(short, sig);
  }
  return sigs;
}

function signatureAtPosition(document, position) {
  const line = document.lineAt ? document.lineAt(position.line).text : '';
  const prefix = line.slice(0, position.character);
  // 找最近的未闭合调用
  let depth = 0;
  let nameEnd = -1;
  for (let i = prefix.length - 1; i >= 0; i--) {
    const ch = prefix[i];
    if (ch === ')') depth++;
    else if (ch === '(') {
      if (depth === 0) { nameEnd = i; break; }
      depth--;
    }
  }
  if (nameEnd < 0) return null;
  const before = prefix.slice(0, nameEnd);
  const m = before.match(/([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)?)\s*$/);
  if (!m) return null;
  const name = m[1];
  const argText = prefix.slice(nameEnd + 1);
  let active = 0;
  let inner = 0;
  for (let i = 0; i < argText.length; i++) {
    const ch = argText[i];
    if (ch === '(' || ch === '[' || ch === '{') inner++;
    else if (ch === ')' || ch === ']' || ch === '}') inner = Math.max(0, inner - 1);
    else if (ch === ',' && inner === 0) active++;
  }
  return { name, active };
}

function signatureHelpProvider() {
  return {
    provideSignatureHelp(document, position) {
      const call = signatureAtPosition(document, position);
      if (!call) return undefined;
      const source = typeof document.getText === 'function' ? document.getText() : '';
      const localSigs = parseFunctionSignatures(source);
      let sig = BUILTIN_SIGNATURES.get(call.name) || localSigs.get(call.name) || BUILTIN_SIGNATURES.get(call.name.split('.').pop());
      if (!sig) {
        for (const extra of readSiblingSources(document)) {
          const found = parseFunctionSignatures(extra).get(call.name) || parseFunctionSignatures(extra).get(call.name.split('.').pop());
          if (found) { sig = found; break; }
        }
      }
      if (!sig) return undefined;
      const info = new vscode.SignatureInformation(sig.label, sig.doc || '');
      info.parameters = (sig.params || []).map(p => new vscode.ParameterInformation(p));
      const help = new vscode.SignatureHelp();
      help.signatures = [info];
      help.activeSignature = 0;
      help.activeParameter = Math.min(call.active, Math.max(0, (sig.params || []).length - 1));
      return help;
    }
  };
}

function inlayHintsProvider() {
  return {
    provideInlayHints(document, range) {
      const hints = [];
      const source = typeof document.getText === 'function' ? document.getText() : '';
      const masked = maskCommentsAndStrings(source).split(/\r?\n/);
      const lines = source.split(/\r?\n/);
      const start = range && range.start ? range.start.line : 0;
      const end = range && range.end ? Math.min(range.end.line, lines.length - 1) : lines.length - 1;
      for (let i = start; i <= end; i++) {
        const line = masked[i] || '';
        const rawLine = lines[i] || '';
        // var/const/let name: Type = ...
        let m = line.match(/^\s*(?:var|let|const)\s+([A-Za-z_][A-Za-z0-9_]*)\s*:\s*([A-Za-z_][A-Za-z0-9_\*\[\]]*)\s*=/);
        if (m) {
          // 已有显式类型，不重复提示
          continue;
        }
        // var name := expr  (无显式类型)
        m = line.match(/^(\s*(?:var|let|const)?\s*)([A-Za-z_][A-Za-z0-9_]*)(\s*:=\s*)(.+)$/);
        if (m) {
          const name = m[2];
          if (KEYWORD_NAMES.has(name)) continue;
          // 从原始行取表达式，避免字符串被 mask 后无法识别
          const rawMatch = rawLine.match(/^(\s*(?:var|let|const)?\s*)([A-Za-z_][A-Za-z0-9_]*)(\s*:=\s*)(.+)$/);
          const expr = ((rawMatch ? rawMatch[4] : m[4]) || '').trim();
          let inferred = null;
          if (/^".*"$/.test(expr) || /^`.*`$/.test(expr) || /^'.*'$/.test(expr)) inferred = 'string';
          else if (/^(true|false)\b/.test(expr)) inferred = 'bool';
          else if (/^-?\d+\.\d+/.test(expr)) inferred = 'f64';
          else if (/^-?0x[0-9a-fA-F_]+$/.test(expr) || /^-?0b[01_]+$/.test(expr) || /^-?0o[0-7_]+$/.test(expr) || /^-?\d[\d_]*$/.test(expr)) inferred = 'int';
          else if (/^\[\]/.test(expr)) inferred = 'slice';
          if (inferred) {
            const col = m[1].length + name.length;
            const hint = new vscode.InlayHint(new vscode.Position(i, col), `: ${inferred}`, vscode.InlayHintKind && vscode.InlayHintKind.Type);
            hint.paddingLeft = false;
            hint.paddingRight = true;
            hints.push(hint);
          }
        }
      }
      return hints;
    }
  };
}

function codeActionProvider() {
  return {
    provideCodeActions(document, _range, context) {
      const actions = [];
      const diagnostics = (context && context.diagnostics) || [];
      const source = typeof document.getText === 'function' ? document.getText() : '';
      const lines = source.split(/\r?\n/);
      const known = collectKnownNames(source, readSiblingSources(document));

      for (const d of diagnostics) {
        if (!d || d.source !== DIAGNOSTIC_SOURCE) continue;
        const code = d.code;
        const data = d.data || {};

        if (code === 'unclosed-bracket' && data.close) {
          const action = new vscode.CodeAction(`补上缺失的 ${data.close}`, vscode.CodeActionKind && vscode.CodeActionKind.QuickFix);
          const edit = new vscode.WorkspaceEdit();
          const lineText = lines[data.line] || '';
          const pos = new vscode.Position(data.line, lineText.length);
          edit.insert(document.uri, pos, data.close);
          action.edit = edit;
          action.diagnostics = [d];
          actions.push(action);
        }

        if (code === 'unterminated-string' && data.quote) {
          const action = new vscode.CodeAction(`补上缺失的引号 ${data.quote}`, vscode.CodeActionKind && vscode.CodeActionKind.QuickFix);
          const edit = new vscode.WorkspaceEdit();
          const lineText = lines[data.line] || '';
          edit.insert(document.uri, new vscode.Position(data.line, lineText.length), data.quote);
          action.edit = edit;
          action.diagnostics = [d];
          actions.push(action);
        }

        if (code === 'extra-close') {
          const action = new vscode.CodeAction(`删除多余的 ${data.ch || ''}`.trim(), vscode.CodeActionKind && vscode.CodeActionKind.QuickFix);
          const edit = new vscode.WorkspaceEdit();
          edit.delete(document.uri, new vscode.Range(d.range.start.line, d.range.start.character, d.range.start.line, d.range.start.character + 1));
          action.edit = edit;
          action.diagnostics = [d];
          actions.push(action);
        }

        if (code === 'undefined-name' || code === 'undefined-function') {
          const name = data.name || '';
          const candidates = [];
          for (const k of known) {
            if (!k || k === name) continue;
            if (Math.abs(k.length - name.length) > 3) continue;
            let common = 0;
            const a = k.toLowerCase(); const b = name.toLowerCase();
            for (let i = 0; i < Math.min(a.length, b.length); i++) if (a[i] === b[i]) common++;
            if (common >= Math.max(2, Math.min(a.length, b.length) - 2)) candidates.push(k);
          }
          for (const candidate of candidates.slice(0, 3)) {
            const action = new vscode.CodeAction(`替换为 \`${candidate}\``, vscode.CodeActionKind && vscode.CodeActionKind.QuickFix);
            const edit = new vscode.WorkspaceEdit();
            const len = data.length || name.length || 1;
            edit.replace(document.uri, new vscode.Range(d.range.start.line, d.range.start.character, d.range.start.line, d.range.start.character + len), candidate);
            action.edit = edit;
            action.diagnostics = [d];
            actions.push(action);
          }
        }

        if (code === 'type-mismatch' && data.expected) {
          const lineText = lines[d.range.start.line] || '';
          // 尝试替换显式类型声明 `: actual`
          const actual = data.actual;
          const expected = data.expected;
          if (actual && lineText.includes(': ' + actual)) {
            const action = new vscode.CodeAction(`将声明类型改为 ${expected}`, vscode.CodeActionKind && vscode.CodeActionKind.QuickFix);
            const edit = new vscode.WorkspaceEdit();
            const idx = lineText.indexOf(': ' + actual);
            edit.replace(document.uri, new vscode.Range(d.range.start.line, idx + 2, d.range.start.line, idx + 2 + actual.length), expected);
            action.edit = edit;
            action.diagnostics = [d];
            actions.push(action);
          }
        }
      }
      return actions;
    }
  };
}

// ---------------------------------------------------------------------------
// 诊断：本地语法完整性 + 调用真实编译器的类型/定义检查
// ---------------------------------------------------------------------------

const DIAGNOSTIC_SOURCE = 'Cuteify';
const CHECK_DEBOUNCE_MS = 300;
const COMPILER_TIMEOUT_MS = 4000;
const checkTimers = new Map();
const checkGenerations = new Map();
let missingCompilerWarned = false;

function stripAnsi(text) {
  return String(text || '').replace(/\x1b\[[0-9;]*m/g, '');
}

function diag(line, character, message, severity, lineText, code, data) {
  const start = Math.max(0, character);
  const limit = typeof lineText === 'string' ? lineText.length : start + 1;
  const end = Math.min(start + 1, Math.max(start, limit));
  const diagnostic = new vscode.Diagnostic(new vscode.Range(line, start, line, end), message, severity);
  diagnostic.source = DIAGNOSTIC_SOURCE;
  if (code) diagnostic.code = code;
  if (data) diagnostic.data = data;
  return diagnostic;
}

// 不依赖编译器：括号/字符串/注释是否闭合。先跑这一步，避免编译器在残缺输入上挂死。
function syntaxCompletenessDiagnostics(source) {
  const text = String(source || '');
  const lines = text.split(/\r?\n/);
  const result = [];
  const stack = [];
  const openerFor = { ')': '(', ']': '[', '}': '{' };
  const closerFor = { '(': ')', '[': ']', '{': '}' };
  let line = 0;
  let col = 0;
  let i = 0;
  const n = text.length;

  function push(ln, ch, message, code, data) {
    result.push(diag(ln, ch, message, vscode.DiagnosticSeverity.Error, lines[ln] || '', code, data));
  }

  while (i < n) {
    const c = text[i];

    if (c === '\r') { i++; continue; }
    if (c === '\n') { line++; col = 0; i++; continue; }

    if (c === '/' && text[i + 1] === '/') {
      while (i < n && text[i] !== '\n' && text[i] !== '\r') { i++; col++; }
      continue;
    }

    if (c === '/' && text[i + 1] === '*') {
      const startLine = line;
      const startCol = col;
      i += 2; col += 2;
      let closed = false;
      while (i < n) {
        if (text[i] === '*' && text[i + 1] === '/') { i += 2; col += 2; closed = true; break; }
        if (text[i] === '\n') { line++; col = 0; i++; }
        else if (text[i] === '\r') { i++; }
        else { i++; col++; }
      }
      if (!closed) push(startLine, startCol, '语法不完整：块注释 /* 没有闭合，补上 */', 'unterminated-comment', { close: '*/', line: startLine, col: startCol });
      continue;
    }

    if (c === '"' || c === "'" || c === '`') {
      const quote = c;
      const startLine = line;
      const startCol = col;
      i++; col++;
      let closed = false;
      while (i < n) {
        const cur = text[i];
        if (quote === '`' && cur === '`') { i++; col++; closed = true; break; }
        if (quote !== '`' && cur === '\\') {
          i++;
          if (i < n) {
            if (text[i] === '\n') { line++; col = 0; }
            else if (text[i] !== '\r') { col++; }
          }
          i++;
          continue;
        }
        if (quote !== '`' && cur === quote) { i++; col++; closed = true; break; }
        if (cur === '\n' || cur === '\r') break;
        i++; col++;
      }
      if (!closed) push(startLine, startCol, `语法不完整：字符串 ${quote} 没有闭合，补上对应引号`, 'unterminated-string', { quote, line: startLine, col: startCol });
      continue;
    }

    if (c === '{' || c === '(' || c === '[') {
      stack.push({ ch: c, line, col });
    } else if (c === '}' || c === ')' || c === ']') {
      const top = stack[stack.length - 1];
      if (!top || top.ch !== openerFor[c]) {
        const expect = top ? `；这里更可能应先闭合 ${top.ch}（用 ${closerFor[top.ch]}）` : '';
        push(line, col, `语法错误：多余的 ${c}${expect}`, 'extra-close', { ch: c, line, col });
      } else {
        stack.pop();
      }
    }
    i++; col++;
  }

  for (const open of stack) {
    const close = closerFor[open.ch] || '';
    push(open.line, open.col, `语法不完整：${open.ch} 没有闭合，补上 ${close}`, 'unclosed-bracket', { open: open.ch, close, line: open.line, col: open.col });
  }
  return result;
}

function friendlyCompilerMessage(kind, detail, lineText) {
  const undef = detail.match(/undefined name\s+([A-Za-z_][A-Za-z0-9_.]*)/);
  if (undef) return `定义检查：未定义的名称 \`${undef[1]}\`（请先声明/导入，或检查拼写）`;
  const typeMismatch = detail.match(/need type\s+(.+?),\s*not\s+(.+)/i);
  if (typeMismatch) return `类型错误：这里需要 ${typeMismatch[1]}，但实际是 ${typeMismatch[2]}（请修改类型或显式转换）`;
  if (/unexpected|expected|missing/i.test(detail)) return `语法错误：${detail}`;
  return `${kind}: ${detail}`;
}

function compilerDiagnosticData(kind, detail) {
  const undef = detail.match(/undefined name\s+([A-Za-z_][A-Za-z0-9_.]*)/);
  if (undef) return { code: 'undefined-name', name: undef[1] };
  const typeMismatch = detail.match(/need type\s+(.+?),\s*not\s+(.+)/i);
  if (typeMismatch) return { code: 'type-mismatch', expected: typeMismatch[1].trim(), actual: typeMismatch[2].trim() };
  return { code: 'compiler-error' };
}

const BUILTIN_CALL_NAMES = new Set(BUILTINS.map(item => item[0]));
const KEYWORD_NAMES = new Set(KEYWORDS.map(item => item[0]).filter(name => /^[A-Za-z_]/.test(name)));
const TYPE_NAMES = new Set(TYPES.map(item => item[0]).filter(name => /^[A-Za-z_]/.test(name)));
const KNOWN_NON_CALL_NAMES = new Set(['return', 'ret', 'if', 'for', 'while', 'switch']);

function maskCommentsAndStrings(text) {
  const s = String(text || '');
  let out = '';
  let i = 0;
  while (i < s.length) {
    const c = s[i];
    const n = s[i + 1];
    if (c === '/' && n === '/') {
      while (i < s.length && s[i] !== '\n') { out += s[i] === '\n' ? '\n' : ' '; i++; }
      continue;
    }
    if (c === '/' && n === '*') {
      out += '  '; i += 2;
      while (i < s.length) {
        if (s[i] === '*' && s[i + 1] === '/') { out += '  '; i += 2; break; }
        out += s[i] === '\n' ? '\n' : ' '; i++;
      }
      continue;
    }
    if (c === '"' || c === "'" || c === '`') {
      const q = c; out += ' '; i++;
      while (i < s.length) {
        const cur = s[i];
        if (q !== '`' && cur === '\\') { out += '  '; i += 2; continue; }
        if ((q === '`' && cur === '`') || (q !== '`' && cur === q)) { out += ' '; i++; break; }
        if (q !== '`' && (cur === '\n' || cur === '\r')) { out += cur; i++; break; }
        out += cur === '\n' ? '\n' : ' '; i++;
      }
      continue;
    }
    out += c; i++;
  }
  return out;
}

function collectKnownNames(source, extraSources) {
  const names = new Set([...BUILTIN_CALL_NAMES, ...KEYWORD_NAMES, ...TYPE_NAMES, 'main']);
  const all = [String(source || '')].concat(extraSources || []);
  const patterns = [
    /^\s*fn\s+([A-Za-z_][A-Za-z0-9_]*(?:\.[A-Za-z_][A-Za-z0-9_]*)?)/gm,
    /^\s*(?:type|struct|interface|enum)\s+([A-Za-z_][A-Za-z0-9_]*)/gm,
    /^\s*(?:var|const|let)\s+([A-Za-z_][A-Za-z0-9_]*)/gm,
    /^\s*import\s+"[^"]*"\s+as\s+([A-Za-z_][A-Za-z0-9_]*)/gm
  ];
  for (const text of all) {
    for (const re of patterns) {
      re.lastIndex = 0;
      let m;
      while ((m = re.exec(text))) {
        const full = m[1];
        names.add(full);
        if (full.includes('.')) names.add(full.split('.').pop());
      }
    }
  }
  return names;
}

function readSiblingSources(document) {
  const out = [];
  const sourcePath = document && document.fileName;
  if (!sourcePath || sourcePath === 'Untitled' || !fs.existsSync(sourcePath)) return out;
  try {
    const dir = path.dirname(sourcePath);
    for (const entry of fs.readdirSync(dir)) {
      if (!/\.cute$/i.test(entry)) continue;
      const src = path.join(dir, entry);
      if (src === sourcePath) continue;
      if (!fs.statSync(src).isFile()) continue;
      out.push(fs.readFileSync(src, 'utf8'));
    }
  } catch (_) { /* ignore */ }
  return out;
}

function interfaceBodyLines(maskedLines) {
  const set = new Set();
  let depth = 0;
  let inIface = false;
  for (let i = 0; i < maskedLines.length; i++) {
    const line = maskedLines[i];
    if (!inIface && /\b(?:type\s+[A-Za-z_][A-Za-z0-9_]*\s+interface|interface)\b/.test(line) && line.includes('{')) {
      inIface = true;
      depth = 0;
    }
    if (inIface) {
      for (let j = 0; j < line.length; j++) {
        const ch = line[j];
        if (ch === '{') depth++;
        else if (ch === '}') depth--;
      }
      if (depth > 0) set.add(i);
      if (depth <= 0 && line.includes('}')) { inIface = false; depth = 0; }
    }
  }
  return set;
}

function undefinedFunctionDiagnostics(source, extraSources) {
  const text = String(source || '');
  const masked = maskCommentsAndStrings(text);
  const lines = masked.split(/\r?\n/);
  const sourceLines = text.split(/\r?\n/);
  const known = collectKnownNames(text, extraSources);
  const ifaceLines = interfaceBodyLines(lines);
  const result = [];
  const seen = new Set();

  for (let lineNumber = 0; lineNumber < lines.length; lineNumber++) {
    if (ifaceLines.has(lineNumber)) continue;
    const line = lines[lineNumber];
    const re = /(^|[^A-Za-z0-9_\.])([A-Za-z_][A-Za-z0-9_]*)\s*\(/g;
    let m;
    while ((m = re.exec(line))) {
      const name = m[2];
      const index = m.index + m[1].length;
      const before = line.slice(0, index).trimEnd();
      if (before.endsWith('.')) continue;
      if (/\b(?:fn|type|struct|interface|enum|for|if|switch|while)\s*$/.test(before)) continue;
      if (KNOWN_NON_CALL_NAMES.has(name)) continue;
      if (known.has(name)) continue;
      const key = `${lineNumber}:${index}:${name}`;
      if (seen.has(key)) continue;
      seen.add(key);
      result.push(diag(
        lineNumber,
        index,
        `定义检查：未定义函数 \`${name}(...)\`（请先定义 fn、检查拼写，或确认是否应作为方法/外部函数）`,
        vscode.DiagnosticSeverity.Error,
        sourceLines[lineNumber] || line,
        'undefined-function',
        { name, line: lineNumber, character: index, length: name.length }
      ));
    }
  }
  return result;
}



// 编译器遇到首个错误就 panic，因此每次通常只有第一条错误；仍解析所有可识别条目并按文件分组。
function parseCompilerDiagnostics(output, targetFile, sourceLinesByFile) {
  const lines = stripAnsi(output).split(/\r?\n/);
  const result = [];
  const kindPattern = '(?:Type|Syntax|Call|Var|Assign|Import|Compile)?\\s?Error';
  const getLines = (file) => {
    if (!file) return sourceLinesByFile['__target__'] || [];
    const base = path.basename(file);
    return sourceLinesByFile[base] || sourceLinesByFile[file] || sourceLinesByFile['__target__'] || [];
  };

  for (let i = 0; i < lines.length; i++) {
    const loc = lines[i].match(/^(.*?):(\d+):(\d+):\s*$/);
    if (!loc) continue;
    const message = (lines[i + 1] || '').match(new RegExp('^\\s*(' + kindPattern + '):\\s*(.*)$'));
    if (!message) continue;

    const file = loc[1];
    const base = path.basename(file);
    const kind = message[1];
    const detail = message[2].trim();
    let line = Math.max(0, parseInt(loc[2], 10) - 1);
    let character = Math.max(0, parseInt(loc[3], 10));
    const sourceLines = getLines(file);
    const lineText = sourceLines[line] || '';
    const data = compilerDiagnosticData(kind, detail);

    // undefined name 的行列常常是 0，用名字本身定位更准。
    if (data.name) {
      const idx = lineText.indexOf(data.name);
      if (idx >= 0) {
        character = idx;
        data.line = line;
        data.character = idx;
        data.length = data.name.length;
      }
    }

    result.push({
      file: base,
      diagnostic: diag(
        line,
        character,
        friendlyCompilerMessage(kind, detail, lineText),
        vscode.DiagnosticSeverity.Error,
        lineText,
        data.code,
        data
      )
    });
  }
  return result;
}

function configString(key) {
  try {
    const cfg = vscode.workspace && typeof vscode.workspace.getConfiguration === 'function'
      ? vscode.workspace.getConfiguration('cuteify') : null;
    return (cfg && typeof cfg.get === 'function' ? cfg.get(key) : '') || '';
  } catch (_) {
    return '';
  }
}

function findCompiler() {
  const candidates = [process.env.CUTEIFY_COMPILER, process.env.CUTEIFY_BIN, configString('compilerPath')];
  for (const candidate of candidates) {
    if (candidate && fs.existsSync(candidate) && fs.statSync(candidate).isFile()) return candidate;
  }
  try {
    const folders = (vscode.workspace && vscode.workspace.workspaceFolders) || [];
    for (const folder of folders) {
      const candidate = path.join(folder.uri.fsPath, 'cuteify2');
      if (fs.existsSync(candidate) && fs.statSync(candidate).isFile()) return candidate;
    }
  } catch (_) { /* no workspace */ }
  return 'cuteify2';
}

function findRoot(compiler) {
  const configured = process.env.CUTEIFY_ROOT || process.env.CUTE_ROOT || configString('root');
  if (configured) return configured;
  if (compiler && compiler !== 'cuteify2' && fs.existsSync(compiler)) {
    let dir = path.dirname(path.resolve(compiler));
    for (let i = 0; i < 8 && dir; i++) {
      if (fs.existsSync(path.join(dir, 'pkg'))) return dir;
      const parent = path.dirname(dir);
      if (parent === dir) break;
      dir = parent;
    }
  }
  return null;
}

function findPackageRoots(filePath) {
  const roots = [];
  const seen = new Set();
  const add = (dir) => {
    if (!dir) return;
    const r = path.resolve(dir);
    if (seen.has(r)) return;
    if (fs.existsSync(path.join(r, 'package.json'))) { seen.add(r); roots.push(r); }
  };

  if (filePath && filePath !== 'Untitled') {
    let dir = path.dirname(path.resolve(filePath));
    for (let i = 0; i < 20 && dir; i++) {
      if (fs.existsSync(path.join(dir, 'package.json'))) { add(dir); break; }
      const parent = path.dirname(dir);
      if (parent === dir) break;
      dir = parent;
    }
  }

  const folders = (vscode.workspace && vscode.workspace.workspaceFolders) || [];
  for (const folder of folders) {
    const root = folder && folder.uri && folder.uri.fsPath;
    if (root) add(root);
  }
  return roots;
}

function prepareTempPackage(document, text) {
  const tempDir = fs.mkdtempSync(path.join(os.tmpdir(), 'cuteify-check-'));
  const base = (document.fileName && path.basename(document.fileName)) || 'main.cute';
  const name = /\.cute$/i.test(base) ? base : 'main.cute';
  const target = path.join(tempDir, name);
  const sourcePath = document.fileName;

  if (sourcePath && sourcePath !== 'Untitled' && fs.existsSync(sourcePath)) {
    try {
      const dir = path.dirname(sourcePath);
      for (const entry of fs.readdirSync(dir)) {
        if (!/\.cute$/i.test(entry)) continue;
        const src = path.join(dir, entry);
        if (fs.statSync(src).isFile()) fs.copyFileSync(src, path.join(tempDir, entry));
      }
    } catch (_) { /* 拷贝失败时仅检查当前文件 */ }
  }
  fs.writeFileSync(target, text, 'utf8');
  return { tempDir, target };
}

function removeTempDir(dir) {
  try {
    fs.rmSync(dir, { recursive: true, force: true });
  } catch (_) {
    try { fs.rmdirSync(dir, { recursive: true }); } catch (_) { /* best effort */ }
  }
}

function runCompiler(compiler, target, cwd, root) {
  return new Promise(resolve => {
    const env = Object.assign({}, process.env, { CUTE_ARCH: 'x86_64' });
    if (root) env.CUTE_ROOT = root;
    let done = false;
    const finish = (output, unavailable) => {
      if (!done) { done = true; resolve({ output, unavailable }); }
    };
    const run = (args, retried) => {
      try {
        childProcess.execFile(compiler, args, {
          cwd,
          env,
          timeout: COMPILER_TIMEOUT_MS,
          maxBuffer: 1024 * 1024
        }, (error, stdout, stderr) => {
          const output = (stdout || '') + '\n' + (stderr || '');
          if (!retried && /flag provided but not defined: -check/.test(output)) {
            run(['-S', target], true);
            return;
          }
          finish(output, !!error && error.code === 'ENOENT');
        });
      } catch (_) {
        finish('', true);
      }
    };
    run(['-check', target], false);
  });
}

function warnMissingCompiler() {
  if (missingCompilerWarned) return;
  missingCompilerWarned = true;
  try {
    if (vscode.window && typeof vscode.window.showInformationMessage === 'function') {
      vscode.window.showInformationMessage(
        'Cuteify: 未找到 cuteify2，仅启用语法完整性检查；可用 cuteify.compilerPath 指定编译器。'
      );
    }
  } catch (_) { /* ignore */ }
}

function isCuteDocument(document) {
  if (!document) return false;
  if (document.languageId === 'cute') return true;
  return /\.cute$/i.test(document.fileName || '');
}

function documentKey(document) {
  if (document.uri && typeof document.uri.toString === 'function') return document.uri.toString();
  return document.fileName || '';
}

const lastPublishedByScope = new Map();

function fileUri(filePath) {
  try { return vscode.Uri.file(filePath); } catch (_) { return null; }
}

function checkDocument(document, collection) {
  if (!document || !collection) return Promise.resolve([]);
  const key = documentKey(document);
  const generation = (checkGenerations.get(key) || 0) + 1;
  checkGenerations.set(key, generation);

  const text = typeof document.getText === 'function' ? document.getText() : '';
  const sourceLines = text.split(/\r?\n/);
  const local = syntaxCompletenessDiagnostics(text);
  const extraSources = readSiblingSources(document);
  const fnHints = local.length === 0 ? undefinedFunctionDiagnostics(text, extraSources) : [];
  collection.set(document.uri, local.concat(fnHints));

  // 残缺语法先报本地错误，不调用编译器（编译器可能死循环）。
  if (local.length > 0 || !/\.cute$/i.test(document.fileName || '')) {
    return Promise.resolve(local.concat(fnHints));
  }

  const compiler = findCompiler();
  const root = findRoot(compiler);
  const sourcePath = (document.fileName && document.fileName !== 'Untitled') ? document.fileName : null;
  const sourceDir = sourcePath ? path.dirname(sourcePath) : null;

  const targets = [];
  const seenTargets = new Set();
  const addTarget = (dir) => {
    if (!dir) return;
    const r = path.resolve(dir);
    if (seenTargets.has(r)) return;
    seenTargets.add(r);
    targets.push(r);
  };
  if (sourceDir && fs.existsSync(sourceDir)) {
    for (const pkgRoot of findPackageRoots(sourcePath)) addTarget(pkgRoot);
    if (targets.length === 0) addTarget(sourceDir); // 无 package.json 时回退到当前目录
  }

  let prepared = null;
  if (targets.length === 0) {
    try {
      prepared = prepareTempPackage(document, text);
      addTarget(prepared.tempDir);
    } catch (_) {
      return Promise.resolve(local.concat(fnHints));
    }
  }

  const runAll = targets.map(target => runCompiler(compiler, target, target, root).then(result => ({ target, result })));
  return Promise.all(runAll).then(results => {
    if (prepared) removeTempDir(prepared.tempDir);
    if (results.some(r => r.result && r.result.unavailable)) warnMissingCompiler();
    if (checkGenerations.get(key) !== generation) return local.concat(fnHints);

    const linesByFile = { '__target__': sourceLines };
    const uriByBase = {};
    const addDir = (dir) => {
      try {
        for (const entry of fs.readdirSync(dir)) {
          if (!/\.cute$/i.test(entry)) continue;
          const full = path.join(dir, entry);
          if (!fs.statSync(full).isFile()) continue;
          uriByBase[entry] = fileUri(full);
          if (!linesByFile[entry]) {
            try { linesByFile[entry] = fs.readFileSync(full, 'utf8').split(/\r?\n/); } catch (_) {}
          }
        }
      } catch (_) {}
    };
    for (const t of targets) addDir(t);
    if (sourceDir) addDir(sourceDir);

    const targetBase = sourcePath ? path.basename(sourcePath) : (prepared && prepared.target ? path.basename(prepared.target) : null);
    if (targetBase) linesByFile[targetBase] = sourceLines;

    const compilerDiags = [];
    for (const item of results) {
      const out = (item && item.result && item.result.output) || '';
      const parsed = parseCompilerDiagnostics(out, targetBase, linesByFile);
      for (const d of parsed) compilerDiags.push(d);
    }

    const grouped = new Map();
    for (const item of compilerDiags) {
      if (!item || !item.diagnostic) continue;
      const base = item.file;
      const uri = (targetBase && base === targetBase) ? document.uri : (uriByBase[base] || null);
      if (!uri) continue;
      const k = uri.toString();
      if (!grouped.has(k)) grouped.set(k, { uri, diags: [] });
      grouped.get(k).diags.push(item.diagnostic);
    }

    const currentKey = document.uri.toString();
    const currentCompiler = (grouped.get(currentKey) && grouped.get(currentKey).diags) || [];
    const compilerUndefined = new Set(currentCompiler
      .filter(item => item && item.data && item.data.name)
      .map(item => item.data.name));
    const filteredHints = fnHints.filter(item => !(item.data && compilerUndefined.has(item.data.name)));

    const scope = (targets[0] || sourceDir || key);
    const prev = lastPublishedByScope.get(scope) || new Set();
    const nextKeys = new Set();

    for (const [k, entry] of grouped.entries()) {
      collection.set(entry.uri, entry.diags);
      nextKeys.add(k);
    }
    const mergedCurrent = local.concat(currentCompiler, filteredHints);
    collection.set(document.uri, mergedCurrent);
    nextKeys.add(currentKey);

    for (const oldKey of prev) {
      if (!nextKeys.has(oldKey)) {
        try { collection.delete(vscode.Uri.parse(oldKey)); } catch (_) {}
      }
    }
    lastPublishedByScope.set(scope, nextKeys);
    return mergedCurrent;
  });
}

function scheduleCheck(document, collection) {
  const key = documentKey(document);
  const previous = checkTimers.get(key);
  if (previous) clearTimeout(previous);
  checkTimers.set(key, setTimeout(() => {
    checkTimers.delete(key);
    checkDocument(document, collection);
  }, CHECK_DEBOUNCE_MS));
}

function activate(context) {
  const language = 'cute';
  const collection = vscode.languages.createDiagnosticCollection('cuteify');
  context.subscriptions.push(
    collection,
    vscode.languages.registerCompletionItemProvider(language, completionProvider(), '.', ':', '&'),
    vscode.languages.registerHoverProvider(language, hoverProvider()),
    vscode.languages.registerDocumentSymbolProvider(language, symbolProvider()),
    vscode.languages.registerSignatureHelpProvider(language, signatureHelpProvider(), '(', ','),
    vscode.languages.registerCodeActionsProvider(language, codeActionProvider()),
    vscode.languages.registerInlayHintsProvider(language, inlayHintsProvider()),
    vscode.workspace.onDidOpenTextDocument(document => {
      if (isCuteDocument(document)) scheduleCheck(document, collection);
    }),
    vscode.workspace.onDidChangeTextDocument(event => {
      if (isCuteDocument(event.document)) scheduleCheck(event.document, collection);
    }),
    vscode.workspace.onDidCloseTextDocument(document => {
      const key = documentKey(document);
      const timer = checkTimers.get(key);
      if (timer) { clearTimeout(timer); checkTimers.delete(key); }
      checkGenerations.set(key, (checkGenerations.get(key) || 0) + 1);
      collection.delete(document.uri);
    }),
    vscode.workspace.onDidSaveTextDocument(document => {
      if (isCuteDocument(document)) scheduleCheck(document, collection);
    })
  );

  const openDocuments = (vscode.workspace && vscode.workspace.textDocuments) || [];
  for (const document of openDocuments) {
    if (isCuteDocument(document)) scheduleCheck(document, collection);
  }
}

function deactivate() {
  for (const timer of checkTimers.values()) clearTimeout(timer);
  checkTimers.clear();
}

module.exports = {
  activate,
  deactivate,
  // Exposed for lightweight tests; VS Code only calls activate/deactivate.
  _internals: {
    KEYWORDS, TYPES, BUILTINS, SNIPPETS,
    completionProvider, hoverProvider, symbolProvider, documentSymbols,
    syntaxCompletenessDiagnostics, parseCompilerDiagnostics, checkDocument, stripAnsi,
    undefinedFunctionDiagnostics, parseFunctionSignatures, signatureHelpProvider, inlayHintsProvider, codeActionProvider
  }
};
