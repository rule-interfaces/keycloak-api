import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import Keycloak_Types

extension KeycloakContracts2.Realms.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(realm: String) async throws(Keycloak.Failure) -> Keycloak.RealmEventsConfigRepresentation
            func replace(realm: String, _ request: KeycloakContracts2.Realms.Events.Config.Request.Replace) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts2.Realms.Events.Config: HTTP.Interface {}

extension KeycloakContracts2.Realms.Events.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "admin/realms"
        \.realm
        "events/config"
    }
}

extension KeycloakContracts2.Realms.Events.Config.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "events/config"
        HTTP.Body.json(KeycloakContracts2.Realms.Events.Config.Request.Replace.self)
    }
}

extension KeycloakContracts2.Realms.Events.Config {
    public enum Request {}
}

extension KeycloakContracts2.Realms.Events.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        @Named("eventsEnabled")
        public var eventsEnabled: Bool?
        @Named("eventsExpiration")
        public var eventsExpiration: Int64?
        @Named("eventsListeners")
        public var eventsListeners: [String]?
        @Named("enabledEventTypes")
        public var enabledEventTypes: [String]?
        @Named("adminEventsEnabled")
        public var adminEventsEnabled: Bool?
        @Named("adminEventsDetailsEnabled")
        public var adminEventsDetailsEnabled: Bool?

        public init(
            eventsEnabled: Bool? = nil,
            eventsExpiration: Int64? = nil,
            eventsListeners: [String]? = nil,
            enabledEventTypes: [String]? = nil,
            adminEventsEnabled: Bool? = nil,
            adminEventsDetailsEnabled: Bool? = nil
        ) {
            self.eventsEnabled = eventsEnabled
            self.eventsExpiration = eventsExpiration
            self.eventsListeners = eventsListeners
            self.enabledEventTypes = enabledEventTypes
            self.adminEventsEnabled = adminEventsEnabled
            self.adminEventsDetailsEnabled = adminEventsDetailsEnabled
        }
    }
}
