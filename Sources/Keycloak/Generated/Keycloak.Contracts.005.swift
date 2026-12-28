import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct AdminEvents: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var adminEvents: Keycloak.Path.Realm.AdminEvents { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.AdminEvents {
    public func list(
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
    ) async throws(Keycloak.Failure) -> [Keycloak.AdminEventRepresentation] {
        try await self.contract.realms.adminEvents.list(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.AdminEvents.Request.ListQuery(
                authClient: authClient,
                authIpAddress: authIpAddress,
                authRealm: authRealm,
                authUser: authUser,
                dateFrom: dateFrom,
                dateTo: dateTo,
                direction: direction,
                first: first,
                max: max,
                operationTypes: operationTypes,
                resourcePath: resourcePath,
                resourceTypes: resourceTypes
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.adminEvents.delete(realm: self.realmHeld) }
}
