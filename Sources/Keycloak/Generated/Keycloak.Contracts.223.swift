import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct Members: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public var members: Keycloak.Path.Realm.Organization.Members { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.Members {
    public func list(
        briefRepresentation: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        max: Int32? = nil,
        membershipType: String? = nil,
        search: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.MemberRepresentation] {
        try await self.contract.realms.organizations.members.list(
            realm: self.realmHeld,
            orgId: self.orgId,
            KeycloakContracts3.Realms.Organizations.Members.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                exact: exact,
                first: first,
                max: max,
                membershipType: membershipType,
                search: search
            )
        )
    }

    public func create(_ request: String) async throws(Keycloak.Failure) { try await self.contract.realms.organizations.members.create(realm: self.realmHeld, orgId: self.orgId, request) }
}
