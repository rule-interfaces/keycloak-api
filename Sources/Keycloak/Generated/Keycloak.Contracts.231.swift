import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct Invitations: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public var invitations: Keycloak.Path.Realm.Organization.Invitations { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Invitations {
    public func list(
        email: String? = nil,
        first: Int32? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        max: Int32? = nil,
        search: String? = nil,
        status: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.OrganizationInvitationRepresentation] {
        try await self.contract.realms.organizations.invitations.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Invitations.Request.ListQuery(email: email, first: first, firstName: firstName, lastName: lastName, max: max, search: search, status: status)
        )
    }
}
