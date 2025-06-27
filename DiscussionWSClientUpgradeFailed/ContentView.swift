//
// https://github.com/atacan
// 27.06.25
	

import SwiftUI
import Starscream
import WSClient
import Logging
import HTTPTypes

struct ContentView: View {
//    let starscreamWebSocketDelegate = StarscreamWebSocketDelegate()
    let myWSClient = MyWSClient()

    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, world!")
        }
        .padding()
    }
}

#Preview {
    ContentView()
}

class StarscreamWebSocketDelegate: Starscream.WebSocketDelegate {
    var socket: WebSocket!
    init() {
        var request = URLRequest(url: URL(string: "wss://streaming.assemblyai.com/v3/ws")!)
        request.addValue(ProcessInfo.processInfo.environment["ASSEMBLYAI_API_KEY"] ?? "", forHTTPHeaderField: "Authorization")
        socket = Starscream.WebSocket(request: request)
        socket.delegate = self
        socket.connect()
    }

    func didReceive(event: Starscream.WebSocketEvent, client: any Starscream.WebSocketClient) {
        print("didReceive:", event)
    }
}

class MyWSClient {
    let logger: Logger
    var ws: WebSocketCloseFrame?

    init () {
        self.logger = Logger(label: "MyWSClient")

        Task {
            do {
                self.ws = try await WSClient.WebSocketClient.connect(
                    url: "wss://streaming.assemblyai.com/v3/ws",
                    configuration: WebSocketClientConfiguration(
                        additionalHeaders: .init(
                            dictionaryLiteral: (
                                HTTPField.Name.authorization,
                                ProcessInfo.processInfo.environment["ASSEMBLYAI_API_KEY"] ?? ""
                            )
                        )
                    ),
                    logger: logger
                ) { inbound, outbound, context in
                    try await outbound.write(.text("Hello"))
                    // you can convert the inbound stream of frames into a stream of full messages using `messages(maxSize:)`
                    for try await frame in inbound.messages(maxSize: 1 << 14) {
                        context.logger.info("\(frame.description)")
                    }
                }
            } catch {
                print("MyWSClient: \(error)")
            }
        }
    }
}
