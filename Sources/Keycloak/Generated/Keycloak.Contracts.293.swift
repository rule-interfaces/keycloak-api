import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Credential: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let credentialId: String
    }
}

extension Keycloak.Path.Realm.User {
    public func credential(_ credentialId: String) -> Keycloak.Path.Realm.User.Credential { .init(contract: contract, realmHeld: realmHeld, userId: userId, credentialId: credentialId) }
}

extension Keycloak.Path.Realm.User.Credential {
    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.users.credentials.delete(realm: self.realmHeld, userId: self.userId, credentialId: self.credentialId) }

    public func moveToFirst() async throws(Keycloak.Failure) {
        try await self.contract.realms.users.credentials.moveToFirst(realm: self.realmHeld, userId: self.userId, credentialId: self.credentialId)
    }
}
