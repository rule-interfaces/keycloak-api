import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct FederatedIdentity: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var federatedIdentity: Keycloak.Path.Realm.User.FederatedIdentity { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.FederatedIdentity {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.FederatedIdentityRepresentation] {
        try await self.contract.realms.users.federatedIdentity.list(realm: self.realmHeld, userId: self.userId)
    }
}
