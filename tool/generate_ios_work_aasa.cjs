'use strict';
// Run from project root with the actual signed application-identifier.
const fs = require('node:fs');
const path = require('node:path');
const id = process.argv[2] || '';
if (!/^[A-Z0-9]{10}\.[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+$/.test(id)) {
  console.error('Usage: node tools/generate_ios_work_aasa.cjs ACTUAL_APPLICATION_IDENTIFIER');
  process.exit(1);
}
if (!fs.existsSync('firebase.json') || !fs.existsSync('web')) throw Error('Run from project root');
const body = JSON.stringify({applinks:{apps:[],details:[{appID:id,paths:['/open/character/*','/open/world/*']}]}},null,2)+'\n';
for (const root of ['web', 'build/web']) {
  if (!fs.existsSync(root)) continue;
  const dir = path.join(root,'.well-known'); fs.mkdirSync(dir,{recursive:true});
  const file=path.join(dir,'apple-app-site-association');
  if(fs.existsSync(file)&&fs.readFileSync(file,'utf8')!==body)throw Error('Existing AASA differs; merge manually: '+file);
  fs.writeFileSync(file,body); console.log(file);
}
