// Downloads that stall, break off or come up short must fail, so that Godot tries again.
// node tests/test_download.mjs
import assert from 'node:assert';
import { readFileSync } from 'node:fs';
import { createServer } from 'node:http';

const source = readFileSync(new URL('../web/shell.html', import.meta.url), 'utf8').match(/\/\* begin download \*\/([\s\S]*)\/\* end download \*\//)[1];
const completeDownloads = new Function(source + 'return completeDownloads;')();

const data = Buffer.alloc(300000, 7);
let trouble = '';
const server = createServer((request, response) => {
	if (trouble === 'missing') return response.writeHead(404).end();
	if (trouble === 'silent') return;
	if (!trouble) return response.end(data);
	response.write(data.subarray(0, 100000));
	if (trouble === 'short') response.end();
	if (trouble === 'broken') setTimeout(() => response.destroy(), 50);
	if (trouble === 'slow') { // steady but slower in total than the patience: must succeed
		for (const n of [1, 2]) setTimeout(() => response.write(data.subarray(n * 100000, (n + 1) * 100000)), n * 200);
		setTimeout(() => response.end(), 500);
	}
}).listen(0);
await new Promise((done) => server.once('listening', done));

const file = 'game.wasm';
const seen = [];
const base = `http://127.0.0.1:${server.address().port}/`;
const get = completeDownloads((name, options) => fetch(base + name, options), { [file]: data.length }, (loaded, tries) => seen.push([loaded[file], tries]), 300);

for (trouble of ['stalled', 'silent', 'broken', 'short', 'missing']) {
	await assert.rejects(get(file), undefined, `a ${trouble} download was accepted`);
}
for (trouble of ['slow', '']) {
	const response = await get(file);
	assert.equal(response.headers.get('content-type'), 'application/wasm');
	assert.deepEqual(Buffer.from(await response.arrayBuffer()), data);
}
assert(seen.every(([bytes], i) => i === 0 || bytes >= seen[i - 1][0]), 'progress ran backwards');
assert.equal(seen.at(-1)[1], 7, 'tries are miscounted');
trouble = '';
assert.equal((await get('other.txt')).status, 200, 'other files are blocked');
console.log('ok   downloads');
server.closeAllConnections();
server.close();
