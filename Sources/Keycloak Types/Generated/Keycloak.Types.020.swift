import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientScopeRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var `protocol`: String?
        public var attributes: [String: String]?
        @Named("protocolMappers")
        public var protocolMappers: [Keycloak.ProtocolMapperRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            protocol: String? = nil,
            attributes: [String: String]? = nil,
            protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.`protocol` = `protocol`
            self.attributes = attributes
            self.protocolMappers = protocolMappers
        }
    }
}
