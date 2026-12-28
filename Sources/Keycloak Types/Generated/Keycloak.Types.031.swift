import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CertificateRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("privateKey")
        public var privateKey: String?
        @Named("publicKey")
        public var publicKey: String?
        public var certificate: String?
        public var kid: String?
        public var jwks: String?

        public init(privateKey: String? = nil, publicKey: String? = nil, certificate: String? = nil, kid: String? = nil, jwks: String? = nil) {
            self.privateKey = privateKey
            self.publicKey = publicKey
            self.certificate = certificate
            self.kid = kid
            self.jwks = jwks
        }
    }
}

extension Keycloak.CertificateRepresentation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "publicKey": publicKey as Any,
                "certificate": certificate as Any,
                "kid": kid as Any,
                "jwks": jwks as Any,
            ],
            displayStyle: .struct
        )
    }
}
