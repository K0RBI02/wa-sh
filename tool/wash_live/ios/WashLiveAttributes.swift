// This file exists twice: in the plugin (starts the Live Activity) and in
// the widget extension (draws it). Both copies must be identical –
// iOS matches the activity by the name “WashLiveAttributes”.

#if canImport(ActivityKit)
import ActivityKit
import Foundation

@available(iOS 16.1, *)
public struct WashLiveAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        public var title: String
        public var program: String
        public var start: Date
        public var end: Date

        public init(title: String, program: String, start: Date, end: Date) {
            self.title = title
            self.program = program
            self.start = start
            self.end = end
        }
    }

    /// "wash" or "dry"
    public var machine: String

    public init(machine: String) {
        self.machine = machine
    }
}
#endif
