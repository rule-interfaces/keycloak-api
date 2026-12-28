import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Events: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var events: Keycloak.Path.Realm.Events { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Events {
    public func list(
        client: String? = nil,
        dateFrom: String? = nil,
        dateTo: String? = nil,
        direction: String? = nil,
        first: Int32? = nil,
        ipAddress: String? = nil,
        max: Int32? = nil,
        type: [String]? = nil,
        user: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.EventRepresentation] {
        try await self.contract.realms.events.list(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.Events.Request.ListQuery(
                client: client,
                dateFrom: dateFrom,
                dateTo: dateTo,
                direction: direction,
                first: first,
                ipAddress: ipAddress,
                max: max,
                type: type,
                user: user
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.events.delete(realm: self.realmHeld) }
}
