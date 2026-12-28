import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.IdentityProvider {
    public struct Instance: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.IdentityProvider {
    public func instance(_ alias: String) -> Keycloak.Path.Realm.IdentityProvider.Instance { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.IdentityProvider.Instance {
    public func get() async throws(Keycloak.Failure) -> Keycloak.IdentityProviderRepresentation {
        try await self.contract.realms.identityProvider.instances.get(realm: self.realmHeld, alias: self.alias)
    }

    public func replace(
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
        try await self.contract.realms.identityProvider.instances.replace(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts3.Realms.IdentityProvider.Instances.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.identityProvider.instances.delete(realm: self.realmHeld, alias: self.alias) }
}
