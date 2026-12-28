import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public var jti: String?
        public var exp: Int64?
        public var nbf: Int64?
        public var iat: Int64?
        public var iss: String?
        public var sub: String?
        public var typ: String?
        public var azp: String?
        @Named("otherClaims")
        public var otherClaims: JSON?
        public var nonce: String?
        public var authTime: Int64?
        public var sid: String?
        public var atHash: String?
        public var cHash: String?
        public var name: String?
        public var givenName: String?
        public var familyName: String?
        public var middleName: String?
        public var nickname: String?
        public var preferredUsername: String?
        public var profile: String?
        public var picture: String?
        public var website: String?
        public var email: String?
        public var emailVerified: Bool?
        public var gender: String?
        public var birthdate: String?
        public var zoneinfo: String?
        public var locale: String?
        public var phoneNumber: String?
        public var phoneNumberVerified: Bool?
        public var updatedAt: Int64?
        public var claimsLocales: String?
        public var acr: String?
        public var sHash: String?
        @Named("trusted-certs")
        public var trustedCerts: [String]?
        @Named("allowed-origins")
        public var allowedOrigins: [String]?
        public var realmAccess: Keycloak.Access?
        public var resourceAccess: [String: Keycloak.Access]?
        public var authorization: Keycloak.Authorization?
        public var cnf: Keycloak.Confirmation?
        public var scope: String?
        public var authorizationDetails: [Keycloak.AuthorizationDetailsJSONRepresentation]?

        @inline(never)
        public init(
            jti: String? = nil,
            exp: Int64? = nil,
            nbf: Int64? = nil,
            iat: Int64? = nil,
            iss: String? = nil,
            sub: String? = nil,
            typ: String? = nil,
            azp: String? = nil,
            otherClaims: JSON? = nil,
            nonce: String? = nil,
            authTime: Int64? = nil,
            sid: String? = nil,
            atHash: String? = nil,
            cHash: String? = nil,
            name: String? = nil,
            givenName: String? = nil,
            familyName: String? = nil,
            middleName: String? = nil,
            nickname: String? = nil,
            preferredUsername: String? = nil,
            profile: String? = nil,
            picture: String? = nil,
            website: String? = nil,
            email: String? = nil,
            emailVerified: Bool? = nil,
            gender: String? = nil,
            birthdate: String? = nil,
            zoneinfo: String? = nil,
            locale: String? = nil,
            phoneNumber: String? = nil,
            phoneNumberVerified: Bool? = nil,
            updatedAt: Int64? = nil,
            claimsLocales: String? = nil,
            acr: String? = nil,
            sHash: String? = nil,
            trustedCerts: [String]? = nil,
            allowedOrigins: [String]? = nil,
            realmAccess: Keycloak.Access? = nil,
            resourceAccess: [String: Keycloak.Access]? = nil,
            authorization: Keycloak.Authorization? = nil,
            cnf: Keycloak.Confirmation? = nil,
            scope: String? = nil,
            authorizationDetails: [Keycloak.AuthorizationDetailsJSONRepresentation]? = nil
        ) {
            self.jti = jti
            self.exp = exp
            self.nbf = nbf
            self.iat = iat
            self.iss = iss
            self.sub = sub
            self.typ = typ
            self.azp = azp
            self.otherClaims = otherClaims
            self.nonce = nonce
            self.authTime = authTime
            self.sid = sid
            self.atHash = atHash
            self.cHash = cHash
            self.name = name
            self.givenName = givenName
            self.familyName = familyName
            self.middleName = middleName
            self.nickname = nickname
            self.preferredUsername = preferredUsername
            self.profile = profile
            self.picture = picture
            self.website = website
            self.email = email
            self.emailVerified = emailVerified
            self.gender = gender
            self.birthdate = birthdate
            self.zoneinfo = zoneinfo
            self.locale = locale
            self.phoneNumber = phoneNumber
            self.phoneNumberVerified = phoneNumberVerified
            self.updatedAt = updatedAt
            self.claimsLocales = claimsLocales
            self.acr = acr
            self.sHash = sHash
            self.trustedCerts = trustedCerts
            self.allowedOrigins = allowedOrigins
            self.realmAccess = realmAccess
            self.resourceAccess = resourceAccess
            self.authorization = authorization
            self.cnf = cnf
            self.scope = scope
            self.authorizationDetails = authorizationDetails
        }
    }
}
