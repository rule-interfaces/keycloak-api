public import HTTP
public import HTTP_Router_Reply
public import JSON
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Permission: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var permission: Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Permission {
    public func list(
        fields: String? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        name: String? = nil,
        owner: String? = nil,
        permission: Bool? = nil,
        policyId: String? = nil,
        resource: String? = nil,
        resourceType: String? = nil,
        scope: String? = nil,
        type: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.AbstractPolicyRepresentation]? {
        try await self.contract.realms.clients.authz.resourceServer.permission.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Request.ListQuery(
                fields: fields,
                first: first,
                max: max,
                name: name,
                owner: owner,
                permission: permission,
                policyId: policyId,
                resource: resource,
                resourceType: resourceType,
                scope: scope,
                type: type
            )
        ).body
    }

    public func create(_ request: JSON) async throws(Keycloak.Failure) {
        try await self.contract.realms.clients.authz.resourceServer.permission.create(realm: self.realmHeld, clientUuid: self.clientUuid, request)
    }

    public func listReply(
        fields: String? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        name: String? = nil,
        owner: String? = nil,
        permission: Bool? = nil,
        policyId: String? = nil,
        resource: String? = nil,
        resourceType: String? = nil,
        scope: String? = nil,
        type: String? = nil
    ) async throws(Keycloak.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Keycloak.AbstractPolicyRepresentation]?> {
        try await self.contract.realms.clients.authz.resourceServer.permission.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Request.ListQuery(
                fields: fields,
                first: first,
                max: max,
                name: name,
                owner: owner,
                permission: permission,
                policyId: policyId,
                resource: resource,
                resourceType: resourceType,
                scope: scope,
                type: type
            )
        )
    }
}
