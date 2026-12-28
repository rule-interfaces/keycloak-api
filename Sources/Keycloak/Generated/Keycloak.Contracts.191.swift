import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct TestNodesAvailable: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var testNodesAvailable: Keycloak.Path.Realm.Client.TestNodesAvailable { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.TestNodesAvailable {
    public func get() async throws(Keycloak.Failure) -> Keycloak.GlobalRequestResult {
        try await self.contract.realms.clients.testNodesAvailable.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
