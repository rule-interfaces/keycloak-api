import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Users.Profile {
    public struct Metadata: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Users.Profile {
    public var metadata: Keycloak.Path.Realm.Users.Profile.Metadata { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Users.Profile.Metadata {
    public func get() async throws(Keycloak.Failure) -> Keycloak.UserProfileMetadata { try await self.contract.realms.users.profile.metadata.get(realm: self.realmHeld) }
}
