import Foundation
import XCTest
@testable import UpflerWatchKit

struct Captured: @unchecked Sendable {
    let method: String
    let path: String
    let auth: String?
    let body: [String: Any]?
}

final class StubProtocol: URLProtocol, @unchecked Sendable {
    nonisolated(unsafe) static var handler: ((Captured) throws -> (Int, String))?
    nonisolated(unsafe) static var log: [Captured] = []
    nonisolated(unsafe) static var writeDelay: TimeInterval = 0

    override class func canInit(with request: URLRequest) -> Bool { true }
    override class func canonicalRequest(for request: URLRequest) -> URLRequest { request }

    override func startLoading() {
        var data = request.httpBody
        if data == nil, let stream = request.httpBodyStream {
            stream.open()
            var buf = Data()
            var chunk = [UInt8](repeating: 0, count: 4096)
            while stream.hasBytesAvailable {
                let n = stream.read(&chunk, maxLength: chunk.count)
                if n <= 0 { break }
                buf.append(chunk, count: n)
            }
            stream.close()
            data = buf
        }
        let body = data.flatMap { try? JSONSerialization.jsonObject(with: $0) as? [String: Any] }
        let url = request.url!
        var path = url.path
        if let q = url.query { path += "?" + q }
        let cap = Captured(
            method: request.httpMethod ?? "GET", path: path,
            auth: request.value(forHTTPHeaderField: "Authorization"), body: body)
        Self.log.append(cap)
        let respond = { [self] in
            do {
                let (status, json) = try Self.handler!(cap)
                let resp = HTTPURLResponse(
                    url: url, statusCode: status, httpVersion: nil, headerFields: nil)!
                client?.urlProtocol(self, didReceive: resp, cacheStoragePolicy: .notAllowed)
                client?.urlProtocol(self, didLoad: Data(json.utf8))
                client?.urlProtocolDidFinishLoading(self)
            } catch {
                client?.urlProtocol(self, didFailWithError: error)
            }
        }
        if Self.writeDelay > 0 && cap.method != "GET" {
            nonisolated(unsafe) let run = respond
            DispatchQueue.global().asyncAfter(deadline: .now() + Self.writeDelay) { run() }
        } else {
            respond()
        }
    }

    override func stopLoading() {}
}

func makeKit(signedIn: Bool = true) -> (SessionStore, APIClient) {
    StubProtocol.handler = nil
    StubProtocol.log = []
    StubProtocol.writeDelay = 0
    let defaults = UserDefaults(suiteName: UUID().uuidString)!
    let store = SessionStore(defaults: defaults, secrets: MemorySecretStorage())
    if signedIn {
        store.apply(["access": "A1", "refresh": "R1", "baseUrl": "https://api.test/v1"])
    }
    let cfg = URLSessionConfiguration.ephemeral
    cfg.protocolClasses = [StubProtocol.self]
    return (store, APIClient(session: store, urlSession: URLSession(configuration: cfg)))
}

func tempURL() -> URL {
    FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        .appendingPathComponent("q.json")
}

func jwt(id: String) -> String {
    func enc(_ s: String) -> String {
        Data(s.utf8).base64EncodedString().replacingOccurrences(of: "+", with: "-")
            .replacingOccurrences(of: "/", with: "_").replacingOccurrences(of: "=", with: "")
    }
    return "\(enc(#"{"alg":"none"}"#)).\(enc(#"{"id":"\#(id)","role":"user","ver":1}"#)).sig"
}
