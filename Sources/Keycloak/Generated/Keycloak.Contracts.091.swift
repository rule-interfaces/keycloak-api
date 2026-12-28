import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Workflows {
    public struct Migrate: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Workflows {
    public var migrate: Keycloak.Path.Realm.Workflows.Migrate { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Workflows.Migrate {
    public func create(from: String? = nil, to: String? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.workflows.migrate.create(realm: self.realmHeld, KeycloakContracts4.Realms.Workflows.Migrate.Request.CreateQuery(from: from, to: to))
    }
}
