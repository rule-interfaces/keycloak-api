import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct Executions: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var executions: Keycloak.Path.Realm.Authentication.Executions { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.Executions {
    public func create(
        authenticatorConfig: String? = nil,
        authenticator: String? = nil,
        authenticatorFlow: Bool? = nil,
        requirement: String? = nil,
        priority: Int32? = nil,
        autheticatorFlow: Bool? = nil,
        id: String? = nil,
        flowId: String? = nil,
        parentFlow: String? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.executions.create(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.Authentication.Executions.Request.Create(
                authenticatorConfig: authenticatorConfig,
                authenticator: authenticator,
                authenticatorFlow: authenticatorFlow,
                requirement: requirement,
                priority: priority,
                autheticatorFlow: autheticatorFlow,
                id: id,
                flowId: flowId,
                parentFlow: parentFlow
            )
        )
    }
}
