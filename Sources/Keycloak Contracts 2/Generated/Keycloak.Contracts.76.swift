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

extension KeycloakContracts2.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            var config: KeycloakContracts2.Realms.Events.Config { get }
            func list(realm: String, _ query: KeycloakContracts2.Realms.Events.Request.ListQuery) async throws(Keycloak.Failure) -> [Keycloak.EventRepresentation]
            func delete(realm: String) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Events: HTTP.Interface {}

extension KeycloakContracts2.Realms.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "events"
        HTTP.Query.form(KeycloakContracts2.Realms.Events.Request.ListQuery.self)
    }
}

extension KeycloakContracts2.Realms.Events.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "admin/realms"
        \.realm
        "events"
    }
}

extension KeycloakContracts2.Realms.Events {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var client: String?
        @Named("dateFrom")
        public var dateFrom: String?
        @Named("dateTo")
        public var dateTo: String?
        public var direction: String?
        public var first: Int32?
        @Named("ipAddress")
        public var ipAddress: String?
        public var max: Int32?
        public var type: [String]?
        public var user: String?

        public init(
            client: String? = nil,
            dateFrom: String? = nil,
            dateTo: String? = nil,
            direction: String? = nil,
            first: Int32? = nil,
            ipAddress: String? = nil,
            max: Int32? = nil,
            type: [String]? = nil,
            user: String? = nil
        ) {
            self.client = client
            self.dateFrom = dateFrom
            self.dateTo = dateTo
            self.direction = direction
            self.first = first
            self.ipAddress = ipAddress
            self.max = max
            self.type = type
            self.user = user
        }
    }
}
