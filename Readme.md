Connecting without API key via **Starscream**

```console
didReceive: viabilityChanged(true)
didReceive: connected(["Server": "Python/3.10 websockets/15.0.1", "Upgrade": "websocket", "Sec-WebSocket-Accept": "Pu00sr7Qb8nDeDG2Qnub2p5hTXY=", "Connection": "upgrade", "Date": "Fri, 27 Jun 2025 08:10:53 GMT"])
didReceive: disconnected("Unauthorized connection: Missing Authorization header", 1008)
didReceive: peerClosed
didReceive: cancelled
```

Connecting without API key via `swift-websocket` **WSClient**

```console
MyWSClient: WebSocket upgrade failed
```