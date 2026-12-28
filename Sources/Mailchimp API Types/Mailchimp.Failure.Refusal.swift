import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON
public import Mailchimp_API_Types_1

extension Mailchimp.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Mailchimp.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Mailchimp.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Mailchimp.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Mailchimp.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Mailchimp.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, title: explanation?.title, detail: explanation?.detail, instance: explanation?.instance)
    }

    public func serialize(_ output: Mailchimp.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let title, let detail, let instance) = output else { throw .unprintable }
        buffer.status = status
        guard title != nil || detail != nil || instance != nil else {
            buffer.content = nil
            return
        }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Mailchimp.Failure.Explanation.coder.serialize(Mailchimp.Failure.Explanation(title: title, detail: detail, instance: instance), into: &text)
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Mailchimp.Failure.Refusal: Swift.Equatable {}
extension Mailchimp.Failure.Refusal: Swift.Hashable {}
