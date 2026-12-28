import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Events {
    public struct Config: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Events {
    public var config: Keycloak.Path.Realm.Events.Config { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Events.Config {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RealmEventsConfigRepresentation { try await self.contract.realms.events.config.get(realm: self.realmHeld) }

    public func replace(
        eventsEnabled: Bool? = nil,
        eventsExpiration: Int64? = nil,
        eventsListeners: [String]? = nil,
        enabledEventTypes: [String]? = nil,
        adminEventsEnabled: Bool? = nil,
        adminEventsDetailsEnabled: Bool? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.events.config.replace(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.Events.Config.Request.Replace(
                eventsEnabled: eventsEnabled,
                eventsExpiration: eventsExpiration,
                eventsListeners: eventsListeners,
                enabledEventTypes: enabledEventTypes,
                adminEventsEnabled: adminEventsEnabled,
                adminEventsDetailsEnabled: adminEventsDetailsEnabled
            )
        )
    }
}
