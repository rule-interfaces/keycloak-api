import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.Authentication {
    public struct RequiredAction: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let alias: String
    }
}

extension Keycloak.Path.Realm.Authentication {
    public func requiredAction(_ alias: String) -> Keycloak.Path.Realm.Authentication.RequiredAction { .init(contract: contract, realmHeld: realmHeld, alias: alias) }
}

extension Keycloak.Path.Realm.Authentication.RequiredAction {
    public func get() async throws(Keycloak.Failure) -> Keycloak.RequiredActionProviderRepresentation {
        try await self.contract.realms.authentication.requiredActions.get(realm: self.realmHeld, alias: self.alias)
    }

    public func replace(
        alias: String? = nil,
        name: String? = nil,
        providerId: String? = nil,
        enabled: Bool? = nil,
        defaultAction: Bool? = nil,
        priority: Int32? = nil,
        config: [String: String]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.authentication.requiredActions.replace(
            realm: self.realmHeld,
            alias: self.alias,
            KeycloakContracts1.Realms.Authentication.RequiredActions.Request.Replace(
                alias: alias,
                name: name,
                providerId: providerId,
                enabled: enabled,
                defaultAction: defaultAction,
                priority: priority,
                config: config
            )
        )
    }

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.requiredActions.delete(realm: self.realmHeld, alias: self.alias) }

    public func lowerPriority() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.requiredActions.lowerPriority(realm: self.realmHeld, alias: self.alias) }

    public func raisePriority() async throws(Keycloak.Failure) { try await self.contract.realms.authentication.requiredActions.raisePriority(realm: self.realmHeld, alias: self.alias) }
}
