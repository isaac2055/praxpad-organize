const http = require('http');
const readline = require('readline');

const API_KEY = process.argv[2];
const PORT = process.argv[3] || 3001;
let sessionId = null;

if (!API_KEY) {
  console.error('[Bridge] Fatal Error: No API key provided as an argument.');
  process.exit(1);
}

const rl = readline.createInterface({
  input: process.stdin,
  output: process.stdout,
  terminal: false
});

function log(msg) { console.error(`[Bridge] ${msg}`); }

log(`Bridge starting... Targeting port ${PORT}`);

rl.on('line', (line) => {
  if (!line.trim()) return;

  let message;
  try {
    message = JSON.parse(line);
    message.jsonrpc = "2.0";
    log(`Received: method=${message.method}, id=${message.id}`);
  } catch (e) {
    log(`Parse error: ${e.message}`);
    return;
  }

  const requestId = message.id;
  const isNotification = (requestId === undefined || requestId === null);

  if (isNotification) {
    log(`Notification (no response needed): ${message.method}`);
  }

  const postData = JSON.stringify(message);

  const headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json, text/event-stream',
    'Authorization': `Bearer ${API_KEY}`,
    'Content-Length': Buffer.byteLength(postData)
  };

  if (sessionId) {
    headers['Mcp-Session-Id'] = sessionId;
  }

  const req = http.request({
    hostname: '127.0.0.1',
    port: parseInt(PORT),
    path: '/mcp',
    method: 'POST',
    headers: headers
  }, (res) => {
    const newSessionId = res.headers['mcp-session-id'];
    if (newSessionId && newSessionId !== sessionId) {
      sessionId = newSessionId;
      log(`Got session ID: ${sessionId}`);
    }

    let fullData = '';
    res.on('data', (chunk) => { fullData += chunk.toString(); });

    res.on('end', () => {
      if (isNotification) {
        log(`Notification sent, ignoring response`);
        return;
      }

      log(`Response: ${fullData.substring(0, 200)}`);

      // Try SSE format first (data: {...})
      const lines = fullData.split('\n');
      for (const ln of lines) {
        if (ln.startsWith('data: ')) {
          const jsonStr = ln.slice(6).trim();
          if (jsonStr) {
            try {
              const response = JSON.parse(jsonStr);
              response.jsonrpc = "2.0";
              if (response.id === undefined || response.id === null) response.id = requestId;
              if (response.error && typeof response.error === 'string') {
                response.error = { code: -32603, message: response.error };
              }
              log(`Sending SSE response id=${response.id}`);
              console.log(JSON.stringify(response));
              return;
            } catch (e) {
              log(`SSE parse error: ${e.message}`);
            }
          }
        }
      }

      // Try plain JSON
      try {
        const response = JSON.parse(fullData);
        response.jsonrpc = "2.0";
        if (response.id === undefined || response.id === null) response.id = requestId;
        if (response.error && typeof response.error === 'string') {
          response.error = { code: -32603, message: response.error };
        }
        log(`Sending JSON response id=${response.id}`);
        console.log(JSON.stringify(response));
      } catch (e) {
        log(`JSON parse failed: ${e.message} | raw: ${fullData.substring(0, 200)}`);
        console.log(JSON.stringify({
          jsonrpc: '2.0',
          id: requestId,
          error: { code: -32603, message: 'Invalid response format from server' }
        }));
      }
    });
  });

  req.on('error', (e) => {
    log(`Connection error — code: ${e.code}, message: "${e.message}"`);
    if (!isNotification) {
      console.log(JSON.stringify({
        jsonrpc: '2.0',
        id: requestId,
        error: { code: -32603, message: `Obsidian MCP unreachable (${e.code}): ${e.message}` }
      }));
    }
  });

  req.write(postData);
  req.end();
});

rl.on('close', () => process.exit(0));
log('Bridge ready');
