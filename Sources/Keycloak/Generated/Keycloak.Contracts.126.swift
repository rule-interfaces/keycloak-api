public import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz {
    public struct ResourceServer: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz {
    public var resourceServer: Keycloak.Path.Realm.Client.Authz.ResourceServer { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public func get() async throws(Keycloak.Failure) -> Keycloak.ResourceServerRepresentation {
        try await self.contract.realms.clients.authz.resourceServer.get(realm: self.realmHeld, clientUuid: self.clientUuid)
    }

    public func replace(
        id: String? = nil,
        clientId: String? = nil,
        name: String? = nil,
        allowRemoteResourceManagement: Bool? = nil,
        policyEnforcementMode: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.PolicyEnforcementMode? = nil,
        resources: [Keycloak.ResourceRepresentation]? = nil,
        policies: [Keycloak.PolicyRepresentation]? = nil,
        scopes: [Keycloak.ScopeRepresentation]? = nil,
        decisionStrategy: KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace.DecisionStrategy? = nil,
        authorizationSchema: Keycloak.AuthorizationSchema? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.replace(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Request.Replace(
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
