import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organizations.Member {
    public struct Organizations: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let memberId: String
    }
}

extension Keycloak.Path.Realm.Organizations.Member {
    public var organizations: Keycloak.Path.Realm.Organizations.Member.Organizations { .init(contract: contract, realmHeld: realmHeld, memberId: memberId) }
}

extension Keycloak.Path.Realm.Organizations.Member.Organizations {
    public func list(briefRepresentation: Bool? = nil) async throws(Keycloak.Failure) -> [Keycloak.OrganizationRepresentation] {
        try await self.contract.realms.organizations.members.organizations.list(
            realm: self.realmHeld,
            memberId: self.memberId,
            KeycloakContracts3.Realms.Organizations.Members.Organizations.Request.ListRealmMemberIdQuery(briefRepresentation: briefRepresentation)
        )
    }
}
