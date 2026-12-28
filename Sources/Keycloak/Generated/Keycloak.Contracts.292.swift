import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Consent: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let client: String
    }
}

extension Keycloak.Path.Realm.User {
    public func consent(_ client: String) -> Keycloak.Path.Realm.User.Consent { .init(contract: contract, realmHeld: realmHeld, userId: userId, client: client) }
}

extension Keycloak.Path.Realm.User.Consent {
    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.users.consents.delete(realm: self.realmHeld, userId: self.userId, client: self.client) }
}
