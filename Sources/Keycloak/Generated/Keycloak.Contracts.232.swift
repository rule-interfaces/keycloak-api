import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.Invitations {
    public struct Item: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Organization.Invitations {
    public func callAsFunction(_ id: String) -> Keycloak.Path.Realm.Organization.Invitations.Item { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, id: id) }
}

extension Keycloak.Path.Realm.Organization.Invitations.Item {
    public func get() async throws(Keycloak.Failure) -> Keycloak.OrganizationInvitationRepresentation {
        try await self.contract.realms.organizations.invitations.get(realm: self.realmHeld, orgId: self.orgId, id: self.id)
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.invitations.delete(realm: self.realmHeld, orgId: self.orgId, id: self.id) }

    public func resend() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.invitations.resend(realm: self.realmHeld, orgId: self.orgId, id: self.id) }
}
