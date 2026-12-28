import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfigPropertyRepresentation: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var label: String?
        @Named("helpText")
        public var helpText: String?
        public var type: String?
        @Named("defaultValue")
        public var defaultValue: JSON?
        public var options: [String]?
        public var secret: Bool?
        public var required: Bool?
        @Named("readOnly")
        public var readOnly: Bool?

        public init(
            name: String? = nil,
            label: String? = nil,
            helpText: String? = nil,
            type: String? = nil,
            defaultValue: JSON? = nil,
            options: [String]? = nil,
            secret: Bool? = nil,
            required: Bool? = nil,
            readOnly: Bool? = nil
        ) {
            self.name = name
            self.label = label
            self.helpText = helpText
            self.type = type
            self.defaultValue = defaultValue
            self.options = options
            self.secret = secret
            self.required = required
            self.readOnly = readOnly
        }
    }
}
