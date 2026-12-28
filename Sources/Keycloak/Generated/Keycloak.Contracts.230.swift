import Keycloak_Contracts_3
public import Keycloak_Types

extension Keycloak.Path.Realm.Organization {
    public struct IdentityProviders: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let orgId: String
    }
}

extension Keycloak.Path.Realm.Organization {
    public var identityProviders: Keycloak.Path.Realm.Organization.IdentityProviders { .init(contract: contract, realmHeld: realmHeld, orgId: orgId) }
}

extension Keycloak.Path.Realm.Organization.IdentityProviders {
    public func list() async throws(Keycloak.Failure) -> [Keycloak.IdentityProviderRepresentation] {
        try await self.contract.realms.organizations.identityProviders.list(realm: self.realmHeld, orgId: self.orgId)
    }

    public func create(_ request: String) async throws(Keycloak.Failure) { try await self.contract.realms.organizations.identityProviders.create(realm: self.realmHeld, orgId: self.orgId, request) }
}
