import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct ConfiguredUserStorageCredentialTypes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var configuredUserStorageCredentialTypes: Keycloak.Path.Realm.User.ConfiguredUserStorageCredentialTypes { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.ConfiguredUserStorageCredentialTypes {
    public func list() async throws(Keycloak.Failure) -> [String] { try await self.contract.realms.users.configuredUserStorageCredentialTypes.list(realm: self.realmHeld, userId: self.userId) }
}
