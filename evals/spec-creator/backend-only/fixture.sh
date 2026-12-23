. "$(dirname "${BASH_SOURCE[0]}")/../_fixtures/editor.sh"
mkdir src
echo '{ "name": "ping", "type": "module", "scripts": { "start": "node src/server.js" } }' > package.json
cat > src/server.js <<'Y'
import { createServer } from "node:http";

createServer((req, res) => {
  res.writeHead(req.url === "/ping" ? 200 : 404).end();
}).listen(8080);
Y
