import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Roles: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var roles: Keycloak.Path.Realm.Roles { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Roles {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.roles.list(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.Roles.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max, search: search)
        )
    }

    public func create(
        id: String? = nil,
        name: String? = nil,
        description: String? = nil,
        scopeParamRequired: Bool? = nil,
        composite: Bool? = nil,
        composites: Keycloak.Composites? = nil,
        clientRole: Bool? = nil,
        containerId: String? = nil,
        attributes: [String: [String]]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.roles.create(
            realm: self.realmHeld,
            KeycloakContracts3.Realms.Roles.Request.Create(
                id: id,
                name: name,
                description: description,
                scopeParamRequired: scopeParamRequired,
                composite: composite,
                composites: composites,
                clientRole: clientRole,
                containerId: containerId,
                attributes: attributes
            )
        )
    }
}
