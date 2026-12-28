import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct Flows: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public var flows: Keycloak.Path.Realm.Authentication.Flows { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Authentication.Flows {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.AuthenticationFlowRepresentation] { try await self.contract.realms.authentication.flows.list(realm: self.realmHeld) }

    public func create(
        id: String? = nil,
        alias: String? = nil,
        description: String? = nil,
        providerId: String? = nil,
        topLevel: Bool? = nil,
        builtIn: Bool? = nil,
        authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.create(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.Authentication.Flows.Request.Create(
                id: id,
                alias: alias,
                description: description,
                providerId: providerId,
                topLevel: topLevel,
                builtIn: builtIn,
                authenticationExecutions: authenticationExecutions
            )
        )
    }
}
