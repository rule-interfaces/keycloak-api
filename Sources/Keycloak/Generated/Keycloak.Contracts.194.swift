import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Node: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
        package let node: String
    }
}

extension Keycloak.Path.Realm.Client {
    public func node(_ node: String) -> Keycloak.Path.Realm.Client.Node { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid, node: node) }
}

extension Keycloak.Path.Realm.Client.Node {
    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.clients.nodes.delete(realm: self.realmHeld, clientUuid: self.clientUuid, node: self.node) }
}
