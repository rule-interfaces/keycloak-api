public import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Import: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var `import`: Keycloak.Path.Realm.Client.Authz.ResourceServer.Import { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Import {
    public func create(
        id: String? = nil,
        clientId: String? = nil,
        name: String? = nil,
        allowRemoteResourceManagement: Bool? = nil,
        policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.PolicyEnforcementMode? = nil,
        resources: [Keycloak.ResourceRepresentation]? = nil,
        policies: [Keycloak.PolicyRepresentation]? = nil,
        scopes: [Keycloak.ScopeRepresentation]? = nil,
        decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create.DecisionStrategy? = nil,
        authorizationSchema: Keycloak.AuthorizationSchema? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.`import`.create(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import.Request.Create(
                id: id,
                clientId: clientId,
                name: name,
                allowRemoteResourceManagement: allowRemoteResourceManagement,
                policyEnforcementMode: policyEnforcementMode,
                resources: resources,
                policies: policies,
                scopes: scopes,
                decisionStrategy: decisionStrategy,
                authorizationSchema: authorizationSchema
            )
        )
    }
}
