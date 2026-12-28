import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct RoleMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var roleMappings: Keycloak.Path.Realm.User.RoleMappings { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.RoleMappings {
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation { try await self.contract.realms.users.roleMappings.get(realm: self.realmHeld, userId: self.userId) }
}
