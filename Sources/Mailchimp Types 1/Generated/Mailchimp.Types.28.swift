public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import Mailchimp_Publications

extension Mailchimp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ABTestingOptions: Hashable, Sendable, JSON.Coded {
        public var fromNameA: String?
        public var fromNameB: String?
        public var pickWinner: Mailchimp.ABTestingOptions.PickWinner?
        public var replyEmailA: String?
        public var replyEmailB: String?
        public var sendTimeA: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTimeB: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sendTimeWinner: String?
        public var splitSize: Int64?
        public var splitTest: Mailchimp.ABTestingOptions.SplitTest?
        public var subjectA: String?
        public var subjectB: String?
        public var waitTime: Int64?
        public var waitUnits: Mailchimp.ABTestingOptions.WaitUnits?

        public init(
            fromNameA: String? = nil,
            fromNameB: String? = nil,
            pickWinner: Mailchimp.ABTestingOptions.PickWinner? = nil,
            replyEmailA: String? = nil,
            replyEmailB: String? = nil,
            sendTimeA: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTimeB: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sendTimeWinner: String? = nil,
            splitSize: Int64? = nil,
            splitTest: Mailchimp.ABTestingOptions.SplitTest? = nil,
            subjectA: String? = nil,
            subjectB: String? = nil,
            waitTime: Int64? = nil,
            waitUnits: Mailchimp.ABTestingOptions.WaitUnits? = nil
        ) {
            self.fromNameA = fromNameA
            self.fromNameB = fromNameB
            self.pickWinner = pickWinner
            self.replyEmailA = replyEmailA
            self.replyEmailB = replyEmailB
            self.sendTimeA = sendTimeA
            self.sendTimeB = sendTimeB
            self.sendTimeWinner = sendTimeWinner
            self.splitSize = splitSize
            self.splitTest = splitTest
            self.subjectA = subjectA
            self.subjectB = subjectB
            self.waitTime = waitTime
            self.waitUnits = waitUnits
        }
    }
}

extension Mailchimp.ABTestingOptions.PickWinner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "opens": .opens
            case "clicks": .clicks
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .opens: "opens"
        case .clicks: "clicks"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ABTestingOptions.SplitTest {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "subject": .subject
            case "from_name": .fromName
            case "schedule": .schedule
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "subject"
        case .fromName: "from_name"
        case .schedule: "schedule"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ABTestingOptions.WaitUnits {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "hours": .hours
            case "days": .days
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hours: "hours"
        case .days: "days"
        case .other(let value): value
        }
    }
}

extension Mailchimp.ABTestingOptions {
    public enum PickWinner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case opens
        case clicks
        case manual
        case other(String)
    }
}

extension Mailchimp.ABTestingOptions {
    public enum SplitTest: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case fromName
        case schedule
        case other(String)
    }
}

extension Mailchimp.ABTestingOptions {
    public enum WaitUnits: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hours
        case days
        case other(String)
    }
}
