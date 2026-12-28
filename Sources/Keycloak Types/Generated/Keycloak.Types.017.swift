import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolMapperRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var `protocol`: String?
        @Named("protocolMapper")
        public var protocolMapper: String?
        @Named("consentRequired")
        public var consentRequired: Bool?
        @Named("consentText")
        public var consentText: String?
        public var config: [String: String]?

        public init(
            id: String? = nil,
            name: String? = nil,
            protocol: String? = nil,
            protocolMapper: String? = nil,
            consentRequired: Bool? = nil,
            consentText: String? = nil,
            config: [String: String]? = nil
        ) {
            self.id = id
            self.name = name
            self.`protocol` = `protocol`
            self.protocolMapper = protocolMapper
            self.consentRequired = consentRequired
            self.consentText = consentText
            self.config = config
        }
    }
}
