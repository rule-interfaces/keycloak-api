import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Members {
    public struct InviteExistingUser: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization.Members {
    public var inviteExistingUser: Keycloak.Path.Realm.Organization.Members.InviteExistingUser { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Members.InviteExistingUser {
    public func create(clientId: String? = nil, id: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.members.inviteExistingUser.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.CreateQuery(clientId: clientId),
            KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser.Request.Create(id: id)
        )
    }
}
