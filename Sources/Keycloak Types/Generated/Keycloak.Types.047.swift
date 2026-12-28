import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RealmEventsConfigRepresentation: Hashable, Sendable, JSON.Coded {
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
