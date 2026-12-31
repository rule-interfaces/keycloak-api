import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct ScopeMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var scopeMappings: Keycloak.Path.Realm.Client.ScopeMappings { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.ScopeMappings {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation {
        try await self.contract.realms.clients.scopeMappings.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }
}
