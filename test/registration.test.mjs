import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { mkdirSync, mkdtempSync, readFileSync, rmSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import test from 'node:test';
import { fileURLToPath } from 'node:url';

const generator = fileURLToPath(new URL('./generate-methods.mjs', import.meta.url));

function fixture(t) {
  const cwd = mkdtempSync(join(tmpdir(), 'capacitor-registration-'));
  t.after(() => rmSync(cwd, { recursive: true, force: true }));
  mkdirSync(join(cwd, 'src'));
  return source => {
    writeFileSync(join(cwd, 'src/definitions.ts'), source);
    execFileSync(process.execPath, [generator], { cwd, stdio: 'pipe' });
    return readFileSync(join(cwd, 'build/RadarMethods.txt'), 'utf8');
  };
}

test('generates unique native methods and replaces stale registrations on rerun', t => {
  const generate = fixture(t);
  assert.equal(generate(`
    interface Other { unrelated(): void }
    export interface RadarPlugin {
      trackOnce(): Promise<void>;
      trackOnce(options: object): Promise<void>;
      addListener(name: string): void;
      initialize(): void;
    }
  `), 'initialize\ntrackOnce\n');
  assert.equal(generate('export interface RadarPlugin { getLocation(): void }'), 'getLocation\n');
});

test('fails instead of writing an empty or incomplete method list', t => {
  const generate = fixture(t);
  assert.throws(() => generate('interface Other {}'), /Missing RadarPlugin/);
  assert.throws(() => generate('interface RadarPlugin { addListener(): void }'), /No RadarPlugin methods/);
  assert.throws(() => generate('interface RadarPlugin { trackOnce: () => void }'), /Unexpected RadarPlugin member/);
});
