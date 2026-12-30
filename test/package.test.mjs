import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { mkdirSync, readFileSync, renameSync } from 'node:fs';
import test from 'node:test';

const manifest = JSON.parse(readFileSync('package.json', 'utf8'));
mkdirSync('build', { recursive: true });
const [pack] = JSON.parse(execFileSync('npm', ['pack', '--json', '--pack-destination', 'build']));
const files = new Set(pack.files.map(file => file.path));

// Both native CI jobs consume this exact archive.
renameSync(`build/${pack.filename}`, 'build/sdk.tgz');

function expectFiles(paths) {
  for (const path of paths) {
    assert.ok(files.has(path), `Missing from npm package: ${path}`);
  }
}

test('JavaScript and TypeScript entry points and their dependencies ship together', () => {
  expectFiles([manifest.main, manifest.types, 'dist/esm/definitions.js', 'dist/esm/definitions.d.ts', 'dist/esm/web.js']);
});

test('Android plugin ships with the Gradle project Capacitor discovers', () => {
  assert.equal(manifest.capacitor.android.src, 'android');
  expectFiles([
    'android/build.gradle',
    'android/src/main/AndroidManifest.xml',
    'android/src/main/java/io/radar/capacitor/RadarPlugin.java',
  ]);
});

test('SwiftPM includes the Swift plugin, Objective-C bridge and test target', () => {
  assert.equal(manifest.capacitor.ios.src, 'ios');
  expectFiles([
    'Package.swift',
    'ios/Sources/RadarPlugin/RadarPlugin.swift',
    'ios/Sources/RadarRevealRiskBridge/RadarRevealRiskBridge.m',
    'ios/Sources/RadarRevealRiskBridge/include/RadarRevealRiskBridge.h',
    'ios/Tests/RadarPluginTests/RadarPluginTests.swift',
  ]);
  assert.ok(!pack.files.some(file => file.path.endsWith('/RadarMethods.txt')), 'Generated test data must stay out of npm');
});
