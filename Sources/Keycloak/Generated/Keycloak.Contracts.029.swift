import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication.FlowAlias {
    public struct Executions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let flowAlias: String
    }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias {
    public var executions: Keycloak.Path.Realm.Authentication.FlowAlias.Executions { .init(contract: contract, realmHeld: realmHeld, flowAlias: flowAlias) }
}

extension Keycloak.Path.Realm.Authentication.FlowAlias.Executions {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.AuthenticationExecutionInfoRepresentation] {
        try await self.contract.realms.authentication.flows.executions.list(realm: self.realmHeld, flowAlias: self.flowAlias)
    }

    public func replace(
        id: String? = nil,
        requirement: String? = nil,
        displayName: String? = nil,
        alias: String? = nil,
        description: String? = nil,
        requirementChoices: [String]? = nil,
        configurable: Bool? = nil,
        authenticationFlow: Bool? = nil,
        providerId: String? = nil,
        authenticationConfig: String? = nil,
        flowId: String? = nil,
        level: Int32? = nil,
        index: Int32? = nil,
        priority: Int32? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.executions.replace(
            realm: self.realmHeld,
            flowAlias: self.flowAlias,
            KeycloakContracts1.Realms.Authentication.Flows.Executions.Request.Replace(
                id: id,
                requirement: requirement,
                displayName: displayName,
                alias: alias,
                description: description,
                requirementChoices: requirementChoices,
                configurable: configurable,
                authenticationFlow: authenticationFlow,
                providerId: providerId,
                authenticationConfig: authenticationConfig,
                flowId: flowId,
                level: level,
                index: index,
                priority: priority
            )
        )
    }
}
