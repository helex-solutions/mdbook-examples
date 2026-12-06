// A stand-in for a sign-in gateway, for trying this example on your own machine.
// It forwards to `mdbook serve` and says who the reader is — a different reader
// on each port. NEVER run this where anyone else can reach it: it performs no
// sign-in at all.
import http from 'node:http'

const TARGET = { host: '127.0.0.1', port: Number(process.env.MDBOOK_PORT || 5189) }
const READERS = [
  { port: 5190, user: 'ann', groups: 'student' },
  { port: 5191, user: 'ben', groups: 'student' },
  { port: 5192, user: 'tamm', groups: 'teacher' }
]

for (const reader of READERS) {
  http
    .createServer((req, res) => {
      const headers = {
        ...req.headers,
        'x-auth-request-user': reader.user,
        'x-auth-request-groups': reader.groups,
        'x-forwarded-host': req.headers.host,
        'x-forwarded-proto': 'http'
      }
      const upstream = http.request({ ...TARGET, method: req.method, path: req.url, headers }, (up) => {
        res.writeHead(up.statusCode, up.headers)
        up.pipe(res)
      })
      upstream.on('error', () => {
        res.writeHead(502, { 'Content-Type': 'text/plain' })
        res.end(`mdbook serve is not answering on port ${TARGET.port}`)
      })
      req.pipe(upstream)
    })
    .listen(reader.port, '127.0.0.1', () =>
      console.log(`http://localhost:${reader.port}  ->  ${reader.user} (${reader.groups})`)
    )
}
