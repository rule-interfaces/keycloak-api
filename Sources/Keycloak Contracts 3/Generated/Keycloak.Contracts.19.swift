import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts3.Realms.IdentityProvider.Instances {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Mappers: Mappers.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, alias: String) async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderMapperRepresentation]
            func create(realm: String, alias: String, _ request: KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, alias: String, id: String) async throws(Keycloak.Failure) -> Keycloak.IdentityProviderMapperRepresentation
            func replace(realm: String, alias: String, id: String, _ request: KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, alias: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers: HTTP.Interface {}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mappers"
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mappers"
        HTTP.Body.json(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Create.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mappers"
        \.id
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mappers"
        \.id
        HTTP.Body.json(KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request.Replace.self)
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "identity-provider/instances"
        \.alias
        "mappers"
        \.id
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers {
    public enum Request {}
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("identityProviderAlias")
        public var identityProviderAlias: String?
        @Named("identityProviderMapper")
        public var identityProviderMapper: String?
        public var config: [String: String]?

        public init(id: String? = nil, name: String? = nil, identityProviderAlias: String? = nil, identityProviderMapper: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.name = name
            self.identityProviderAlias = identityProviderAlias
            self.identityProviderMapper = identityProviderMapper
            self.config = config
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("identityProviderAlias")
        public var identityProviderAlias: String?
        @Named("identityProviderMapper")
        public var identityProviderMapper: String?
        public var config: [String: String]?

        public init(id: String? = nil, name: String? = nil, identityProviderAlias: String? = nil, identityProviderMapper: String? = nil, config: [String: String]? = nil) {
            self.id = id
            self.name = name
            self.identityProviderAlias = identityProviderAlias
            self.identityProviderMapper = identityProviderMapper
            self.config = config
        }
    }
}
