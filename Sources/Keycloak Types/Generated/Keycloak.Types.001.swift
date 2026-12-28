import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdminEventRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var time: Int64?
        @Named("realmId")
        public var realmId: String?
        @Named("authDetails")
        public var authDetails: Keycloak.AuthDetailsRepresentation?
        @Named("operationType")
        public var operationType: String?
        @Named("resourceType")
        public var resourceType: String?
        @Named("resourcePath")
        public var resourcePath: String?
        public var representation: String?
        public var error: String?
        public var details: [String: String]?

        public init(
            id: String? = nil,
            time: Int64? = nil,
            realmId: String? = nil,
            authDetails: Keycloak.AuthDetailsRepresentation? = nil,
            operationType: String? = nil,
            resourceType: String? = nil,
            resourcePath: String? = nil,
            representation: String? = nil,
            error: String? = nil,
            details: [String: String]? = nil
        ) {
            self.id = id
            self.time = time
            self.realmId = realmId
            self.authDetails = authDetails
            self.operationType = operationType
            self.resourceType = resourceType
            self.resourcePath = resourcePath
            self.representation = representation
            self.error = error
            self.details = details
        }
    }
}
