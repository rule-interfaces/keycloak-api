import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Components: Components.Interface, Sendable {
        public protocol Interface {
            var subComponentTypes: KeycloakContracts2.Realms.Components.SubComponentTypes { get }
            func list(realm: String, _ query: KeycloakContracts2.Realms.Components.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.ComponentRepresentation]
            func create(realm: String, _ request: KeycloakContracts2.Realms.Components.Request.Create) async throws(Keycloak.Failure)
            func get(realm: String, id: String) async throws(Keycloak.Failure) -> Keycloak.ComponentRepresentation
            func replace(realm: String, id: String, _ request: KeycloakContracts2.Realms.Components.Request.Replace) async throws(Keycloak.Failure)
            func delete(realm: String, id: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Components: HTTP.Interface {}

extension KeycloakContracts2.Realms.Components.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "components"
        HTTP.Query.form(KeycloakContracts2.Realms.Components.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Components.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "admin/realms"
        \.realm
        "components"
        HTTP.Body.json(KeycloakContracts2.Realms.Components.Request.Create.self)
    }
}

extension KeycloakContracts2.Realms.Components.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "components"
        \.id
    }
}

extension KeycloakContracts2.Realms.Components.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "components"
        \.id
        HTTP.Body.json(KeycloakContracts2.Realms.Components.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Components.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "components"
        \.id
    }
}

extension KeycloakContracts2.Realms.Components {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Components.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var parent: String?
        @Named("providerId")
        public var providerId: String?
        public var type: String?

        public init(name: String? = nil, parent: String? = nil, providerId: String? = nil, type: String? = nil) {
            self.name = name
            self.parent = parent
            self.providerId = providerId
            self.type = type
        }
    }
}

extension KeycloakContracts2.Realms.Components.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        @Named("providerType")
        public var providerType: String?
        @Named("parentId")
        public var parentId: String?
        @Named("subType")
        public var subType: String?
        public var config: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            providerId: String? = nil,
            providerType: String? = nil,
            parentId: String? = nil,
            subType: String? = nil,
            config: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.providerId = providerId
            self.providerType = providerType
            self.parentId = parentId
            self.subType = subType
            self.config = config
        }
    }
}

extension KeycloakContracts2.Realms.Components.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?
        @Named("providerId")
        public var providerId: String?
        @Named("providerType")
        public var providerType: String?
        @Named("parentId")
        public var parentId: String?
        @Named("subType")
        public var subType: String?
        public var config: [String: [String]]?

        public init(
            id: String? = nil,
            name: String? = nil,
            providerId: String? = nil,
            providerType: String? = nil,
            parentId: String? = nil,
            subType: String? = nil,
            config: [String: [String]]? = nil
        ) {
            self.id = id
            self.name = name
            self.providerId = providerId
            self.providerType = providerType
            self.parentId = parentId
            self.subType = subType
            self.config = config
        }
    }
}
