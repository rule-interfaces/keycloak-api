import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Clients: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var clients: Keycloak.Path.Realm.Clients { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Clients {
    public func list(
        clientId: String? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        q: String? = nil,
        search: Bool? = nil,
        viewableOnly: Bool? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.ClientRepresentation] {
        try await self.contract.realms.clients.list(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.Clients.Request.ListQuery(clientId: clientId, first: first, max: max, q: q, search: search, viewableOnly: viewableOnly)
        )
    }

    public func create(
        id: String? = nil,
        clientId: String? = nil,
        name: String? = nil,
        description: String? = nil,
        type: String? = nil,
        rootUrl: String? = nil,
        adminUrl: String? = nil,
        baseUrl: String? = nil,
        surrogateAuthRequired: Bool? = nil,
        enabled: Bool? = nil,
        alwaysDisplayInConsole: Bool? = nil,
        clientAuthenticatorType: String? = nil,
        secret: String? = nil,
        registrationAccessToken: String? = nil,
        defaultRoles: [String]? = nil,
        redirectUris: [String]? = nil,
        webOrigins: [String]? = nil,
        notBefore: Int32? = nil,
        bearerOnly: Bool? = nil,
        consentRequired: Bool? = nil,
        standardFlowEnabled: Bool? = nil,
        implicitFlowEnabled: Bool? = nil,
        directAccessGrantsEnabled: Bool? = nil,
        serviceAccountsEnabled: Bool? = nil,
        authorizationServicesEnabled: Bool? = nil,
        directGrantsOnly: Bool? = nil,
        publicClient: Bool? = nil,
        frontchannelLogout: Bool? = nil,
        protocol: String? = nil,
        attributes: [String: String]? = nil,
        authenticationFlowBindingOverrides: [String: String]? = nil,
        fullScopeAllowed: Bool? = nil,
        nodeReRegistrationTimeout: Int32? = nil,
        registeredNodes: [String: Int32]? = nil,
        protocolMappers: [Keycloak.ProtocolMapperRepresentation]? = nil,
        clientTemplate: String? = nil,
        useTemplateConfig: Bool? = nil,
        useTemplateScope: Bool? = nil,
        useTemplateMappers: Bool? = nil,
        defaultClientScopes: [String]? = nil,
        optionalClientScopes: [String]? = nil,
        authorizationSettings: Keycloak.ResourceServerRepresentation? = nil,
        access: [String: Bool]? = nil,
        origin: String? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.create(
            realm: self.realmHeld,
            KeycloakContracts2.Realms.Clients.Request.Create(
                id: id,
                clientId: clientId,
                name: name,
                description: description,
                type: type,
                rootUrl: rootUrl,
                adminUrl: adminUrl,
                baseUrl: baseUrl,
                surrogateAuthRequired: surrogateAuthRequired,
                enabled: enabled,
                alwaysDisplayInConsole: alwaysDisplayInConsole,
                clientAuthenticatorType: clientAuthenticatorType,
                secret: secret,
                registrationAccessToken: registrationAccessToken,
                defaultRoles: defaultRoles,
                redirectUris: redirectUris,
                webOrigins: webOrigins,
                notBefore: notBefore,
                bearerOnly: bearerOnly,
                consentRequired: consentRequired,
                standardFlowEnabled: standardFlowEnabled,
                implicitFlowEnabled: implicitFlowEnabled,
                directAccessGrantsEnabled: directAccessGrantsEnabled,
                serviceAccountsEnabled: serviceAccountsEnabled,
                authorizationServicesEnabled: authorizationServicesEnabled,
                directGrantsOnly: directGrantsOnly,
                publicClient: publicClient,
                frontchannelLogout: frontchannelLogout,
                protocol: `protocol`,
                attributes: attributes,
                authenticationFlowBindingOverrides: authenticationFlowBindingOverrides,
                fullScopeAllowed: fullScopeAllowed,
                nodeReRegistrationTimeout: nodeReRegistrationTimeout,
                registeredNodes: registeredNodes,
                protocolMappers: protocolMappers,
                clientTemplate: clientTemplate,
                useTemplateConfig: useTemplateConfig,
                useTemplateScope: useTemplateScope,
                useTemplateMappers: useTemplateMappers,
                defaultClientScopes: defaultClientScopes,
                optionalClientScopes: optionalClientScopes,
                authorizationSettings: authorizationSettings,
                access: access,
                origin: origin
            )
        )
    }
}
