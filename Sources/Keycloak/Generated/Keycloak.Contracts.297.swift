import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct FederatedIdentityStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let provider: String
    }
}

extension Keycloak.Path.Realm.User {
    public func federatedIdentity(_ provider: String) -> Keycloak.Path.Realm.User.FederatedIdentityStep { .init(contract: contract, realmHeld: realmHeld, userId: userId, provider: provider) }
}

extension Keycloak.Path.Realm.User.FederatedIdentityStep {
    public func create(identityProvider: String? = nil, userId: String? = nil, userName: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.federatedIdentity.create(
            realm: self.realmHeld,
            userId: self.userId,
            provider: self.provider,
            KeycloakContracts4.Realms.Users.FederatedIdentity.Request.Create(identityProvider: identityProvider, userId: userId, userName: userName)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.users.federatedIdentity.delete(realm: self.realmHeld, userId: self.userId, provider: self.provider) }
}
