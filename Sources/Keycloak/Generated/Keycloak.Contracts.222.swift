import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Organization: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm {
    public func organization(_ orgId: String) -> Keycloak.Path.Realm.Organization { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization {
    public func get() async throws(Keycloak.Failure) -> Keycloak.OrganizationRepresentation { try await self.contract.realms.organizations.get(realm: self.realmHeld, orgId: self.orgId) }

    public func replace(
        id: String? = nil,
        name: String? = nil,
        alias: String? = nil,
        enabled: Bool? = nil,
        description: String? = nil,
        redirectUrl: String? = nil,
        attributes: [String: [String]]? = nil,
        domains: [Keycloak.OrganizationDomainRepresentation]? = nil,
        members: [Keycloak.MemberRepresentation]? = nil,
        identityProviders: [Keycloak.IdentityProviderRepresentation]? = nil,
        groups: [Keycloak.GroupRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.replace(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Request.Replace(
                id: id,
                name: name,
                alias: alias,
                enabled: enabled,
                description: description,
                redirectUrl: redirectUrl,
                attributes: attributes,
                domains: domains,
                members: members,
                identityProviders: identityProviders,
                groups: groups
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.delete(realm: self.realmHeld, orgId: self.orgId) }
}
