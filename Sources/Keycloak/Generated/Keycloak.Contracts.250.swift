import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization.IdentityProvider {
    public struct Groups: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.Organization.IdentityProvider {
    public var groups: Keycloak.Path.Realm.Organization.IdentityProvider.Groups { .init(contract: contract, realmHeld: realmHeld, orgId: orgId, alias: alias) }
}

extension Keycloak.Path.Realm.Organization.IdentityProvider.Groups {
    public func list(
        briefRepresentation: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        q: String? = nil,
        search: String? = nil,
        subGroupsCount: Bool? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.GroupRepresentation] {
        try await self.contract.realms.organizations.identityProviders.groups.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            alias: self.alias,
            KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                exact: exact,
                first: first,
                max: max,
                q: q,
                search: search,
                subGroupsCount: subGroupsCount
            )
        )
    }
}
