import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Session: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let session: String
    }
}

extension Keycloak.Path.Realm {
    public func session(_ session: String) -> Keycloak.Path.Realm.Session { .init(contract: contract, realmHeld: realmHeld, session: session) }
}

extension Keycloak.Path.Realm.Session {
    public func delete(isOffline: Bool? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.sessions.delete(realm: self.realmHeld, session: self.session, KeycloakContracts3.Realms.Sessions.Request.DeleteQuery(isOffline: isOffline))
    }
}
