import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct FederatedIdentityLinks: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var federatedIdentityLinks: Keycloak.Path.Realm.User.FederatedIdentityLinks { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.FederatedIdentityLinks {
    public func list(first: Int32? = nil, linked: Bool? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.FederatedIdentityLinkRepresentation] {
        try await self.contract.realms.users.federatedIdentityLinks.list(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.FederatedIdentityLinks.Request.ListQuery(first: first, linked: linked, max: max, search: search)
        )
    }
}
