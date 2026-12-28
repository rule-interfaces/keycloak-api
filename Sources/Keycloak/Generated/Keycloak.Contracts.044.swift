import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct ClientTypes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clientTypes: Keycloak.Path.Realm.ClientTypes { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientTypes {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ClientTypesRepresentation { try await self.contract.realms.clientTypes.get(realm: self.realmHeld) }

    public func replace(clientTypes: [Keycloak.ClientTypeRepresentation]? = nil, globalClientTypes: [Keycloak.ClientTypeRepresentation]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientTypes.replace(realm: self.realmHeld, KeycloakContracts1.Realms.ClientTypes.Request.Replace(clientTypes: clientTypes, globalClientTypes: globalClientTypes))
    }
}
