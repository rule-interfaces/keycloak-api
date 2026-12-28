import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientTypesRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("client-types")
        public var clientTypes: [Keycloak.ClientTypeRepresentation]?
        @Named("global-client-types")
        public var globalClientTypes: [Keycloak.ClientTypeRepresentation]?

        public init(clientTypes: [Keycloak.ClientTypeRepresentation]? = nil, globalClientTypes: [Keycloak.ClientTypeRepresentation]? = nil) {
            self.clientTypes = clientTypes
            self.globalClientTypes = globalClientTypes
        }
    }
}
