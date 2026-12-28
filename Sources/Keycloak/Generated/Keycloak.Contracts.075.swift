import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Localization: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var localization: Keycloak.Path.Realm.Localization { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Localization {
    public func list() async throws(Keycloak.Failure) -> [String] { try await self.contract.realms.localization.list(realm: self.realmHeld) }
}
