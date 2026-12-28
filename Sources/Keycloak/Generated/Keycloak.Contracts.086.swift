import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm.Users {
    public struct Count: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.Users {
    public var count: Keycloak.Path.Realm.Users.Count { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Users.Count {
    public func get(
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        email: String? = nil,
        emailVerified: Bool? = nil,
        enabled: Bool? = nil,
        exact: Bool? = nil,
        firstName: String? = nil,
        idpAlias: String? = nil,
        idpUserId: String? = nil,
        lastName: String? = nil,
        q: String? = nil,
        search: String? = nil,
        username: String? = nil
    ) async throws(Keycloak.Failure) -> Int32 {
        try await self.contract.realms.users.count.get(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.Users.Count.Request.GetQuery(
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                email: email,
                emailVerified: emailVerified,
                enabled: enabled,
                exact: exact,
                firstName: firstName,
                idpAlias: idpAlias,
                idpUserId: idpUserId,
                lastName: lastName,
                q: q,
                search: search,
                username: username
            )
        )
    }
}
