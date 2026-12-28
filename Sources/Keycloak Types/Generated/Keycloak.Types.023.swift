import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("_id")
        public var id: String?
        public var name: String?
        public var uris: [String]?
        public var type: String?
        public var scopes: [Keycloak.ScopeRepresentation]?
        public var iconUri: String?
        public var owner: Keycloak.ResourceRepresentation.Owner?
        @Named("ownerManagedAccess")
        public var ownerManagedAccess: Bool?
        @Named("displayName")
        public var displayName: String?
        public var attributes: [String: [String]]?
        public var uri: String?
        @Named("scopesUma")
        public var scopesUma: [Keycloak.ScopeRepresentation]?

        public init(
            id: String? = nil,
            name: String? = nil,
            uris: [String]? = nil,
            type: String? = nil,
            scopes: [Keycloak.ScopeRepresentation]? = nil,
            iconUri: String? = nil,
            owner: Keycloak.ResourceRepresentation.Owner? = nil,
            ownerManagedAccess: Bool? = nil,
            displayName: String? = nil,
            attributes: [String: [String]]? = nil,
            uri: String? = nil,
            scopesUma: [Keycloak.ScopeRepresentation]? = nil
        ) {
            self.id = id
            self.name = name
            self.uris = uris
            self.type = type
            self.scopes = scopes
            self.iconUri = iconUri
            self.owner = owner
            self.ownerManagedAccess = ownerManagedAccess
            self.displayName = displayName
            self.attributes = attributes
            self.uri = uri
            self.scopesUma = scopesUma
        }
    }
}

extension Keycloak.ResourceRepresentation {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
