import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Members {
    public struct Count: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization.Members {
    public var count: Keycloak.Path.Realm.Organization.Members.Count { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Members.Count {
    public func get() async throws(Keycloak.Failure) -> Int64 { try await self.contract.realms.organizations.members.count.get(realm: self.realmHeld, orgId: self.orgId) }
}
