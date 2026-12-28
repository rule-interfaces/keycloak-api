import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Group {
    public struct RoleMappings: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let groupId: String
    }
}

extension Keycloak.Path.Realm.Group {
    public var roleMappings: Keycloak.Path.Realm.Group.RoleMappings { .init(contract: contract, realmHeld: realmHeld, groupId: groupId) }
}

extension Keycloak.Path.Realm.Group.RoleMappings {
    public func get() async throws(Keycloak.Failure) -> Keycloak.MappingsRepresentation { try await self.contract.realms.groups.roleMappings.get(realm: self.realmHeld, groupId: self.groupId) }
}
