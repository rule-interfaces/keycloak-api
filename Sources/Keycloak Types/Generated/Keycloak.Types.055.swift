import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MemberRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var username: String?
        @Named("firstName")
        public var firstName: String?
        @Named("lastName")
        public var lastName: String?
        public var email: String?
        @Named("emailVerified")
        public var emailVerified: Bool?
        public var attributes: [String: [String]]?
        @Named("userProfileMetadata")
        public var userProfileMetadata: Keycloak.UserProfileMetadata?
        public var enabled: Bool?
        public var `self`: String?
        public var origin: String?
        @Named("createdTimestamp")
        public var createdTimestamp: Int64?
        public var totp: Bool?
        @Named("federationLink")
        public var federationLink: String?
        @Named("serviceAccountClientId")
        public var serviceAccountClientId: String?
        public var credentials: [Keycloak.CredentialRepresentation]?
        @Named("disableableCredentialTypes")
        public var disableableCredentialTypes: [String]?
        @Named("requiredActions")
        public var requiredActions: [String]?
        @Named("federatedIdentities")
        public var federatedIdentities: [Keycloak.FederatedIdentityRepresentation]?
        @Named("realmRoles")
        public var realmRoles: [String]?
        @Named("clientRoles")
        public var clientRoles: [String: [String]]?
        @Named("clientConsents")
        public var clientConsents: [Keycloak.UserConsentRepresentation]?
        @Named("notBefore")
        public var notBefore: Int32?
        @Named("verifiableCredentials")
        public var verifiableCredentials: [Keycloak.UserVerifiableCredentialRepresentation]?
        @Named("issuedVerifiableCredentials")
        public var issuedVerifiableCredentials: [Keycloak.IssuedVerifiableCredentialRepresentation]?
        @Named("applicationRoles")
        public var applicationRoles: [String: [String]]?
        @Named("socialLinks")
        public var socialLinks: [Keycloak.SocialLinkRepresentation]?
        public var groups: [String]?
        public var access: [String: Bool]?
        @Named("membershipType")
        public var membershipType: Keycloak.MemberRepresentation.MembershipType?

        public init(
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
            access: [String: Bool]? = nil,
            membershipType: Keycloak.MemberRepresentation.MembershipType? = nil
        ) {
            self.id = id
            self.username = username
            self.firstName = firstName
            self.lastName = lastName
            self.email = email
            self.emailVerified = emailVerified
            self.attributes = attributes
            self.userProfileMetadata = userProfileMetadata
            self.enabled = enabled
            self.`self` = _self
            self.origin = origin
            self.createdTimestamp = createdTimestamp
            self.totp = totp
            self.federationLink = federationLink
            self.serviceAccountClientId = serviceAccountClientId
            self.credentials = credentials
            self.disableableCredentialTypes = disableableCredentialTypes
            self.requiredActions = requiredActions
            self.federatedIdentities = federatedIdentities
            self.realmRoles = realmRoles
            self.clientRoles = clientRoles
            self.clientConsents = clientConsents
            self.notBefore = notBefore
            self.verifiableCredentials = verifiableCredentials
            self.issuedVerifiableCredentials = issuedVerifiableCredentials
            self.applicationRoles = applicationRoles
            self.socialLinks = socialLinks
            self.groups = groups
            self.access = access
            self.membershipType = membershipType
        }
    }
}

extension Keycloak.MemberRepresentation.MembershipType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNMANAGED": .unmanaged
            case "MANAGED": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unmanaged: "UNMANAGED"
        case .managed: "MANAGED"
        case .other(let value): value
        }
    }
}

extension Keycloak.MemberRepresentation {
    public enum MembershipType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unmanaged
        case managed
        case other(String)
    }
}
