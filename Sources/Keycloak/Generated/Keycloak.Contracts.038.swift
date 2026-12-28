import Keycloak_Contracts_1
public import Keycloak_Types

extension Keycloak.Path.Realm.ClientPolicies {
    public struct Profiles: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm.ClientPolicies {
    public var profiles: Keycloak.Path.Realm.ClientPolicies.Profiles { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.ClientPolicies.Profiles {
    public func get(includeGlobalProfiles: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.ClientProfilesRepresentation {
        try await self.contract.realms.clientPolicies.profiles.get(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.GetQuery(includeGlobalProfiles: includeGlobalProfiles)
        )
    }

    public func replace(profiles: [Keycloak.ClientProfileRepresentation]? = nil, globalProfiles: [Keycloak.ClientProfileRepresentation]? = nil) async throws(Keycloak.Failure) {
        try await self.contract.realms.clientPolicies.profiles.replace(
            realm: self.realmHeld,
            KeycloakContracts1.Realms.ClientPolicies.Profiles.Request.Replace(profiles: profiles, globalProfiles: globalProfiles)
        )
    }
}
