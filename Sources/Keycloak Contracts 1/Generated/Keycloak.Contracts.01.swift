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
public import Keycloak_Types

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdminEvents: AdminEvents.Interface, Sendable {
        public protocol Interface {
            func list(realm: String, _ query: KeycloakContracts1.Realms.AdminEvents.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.AdminEventRepresentation]
            func delete(realm: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts1.Realms.AdminEvents: HTTP.Interface {}

extension KeycloakContracts1.Realms.AdminEvents.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "admin-events"
        HTTP.Query.form(KeycloakContracts1.Realms.AdminEvents.Request.ListQuery.self)
    }
}

extension KeycloakContracts1.Realms.AdminEvents.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "admin-events"
    }
}

extension KeycloakContracts1.Realms.AdminEvents {
    public enum Request {}
}

extension KeycloakContracts1.Realms.AdminEvents.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("authClient")
        public var authClient: String?
        @Named("authIpAddress")
        public var authIpAddress: String?
        @Named("authRealm")
        public var authRealm: String?
        @Named("authUser")
        public var authUser: String?
        @Named("dateFrom")
        public var dateFrom: String?
        @Named("dateTo")
        public var dateTo: String?
        public var direction: String?
        public var first: Int32?
        public var max: Int32?
        @Named("operationTypes")
        public var operationTypes: [String]?
        @Named("resourcePath")
        public var resourcePath: String?
        @Named("resourceTypes")
        public var resourceTypes: [String]?

        public init(
            authClient: String? = nil,
            authIpAddress: String? = nil,
            authRealm: String? = nil,
            authUser: String? = nil,
            dateFrom: String? = nil,
            dateTo: String? = nil,
            direction: String? = nil,
            first: Int32? = nil,
            max: Int32? = nil,
            operationTypes: [String]? = nil,
            resourcePath: String? = nil,
            resourceTypes: [String]? = nil
        ) {
            self.authClient = authClient
            self.authIpAddress = authIpAddress
            self.authRealm = authRealm
            self.authUser = authUser
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.direction = direction
            self.first = first
            self.max = max
            self.operationTypes = operationTypes
            self.resourcePath = resourcePath
            self.resourceTypes = resourceTypes
        }
    }
}
