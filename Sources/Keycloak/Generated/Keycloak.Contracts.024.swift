import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct ConfigDescriptionStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let providerId: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public func configDescription(_ providerId: String) -> Keycloak.Path.Realm.Authentication.ConfigDescriptionStep { .init(contract: contract, realmHeld: realmHeld, providerId: providerId) }
}

extension Keycloak.Path.Realm.Authentication.ConfigDescriptionStep {
    public func get() async throws(Keycloak.Failure) -> Keycloak.AuthenticatorConfigInfoRepresentation {
        try await self.contract.realms.authentication.configDescription.get(realm: self.realmHeld, providerId: self.providerId)
    }
}
