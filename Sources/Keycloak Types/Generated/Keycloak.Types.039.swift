import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        public var description: String?
        public var path: String?
        @Named("parentId")
        public var parentId: String?
        @Named("subGroupCount")
        public var subGroupCount: Int64?
        @Named("subGroups")
        public var subGroups: [Keycloak.GroupRepresentation]?
        public var attributes: [String: [String]]?
        @Named("realmRoles")
        public var realmRoles: [String]?
        @Named("clientRoles")
        public var clientRoles: [String: [String]]?
        public var access: [String: Bool]?

        public init(
            id: String? = nil,
            name: String? = nil,
            description: String? = nil,
            path: String? = nil,
            parentId: String? = nil,
            subGroupCount: Int64? = nil,
            subGroups: [Keycloak.GroupRepresentation]? = nil,
            attributes: [String: [String]]? = nil,
            realmRoles: [String]? = nil,
            clientRoles: [String: [String]]? = nil,
            access: [String: Bool]? = nil
        ) {
            self.id = id
            self.name = name
            self.description = description
            self.path = path
            self.parentId = parentId
            self.subGroupCount = subGroupCount
            self.subGroups = subGroups
            self.attributes = attributes
            self.realmRoles = realmRoles
            self.clientRoles = clientRoles
            self.access = access
        }
    }
}
