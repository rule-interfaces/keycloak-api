public import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Members {
    public struct InviteUser: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization.Members {
    public var inviteUser: Keycloak.Path.Realm.Organization.Members.InviteUser { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Members.InviteUser {
    public func create(
        _ query: KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.CreateQuery,
        _ request: KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.Create
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.members.inviteUser.create(realm: self.realmHeld, orgId: self.orgId, query, request)
    }
}
