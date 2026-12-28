import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct UnmanagedAttributes: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var unmanagedAttributes: Keycloak.Path.Realm.User.UnmanagedAttributes { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.UnmanagedAttributes {
    public func get() async throws(Keycloak.Failure) -> [String: [String]] { try await self.contract.realms.users.unmanagedAttributes.get(realm: self.realmHeld, userId: self.userId) }
}
