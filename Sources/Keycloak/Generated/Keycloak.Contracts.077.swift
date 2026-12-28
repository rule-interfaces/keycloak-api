import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Organizations: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var organizations: Keycloak.Path.Realm.Organizations { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Organizations {
    public func list(
        briefRepresentation: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        identityProvider: String? = nil,
        max: Int32? = nil,
        q: String? = nil,
        search: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation] {
        try await self.contract.realms.organizations.list(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.Organizations.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                exact: exact,
                first: first,
                identityProvider: identityProvider,
                max: max,
                q: q,
                search: search
            )
        )
    }

    public func create(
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
        try await self.contract.realms.organizations.create(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.Organizations.Request.Create(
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
}
