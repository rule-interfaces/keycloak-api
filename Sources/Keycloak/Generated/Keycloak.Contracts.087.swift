public import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Users {
    public struct Profile: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Users {
    public var profile: Keycloak.Path.Realm.Users.Profile { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Users.Profile {
    public func get() async throws(Keycloak.Failure) -> Keycloak.UPConfig { try await self.contract.realms.users.profile.get(realm: self.realmHeld) }

    public func replace(
        attributes: [Keycloak.UPAttribute]? = nil,
        groups: [Keycloak.UPGroup]? = nil,
        unmanagedAttributePolicy: KeycloakContracts4.Realms.Users.Profile.Request.Replace.UnmanagedAttributePolicy? = nil
    ) async throws(Keycloak.Failure) -> Keycloak.UPConfig {
        try await self.contract.realms.users.profile.replace(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.Users.Profile.Request.Replace(attributes: attributes, groups: groups, unmanagedAttributePolicy: unmanagedAttributePolicy)
        )
    }
}
