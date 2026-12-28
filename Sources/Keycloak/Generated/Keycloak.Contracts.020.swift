import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct PerClientConfigDescription: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var perClientConfigDescription: Keycloak.Path.Realm.Authentication.PerClientConfigDescription { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.PerClientConfigDescription {
    public func get() async throws(Keycloak.Failure) -> [String: [Keycloak.ConfigPropertyRepresentation]] {
        try await self.contract.realms.authentication.perClientConfigDescription.get(realm: self.realmHeld)
    }
}
