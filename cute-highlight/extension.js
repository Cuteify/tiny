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

function documentCompletions(document) {
  return documentSymbols(document).map(symbol => {
    let kind = vscode.CompletionItemKind.Variable;
    if (symbol.kind === vscode.SymbolKind.Function) kind = vscode.CompletionItemKind.Function;
    else if (symbol.kind === vscode.SymbolKind.Constant) kind = vscode.CompletionItemKind.Constant;
    else if (
      symbol.kind === vscode.SymbolKind.Class ||
      symbol.kind === vscode.SymbolKind.Struct ||
      symbol.kind === vscode.SymbolKind.Enum ||
      symbol.kind === vscode.SymbolKind.Interface
    ) kind = vscode.CompletionItemKind.Class;
    return makeCompletion(symbol.name, kind, `当前文档: ${symbol.detail || symbol.name}`);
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
      if (!contents) return undefined;
      return new vscode.Hover(new vscode.MarkdownString(contents), range);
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

function diag(line, character, message, severity, lineText) {
  const start = Math.max(0, character);
  const limit = typeof lineText === 'string' ? lineText.length : start + 1;
  const end = Math.min(start + 1, Math.max(start, limit));
  const diagnostic = new vscode.Diagnostic(new vscode.Range(line, start, line, end), message, severity);
  diagnostic.source = DIAGNOSTIC_SOURCE;
  return diagnostic;
}

// 不依赖编译器：括号/字符串/注释是否闭合。先跑这一步，避免编译器在残缺输入上挂死。
function syntaxCompletenessDiagnostics(source) {
  const text = String(source || '');
  const lines = text.split(/\r?\n/);
  const result = [];
  const stack = [];
  const openerFor = { ')': '(', ']': '[', '}': '{' };
  let line = 0;
  let col = 0;
  let i = 0;
  const n = text.length;

  function push(ln, ch, message) {
    result.push(diag(ln, ch, message, vscode.DiagnosticSeverity.Error, lines[ln] || ''));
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
      if (!closed) push(startLine, startCol, '未闭合的块注释 /*');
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
      if (!closed) push(startLine, startCol, `未闭合的字符串 ${quote}`);
      continue;
    }

    if (c === '{' || c === '(' || c === '[') {
      stack.push({ ch: c, line, col });
    } else if (c === '}' || c === ')' || c === ']') {
      const top = stack[stack.length - 1];
      if (!top || top.ch !== openerFor[c]) {
        push(line, col, top ? `多余的 ${c}，此处应闭合 ${top.ch}` : `多余的 ${c}`);
      } else {
        stack.pop();
      }
    }
    i++; col++;
  }

  for (const open of stack) push(open.line, open.col, `未闭合的 ${open.ch}`);
  return result;
}

// 编译器遇到首个错误就 panic，因此每次只解析第一条错误。
function parseCompilerDiagnostics(output, targetFile, sourceLines) {
  const lines = stripAnsi(output).split(/\r?\n/);
  const result = [];
  const targetBase = targetFile ? path.basename(targetFile) : null;
  const kindPattern = '(?:Type|Syntax|Call|Var|Assign|Import|Compile)?\\s?Error';

  for (let i = 0; i < lines.length; i++) {
    const loc = lines[i].match(/^(.*?):(\d+):(\d+):\s*$/);
    if (!loc) continue;
    if (targetBase && path.basename(loc[1]) !== targetBase) continue;
    const message = (lines[i + 1] || '').match(new RegExp('^\\s*(' + kindPattern + '):\\s*(.*)$'));
    if (!message) continue;

    const kind = message[1];
    const detail = message[2].trim();
    let line = Math.max(0, parseInt(loc[2], 10) - 1);
    let character = Math.max(0, parseInt(loc[3], 10));
    const lineText = sourceLines[line] || '';

    // undefined name 的行列常常是 0，用名字本身定位更准。
    const undef = detail.match(/undefined name\s+([A-Za-z_][A-Za-z0-9_.]*)/);
    if (undef) {
      const idx = lineText.indexOf(undef[1]);
      if (idx >= 0) character = idx;
    }

    result.push(diag(line, character, `${kind}: ${detail}`, vscode.DiagnosticSeverity.Error, lineText));
    break;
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

function runCompiler(compiler, tempDir, root) {
  return new Promise(resolve => {
    const env = Object.assign({}, process.env, { CUTE_ARCH: 'x86_64' });
    if (root) env.CUTE_ROOT = root;
    let done = false;
    const finish = (output, unavailable) => {
      if (!done) { done = true; resolve({ output, unavailable }); }
    };
    try {
      childProcess.execFile(compiler, ['-S', tempDir], {
        cwd: tempDir,
        env,
        timeout: COMPILER_TIMEOUT_MS,
        maxBuffer: 1024 * 1024
      }, (error, stdout, stderr) => {
        finish((stdout || '') + '\n' + (stderr || ''), !!error && error.code === 'ENOENT');
      });
    } catch (_) {
      finish('', true);
    }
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

function checkDocument(document, collection) {
  if (!document || !collection) return Promise.resolve([]);
  const key = documentKey(document);
  const generation = (checkGenerations.get(key) || 0) + 1;
  checkGenerations.set(key, generation);

  const text = typeof document.getText === 'function' ? document.getText() : '';
  const sourceLines = text.split(/\r?\n/);
  const local = syntaxCompletenessDiagnostics(text);
  collection.set(document.uri, local);

  // 残缺语法先报本地错误，不调用编译器（编译器可能死循环）。
  if (local.length > 0 || !/\.cute$/i.test(document.fileName || '')) {
    return Promise.resolve(local);
  }

  let prepared;
  try {
    prepared = prepareTempPackage(document, text);
  } catch (_) {
    return Promise.resolve(local);
  }

  const compiler = findCompiler();
  const root = findRoot(compiler);
  return runCompiler(compiler, prepared.tempDir, root).then(result => {
    removeTempDir(prepared.tempDir);
    if (result.unavailable) warnMissingCompiler();
    if (checkGenerations.get(key) !== generation) return local;
    const all = local.concat(parseCompilerDiagnostics(result.output, prepared.target, sourceLines));
    collection.set(document.uri, all);
    return all;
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
    syntaxCompletenessDiagnostics, parseCompilerDiagnostics, checkDocument, stripAnsi
  }
};
