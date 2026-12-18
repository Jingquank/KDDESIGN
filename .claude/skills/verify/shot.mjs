// node shot.mjs <folder to serve> <out.png> [path] [width] [height]
import { createRequire } from 'node:module'
import { createServer } from 'node:http'
import { readFile } from 'node:fs/promises'
import { extname, join, normalize } from 'node:path'
// A cloud session has playwright installed globally, which only require() finds.
const { chromium } = createRequire(import.meta.url)('playwright')
const [dir, out, path = 'index.html', w = '1440', h = '900'] = process.argv.slice(2)
const TYPES = { '.html': 'text/html', '.js': 'text/javascript', '.mjs': 'text/javascript', '.css': 'text/css', '.json': 'application/json', '.avif': 'image/avif', '.png': 'image/png', '.jpg': 'image/jpeg', '.svg': 'image/svg+xml', '.woff2': 'font/woff2', '.wav': 'audio/wav' }
const server = createServer(async (req, res) => {
  const file = join(dir, normalize(decodeURIComponent(new URL(req.url, 'http://x').pathname)))
  try { res.writeHead(200, { 'content-type': TYPES[extname(file)] ?? 'application/octet-stream' }).end(await readFile(file)) }
  catch { res.writeHead(404).end() }
}).listen(0)
const browser = await chromium.launch()
const page = await browser.newPage({ viewport: { width: +w, height: +h } })
const problems = []
page.on('pageerror', e => problems.push(`error: ${e.message}`))
page.on('console', m => m.type() === 'error' && problems.push(`console: ${m.text()}`))
page.on('response', r => r.status() >= 400 && problems.push(`${r.status()} ${r.url()}`))
await page.goto(`http://localhost:${server.address().port}/${path}`, { waitUntil: 'networkidle' })
await page.screenshot({ path: out, fullPage: true })
await browser.close(); server.close()
console.log(problems.length ? problems.join('\n') : `no errors · ${out}`)
process.exit(problems.length ? 1 : 0)
