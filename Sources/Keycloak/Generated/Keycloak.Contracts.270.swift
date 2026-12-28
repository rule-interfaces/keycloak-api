public import JSON
import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.User {
    public struct Consents: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm.User {
    public var consents: Keycloak.Path.Realm.User.Consents { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User.Consents {
    public func list() async throws(Keycloak.Failure) -> [JSON] { try await self.contract.realms.users.consents.list(realm: self.realmHeld, userId: self.userId) }
}
