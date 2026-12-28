import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User.Credential {
    public struct UserLabel: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
        package let credentialId: String
    }
}

extension Keycloak.Path.Realm.User.Credential {
    public var userLabel: Keycloak.Path.Realm.User.Credential.UserLabel { .init(contract: contract, realmHeld: realmHeld, userId: userId, credentialId: credentialId) }
}

extension Keycloak.Path.Realm.User.Credential.UserLabel {
    public func replace(_ request: String) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.credentials.userLabel.replace(realm: self.realmHeld, userId: self.userId, credentialId: self.credentialId, request)
    }
}
