public import JSON
import Keycloak_Contracts_4
public import Keycloak_Types

extension Keycloak.Path.Realm {
    public struct User: Sendable {
        package let contract: KeycloakContracts.API
        package let realmHeld: String
        package let userId: String
    }
}

extension Keycloak.Path.Realm {
    public func user(_ userId: String) -> Keycloak.Path.Realm.User { .init(contract: contract, realmHeld: realmHeld, userId: userId) }
}

extension Keycloak.Path.Realm.User {
    public func get(userProfileMetadata: Bool? = nil) async throws(Keycloak.Failure) -> Keycloak.UserRepresentation {
        try await self.contract.realms.users.get(realm: self.realmHeld, userId: self.userId, KeycloakContracts4.Realms.Users.Request.GetQuery(userProfileMetadata: userProfileMetadata))
    }

    public func replace(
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
        try await self.contract.realms.users.replace(
            realm: self.realmHeld,
            userId: self.userId,
            KeycloakContracts4.Realms.Users.Request.Replace(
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

    public func delete() async throws(Keycloak.Failure) { try await self.contract.realms.users.delete(realm: self.realmHeld, userId: self.userId) }

    public func impersonation() async throws(Keycloak.Failure) -> JSON { try await self.contract.realms.users.impersonation(realm: self.realmHeld, userId: self.userId) }

    public func logout() async throws(Keycloak.Failure) { try await self.contract.realms.users.logout(realm: self.realmHeld, userId: self.userId) }
}
