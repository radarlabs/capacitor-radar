import { execFileSync } from 'node:child_process';

const { devices } = JSON.parse(execFileSync('xcrun', ['simctl', 'list', 'devices', 'available', '--json']));
const phones = Object.values(devices).flat().filter(device => device.deviceTypeIdentifier?.includes('.iPhone-'));
const phone = phones.find(device => device.state === 'Booted') ?? phones.at(-1);
if (!phone) throw new Error('No available iPhone simulator. Install an iOS runtime in Xcode.');

execFileSync('xcodebuild', [
  'test', '-scheme', 'CapacitorRadar', '-destination', 'id=' + phone.udid,
  '-skipPackageUpdates', '-parallel-testing-enabled', 'NO',
], { stdio: 'inherit' });
