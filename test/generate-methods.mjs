import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import ts from 'typescript';

const path = 'src/definitions.ts';
const source = ts.createSourceFile(path, readFileSync(path, 'utf8'), ts.ScriptTarget.Latest);
const plugin = source.statements.find(node => ts.isInterfaceDeclaration(node) && node.name.text === 'RadarPlugin');
if (!plugin) throw new Error('Missing RadarPlugin interface in ' + path);

// Capacitor provides addListener. Overloads share a single native registration.
const methods = new Set();
for (const member of plugin.members) {
  if (!ts.isMethodSignature(member) || !ts.isIdentifier(member.name)) {
    throw new Error('Unexpected RadarPlugin member: ' + member.getText(source));
  }
  if (member.name.text !== 'addListener') methods.add(member.name.text);
}
if (!methods.size) throw new Error('No RadarPlugin methods found in ' + path);

mkdirSync('build', { recursive: true });
writeFileSync('build/RadarMethods.txt', [...methods].sort().join('\n') + '\n');
