public import HTTP
public import HTTP_Router_Reply
public import JSON
import Keycloak_Contracts_2
public import Keycloak_Types

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public struct Policy: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let clientUuid: String
    }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer {
    public var policy: Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy { .init(contract: contract, realmHeld: realmHeld, clientUuid: clientUuid) }
}

extension Keycloak.Path.Realm.Client.Authz.ResourceServer.Policy {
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
        try await self.contract.realms.clients.authz.resourceServer.policy.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Request.ListQuery(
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
        try await self.contract.realms.clients.authz.resourceServer.policy.create(realm: self.realmHeld, clientUuid: self.clientUuid, request)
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
        try await self.contract.realms.clients.authz.resourceServer.policy.list(
            realm: self.realmHeld,
            clientUuid: self.clientUuid,
            KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Request.ListQuery(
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
