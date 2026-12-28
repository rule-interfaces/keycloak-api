import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct Instances: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public var instances: Keycloak.Path.Realm.IdentityProvider.Instances { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instances {
    public func list(
        briefRepresentation: Bool? = nil,
        capability: String? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        realmOnly: Bool? = nil,
        search: String? = nil,
        type: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderRepresentation] {
        try await self.contract.realms.identityProvider.instances.list(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                capability: capability,
                first: first,
                max: max,
                realmOnly: realmOnly,
                search: search,
                type: type
            )
        )
    }

    public func create(
        alias: String? = nil,
        displayName: String? = nil,
        internalId: String? = nil,
        providerId: String? = nil,
        enabled: Bool? = nil,
        updateProfileFirstLoginMode: String? = nil,
        trustEmail: Bool? = nil,
        storeToken: Bool? = nil,
        addReadTokenRoleOnCreate: Bool? = nil,
        authenticateByDefault: Bool? = nil,
        linkOnly: Bool? = nil,
        hideOnLogin: Bool? = nil,
        firstBrokerLoginFlowAlias: String? = nil,
        postBrokerLoginFlowAlias: String? = nil,
        organizationLinks: [Keycloak.OrganizationIdentityProviderLinkRepresentation]? = nil,
        config: [String: String]? = nil,
        types: [String]? = nil,
        updateProfileFirstLogin: Bool? = nil,
        organizationId: String? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.identityProvider.instances.create(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Create(
                alias: alias,
                displayName: displayName,
                internalId: internalId,
                providerId: providerId,
                enabled: enabled,
                updateProfileFirstLoginMode: updateProfileFirstLoginMode,
                trustEmail: trustEmail,
                storeToken: storeToken,
                addReadTokenRoleOnCreate: addReadTokenRoleOnCreate,
                authenticateByDefault: authenticateByDefault,
                linkOnly: linkOnly,
                hideOnLogin: hideOnLogin,
                firstBrokerLoginFlowAlias: firstBrokerLoginFlowAlias,
                postBrokerLoginFlowAlias: postBrokerLoginFlowAlias,
                organizationLinks: organizationLinks,
                config: config,
                types: types,
                updateProfileFirstLogin: updateProfileFirstLogin,
                organizationId: organizationId
            )
        )
    }
}
