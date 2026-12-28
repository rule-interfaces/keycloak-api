import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct KeyMetadataRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("providerId")
        public var providerId: String?
        @Named("providerPriority")
        public var providerPriority: Int64?
        public var kid: String?
        public var status: String?
        public var type: String?
        public var algorithm: String?
        @Named("publicKey")
        public var publicKey: String?
        public var certificate: String?
        public var use: Keycloak.KeyMetadataRepresentation.Use?
        @Named("validTo")
        public var validTo: Int64?

        public init(
            providerId: String? = nil,
            providerPriority: Int64? = nil,
            kid: String? = nil,
            status: String? = nil,
            type: String? = nil,
            algorithm: String? = nil,
            publicKey: String? = nil,
            certificate: String? = nil,
            use: Keycloak.KeyMetadataRepresentation.Use? = nil,
            validTo: Int64? = nil
        ) {
            self.providerId = providerId
            self.providerPriority = providerPriority
            self.kid = kid
            self.status = status
            self.type = type
            self.algorithm = algorithm
            self.publicKey = publicKey
            self.certificate = certificate
            self.use = use
            self.validTo = validTo
        }
    }
}

extension Keycloak.KeyMetadataRepresentation.Use {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SIG": .sig
            case "ENC": .enc
            case "JWT_SVID": .jwtSvid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sig: "SIG"
        case .enc: "ENC"
        case .jwtSvid: "JWT_SVID"
        case .other(let value): value
        }
    }
}

extension Keycloak.KeyMetadataRepresentation {
    public enum Use: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sig
        case enc
        case jwtSvid
        case other(String)
    }
}
