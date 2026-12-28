import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct Flow: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let id: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public func flow(_ id: String) -> Keycloak.Path.Realm.Authentication.Flow { .init(contract: contract, realmHeld: realmHeld, id: id) }
}

extension Keycloak.Path.Realm.Authentication.Flow {
    public func get() async throws(Keycloak.Failure) -> Keycloak.AuthenticationFlowRepresentation { try await self.contract.realms.authentication.flows.get(realm: self.realmHeld, id: self.id) }

    public func replace(
        id: String? = nil,
        alias: String? = nil,
        description: String? = nil,
        providerId: String? = nil,
        topLevel: Bool? = nil,
        builtIn: Bool? = nil,
        authenticationExecutions: [Keycloak.AuthenticationExecutionExportRepresentation]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.flows.replace(
            realm: self.realmHeld,
            id: self.id,
            KeycloakContracts1.Realms.Authentication.Flows.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.flows.delete(realm: self.realmHeld, id: self.id) }
}
