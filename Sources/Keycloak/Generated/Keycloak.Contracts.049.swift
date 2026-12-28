import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct CredentialRegistrators: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var credentialRegistrators: Keycloak.Path.Realm.CredentialRegistrators { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.CredentialRegistrators {
    public func list() async throws(Keycloak.Failure) -> [String] { try await self.contract.realms.credentialRegistrators.list(realm: self.realmHeld) }
}
