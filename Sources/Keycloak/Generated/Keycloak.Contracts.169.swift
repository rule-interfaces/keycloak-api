import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Nodes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var nodes: Keycloak.Path.Realm.Client.Nodes { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Nodes {
    public func create(_ request: [String: String]) async throws(Keycloak.Failure) { try await self.contract.realms.clients.nodes.create(realm: self.realmHeld, clientUuid: self.clientUuid, request) }
}
