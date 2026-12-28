import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct Users: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
    }
}

extension Keycloak.Path.Realm {
    public var users: Keycloak.Path.Realm.Users { .init(contract: contract, realmHeld: realmHeld) }
}

extension Keycloak.Path.Realm.Users {
    public func list(
        briefRepresentation: Bool? = nil,
        createdAfter: String? = nil,
        createdBefore: String? = nil,
        email: String? = nil,
        emailVerified: Bool? = nil,
        enabled: Bool? = nil,
        exact: Bool? = nil,
        first: Int32? = nil,
        firstName: String? = nil,
        idpAlias: String? = nil,
        idpUserId: String? = nil,
        lastName: String? = nil,
        max: Int32? = nil,
        q: String? = nil,
        search: String? = nil,
        username: String? = nil
    ) async throws(Keycloak.Failure) -> [Keycloak.UserRepresentation] {
        try await self.contract.realms.users.list(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.Users.Request.ListQuery(
                briefRepresentation: briefRepresentation,
                createdAfter: createdAfter,
                createdBefore: createdBefore,
                email: email,
                emailVerified: emailVerified,
                enabled: enabled,
                exact: exact,
                first: first,
                firstName: firstName,
                idpAlias: idpAlias,
                idpUserId: idpUserId,
                lastName: lastName,
                max: max,
                q: q,
                search: search,
                username: username
            )
        )
    }

    public func create(
        id: String? = nil,
        username: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        email: String? = nil,
        emailVerified: Bool? = nil,
        attributes: [String: [String]]? = nil,
        userProfileMetadata: Keycloak.UserProfileMetadata? = nil,
        enabled: Bool? = nil,
        self _self: String? = nil,
        origin: String? = nil,
        createdTimestamp: Int64? = nil,
        totp: Bool? = nil,
        federationLink: String? = nil,
        serviceAccountClientId: String? = nil,
        credentials: [Keycloak.CredentialRepresentation]? = nil,
        disableableCredentialTypes: [String]? = nil,
        requiredActions: [String]? = nil,
        federatedIdentities: [Keycloak.FederatedIdentityRepresentation]? = nil,
        realmRoles: [String]? = nil,
        clientRoles: [String: [String]]? = nil,
        clientConsents: [Keycloak.UserConsentRepresentation]? = nil,
        notBefore: Int32? = nil,
        verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]? = nil,
        issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]? = nil,
        applicationRoles: [String: [String]]? = nil,
        socialLinks: [Keycloak.SocialLinkRepresentation]? = nil,
        groups: [String]? = nil,
        access: [String: Bool]? = nil
    ) async throws(Keycloak.Failure) {
        try await self.contract.realms.users.create(
            realm: self.realmHeld,
            KeycloakContracts4.Realms.Users.Request.Create(
                id: id,
                username: username,
                firstName: firstName,
                lastName: lastName,
                email: email,
                emailVerified: emailVerified,
                attributes: attributes,
                userProfileMetadata: userProfileMetadata,
                enabled: enabled,
                self: _self,
                origin: origin,
                createdTimestamp: createdTimestamp,
                totp: totp,
                federationLink: federationLink,
                serviceAccountClientId: serviceAccountClientId,
                credentials: credentials,
                disableableCredentialTypes: disableableCredentialTypes,
                requiredActions: requiredActions,
                federatedIdentities: federatedIdentities,
                realmRoles: realmRoles,
                clientRoles: clientRoles,
                clientConsents: clientConsents,
                notBefore: notBefore,
                verifiableCredentials: verifiableCredentials,
                issuedVerifiableCredentials: issuedVerifiableCredentials,
                applicationRoles: applicationRoles,
                socialLinks: socialLinks,
                groups: groups,
                access: access
            )
        )
    }
}
