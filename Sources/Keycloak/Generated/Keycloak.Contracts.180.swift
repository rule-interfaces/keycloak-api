import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client {
    public struct Roles: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client {
    public var roles: Keycloak.Path.Realm.Client.Roles { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Roles {
    public func list(briefRepresentation: Bool? = nil, first: Int32? = nil, max: Int32? = nil, search: String? = nil) async throws(Keycloak.Failure) -> [Keycloak.RoleRepresentation] {
        try await self.contract.realms.clients.roles.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Roles.Request.ListQuery(briefRepresentation: briefRepresentation, first: first, max: max, search: search)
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
        try await self.contract.realms.clients.roles.create(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Roles.Request.Create(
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
