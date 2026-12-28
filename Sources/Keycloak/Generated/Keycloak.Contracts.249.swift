import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct IdentityProvider: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public func identityProvider(_ alias: String) -> Keycloak.Path.Realm.Organization.IdentityProvider { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, alias: alias) }
}

extension Keycloak.Path.Realm.Organization.IdentityProvider {
    public func get() async throws(Keycloak.Failure) -> Keycloak.IdentityProviderRepresentation {
        try await self.contract.realms.organizations.identityProviders.get(realm: self.realmHeld, orgId: self.orgId, alias: self.alias)
    }

    public func replace(organizationId: String? = nil, autoMembership: Bool? = nil, membershipType: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.organizations.identityProviders.replace(
            realm: self.realmHeld,
            orgId: self.orgId,
            alias: self.alias,
            KeycloakContracts3.Realms.Organizations.IdentityProviders.Request.Replace(organizationId: organizationId, autoMembership: autoMembership, membershipType: membershipType)
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.organizations.identityProviders.delete(realm: self.realmHeld, orgId: self.orgId, alias: self.alias) }
}
