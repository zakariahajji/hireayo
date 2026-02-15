const os = require('os');
const process = require('process');
let detectLibc;
try {
  detectLibc = require('detect-libc');
  console.log('Libc Family:', detectLibc.familySync());
} catch (e) {
  console.log('detect-libc not found or failed:', e.message);
}

console.log('Platform:', process.platform);
console.log('Arch:', process.arch);

try {
  const binding = require('lightningcss-linux-arm64-gnu');
  console.log('Success: lightningcss-linux-arm64-gnu');
} catch (e) {
  console.log('Fail: lightningcss-linux-arm64-gnu ->', e.message);
}

try {
  const bindingMusl = require('lightningcss-linux-arm64-musl');
  console.log('Success: lightningcss-linux-arm64-musl');
} catch (e) {
  console.log('Fail: lightningcss-linux-arm64-musl ->', e.message);
}
