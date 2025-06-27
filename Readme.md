
## Intro

We can connect to AssemblyAI WebSocket API using Starscream library, with or without API key.

However, when we use `swift-websocket` library, we can't connect even with API key.

## Logs

Connecting without API key via **Starscream**

```console
didReceive: viabilityChanged(true)
didReceive: connected(["Server": "Python/3.10 websockets/15.0.1", "Upgrade": "websocket", "Sec-WebSocket-Accept": "Pu00sr7Qb8nDeDG2Qnub2p5hTXY=", "Connection": "upgrade", "Date": "Fri, 27 Jun 2025 08:10:53 GMT"])
didReceive: disconnected("Unauthorized connection: Missing Authorization header", 1008)
didReceive: peerClosed
didReceive: cancelled
```

Connecting with API key via **Starscream**

```console
didReceive: viabilityChanged(true)
didReceive: connected(["Date": "Fri, 27 Jun 2025 08:23:19 GMT", "Connection": "upgrade", "Upgrade": "websocket", "Sec-WebSocket-Accept": "xx9g9AE+pQPveGLy9YEpLHM5epM=", "Server": "Python/3.10 websockets/15.0.1"])
didReceive: text("{\"type\":\"Begin\",\"id\":\"03fb2091-1325-4515-a90d-cd3ac2517a50\",\"expires_at\":1751023399}")
```

Connecting without API key via `swift-websocket` **WSClient**

```console
MyWSClient: WebSocket upgrade failed
```

Connecting with API key via `swift-websocket` **WSClient**

```console
MyWSClient: WebSocket upgrade failed
```