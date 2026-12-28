import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.Credential {
    public struct MoveAfterStep: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let credentialId: String
        package let newPreviousCredentialId: String
    }
}

extension Keycloak.Path.Realm.User.Credential {
    public func moveAfter(_ newPreviousCredentialId: String) -> Keycloak.Path.Realm.User.Credential.MoveAfterStep {
        .init(contract: contract, realmHeld: realmHeld, userId: userId, credentialId: credentialId, newPreviousCredentialId: newPreviousCredentialId)
    }
}

extension Keycloak.Path.Realm.User.Credential.MoveAfterStep {
    public func move() async throws(Keycloak.Failure) {
        try await self.contract.realms.users.credentials.moveAfter.move(
            realm: self.realmHeld,
            userId: self.userId,
            credentialId: self.credentialId,
            newPreviousCredentialId: self.newPreviousCredentialId
        )
    }
}
