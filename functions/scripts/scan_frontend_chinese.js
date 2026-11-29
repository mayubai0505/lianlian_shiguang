// Read-only Dart source audit. Run from Flutter project root with Node.js.
const fs = require('node:fs');
const path = require('node:path');
const root = process.cwd();
const lib = path.join(root, 'lib');
if (!fs.existsSync(lib) || !fs.existsSync(path.join(root, 'pubspec.yaml'))) {
  console.error('Run this script from the Flutter project root (pubspec.yaml + lib/).');
  process.exit(1);
}
const han = /[\u3400-\u4dbf\u4e00-\u9fff\uf900-\ufaff]|[\u{20000}-\u{2fa1f}]/u;
const rows = [];
let files = 0;
function walk(dir) {
  for (const e of fs.readdirSync(dir, {withFileTypes:true})) {
    const p = path.join(dir,e.name);
    if (e.isDirectory()) { if (!['generated','.dart_tool','build'].includes(e.name)) walk(p); }
    else if (e.isFile() && /\.dart$/.test(e.name) && !/\.(g|freezed|gen)\.dart$/.test(e.name) && !/^app_localizations(?:_.*)?\.dart$/.test(e.name)) scan(p);
  }
}
function scan(p) {
  files++;
  const s = fs.readFileSync(p,'utf8');
  const rel = path.relative(root,p).split(path.sep).join('/');
  const lines = s.split(/\r?\n/);
  // Token scan: ignore line/block comments; handle raw, single, double and triple quoted strings.
  // This is a conservative text audit, not a complete Dart parser.
  const tok = /\/\/[^\r\n]*|\/\*|(?:[rR])?(?:'''(?:\\[\s\S]|(?!''')[\s\S])*?'''|"""(?:\\[\s\S]|(?!""")[\s\S])*?"""|'(?:\\[\s\S]|[^'\\\r\n])*'|"(?:\\[\s\S]|[^"\\\r\n])*")/g;
  let m, last = 0, line = 1;
  while ((m=tok.exec(s))!==null) {
    line += (s.slice(last,m.index).match(/\n/g)||[]).length;
    last = m.index;
    const t = m[0];
    if(t.startsWith('//')) continue;
    if(t==='/*') {
      let depth=1, i=tok.lastIndex;
      while(i<s.length&&depth) { if(s.startsWith('/*',i)){depth++;i+=2;} else if(s.startsWith('*/',i)){depth--;i+=2;} else i++; }
      tok.lastIndex=i; continue;
    }
    if(!han.test(t)) continue;
    const q=t.replace(/^[rR](?=['"])/,'');
    const width=q.startsWith("'''")||q.startsWith('"""')?3:1;
    const value=q.slice(width,-width);
    const prefix=s.slice(Math.max(0,m.index-220),m.index);
    const current=prefix.slice(prefix.lastIndexOf('\n')+1);
    const near=prefix.slice(Math.max(prefix.lastIndexOf(';'),prefix.lastIndexOf('}'),prefix.lastIndexOf('\n\n'))+1);
    let category='REVIEW';
    if (/\b(?:debugPrint|print|log)\s*\([^;]*$/s.test(near)) category='DEBUG';
    else if (/\b(?:contains|startsWith|endsWith|replaceAll|replaceFirst)\s*\(\s*$/.test(current)||/\b(?:case)\s*$/.test(current)||/^\s*(?:==|!=)\s*$/.test(current)) category='LOGIC';
    else if (/^lib\/(?:help|l10n)\//.test(rel)) category='LOCALIZED_CONTENT';
    else if (/\b(?:Text|TextSpan|showCenterToast|showToast|SnackBar|AlertDialog)\s*\([^;]*$/s.test(near)||/\b(?:tooltip|hintText|labelText|helperText|errorText|message|title|subtitle|label|description)\s*:\s*[^;]*$/s.test(near)) category='UI_CANDIDATE';
    else if (/prompt|systemInstruction/i.test(current)||value.length>500) category='PROMPT_OR_LONG_TEXT';
    const context=lines.slice(Math.max(0,line-2),Math.min(lines.length,line+1)).join(' ').trim().slice(0,500);
    rows.push({category, file:rel,line,text:value,context});
  }
}
walk(lib);
const order=['UI_CANDIDATE','REVIEW','LOGIC','DEBUG','PROMPT_OR_LONG_TEXT','LOCALIZED_CONTENT'];
rows.sort((a,b)=>order.indexOf(a.category)-order.indexOf(b.category)||a.file.localeCompare(b.file)||a.line-b.line);
const csv=v=>'"'+String(v).replace(/\r?\n/g,'\\n').replace(/"/g,'""')+'"';
const out=path.join(root,'frontend_chinese_audit.csv');
fs.writeFileSync(out,'\ufeff'+['category,file,line,text,context',...rows.map(r=>[r.category,r.file,r.line,r.text,r.context].map(csv).join(','))].join('\r\n'),'utf8');
console.log('Scanned Dart files: '+files);
for(const c of order) console.log(c+': '+rows.filter(r=>r.category===c).length);
console.log('Total CJK string candidates: '+rows.length);
console.log('Report: '+out);
console.log('No Dart files, ARB files, billing logic or backend files were changed.');
