import Keycloak_Contracts_3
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
    public func create(clientId: String? = nil, email: String? = nil, firstName: String? = nil, lastName: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.members.inviteUser.create(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.CreateQuery(clientId: clientId),
            KeycloakContracts3.Realms.Organizations.Members.InviteUser.Request.Create(email: email, firstName: firstName, lastName: lastName)
        )
    }
}
