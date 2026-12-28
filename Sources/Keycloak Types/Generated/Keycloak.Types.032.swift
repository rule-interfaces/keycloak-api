import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CredentialRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var type: String?
        @Named("userLabel")
        public var userLabel: String?
        @Named("createdDate")
        public var createdDate: Int64?
        @Named("secretData")
        public var secretData: String?
        @Named("credentialData")
        public var credentialData: String?
        public var priority: Int32?
        public var value: String?
        public var temporary: Bool?
        public var device: String?
        @Named("hashedSaltedValue")
        public var hashedSaltedValue: String?
        public var salt: String?
        @Named("hashIterations")
        public var hashIterations: Int32?
        public var counter: Int32?
        public var algorithm: String?
        public var digits: Int32?
        public var period: Int32?
        public var config: [String: [String]]?
        @Named("federationLink")
        public var federationLink: String?

        public init(
            id: String? = nil,
            type: String? = nil,
            userLabel: String? = nil,
            createdDate: Int64? = nil,
            secretData: String? = nil,
            credentialData: String? = nil,
            priority: Int32? = nil,
            value: String? = nil,
            temporary: Bool? = nil,
            device: String? = nil,
            hashedSaltedValue: String? = nil,
            salt: String? = nil,
            hashIterations: Int32? = nil,
            counter: Int32? = nil,
            algorithm: String? = nil,
            digits: Int32? = nil,
            period: Int32? = nil,
            config: [String: [String]]? = nil,
            federationLink: String? = nil
        ) {
            self.id = id
            self.type = type
            self.userLabel = userLabel
            self.createdDate = createdDate
            self.secretData = secretData
            self.credentialData = credentialData
            self.priority = priority
            self.value = value
            self.temporary = temporary
            self.device = device
            self.hashedSaltedValue = hashedSaltedValue
            self.salt = salt
            self.hashIterations = hashIterations
            self.counter = counter
            self.algorithm = algorithm
            self.digits = digits
            self.period = period
            self.config = config
            self.federationLink = federationLink
        }
    }
}

extension Keycloak.CredentialRepresentation: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id as Any,
                "type": type as Any,
                "userLabel": userLabel as Any,
                "createdDate": createdDate as Any,
                "secretData": secretData.map { _ in "hidden" } as Any,
                "credentialData": credentialData as Any,
                "priority": priority as Any,
                "value": value.map { _ in "hidden" } as Any,
                "temporary": temporary as Any,
                "device": device as Any,
                "hashedSaltedValue": hashedSaltedValue as Any,
                "salt": salt as Any,
                "hashIterations": hashIterations as Any,
                "counter": counter as Any,
                "algorithm": algorithm as Any,
                "digits": digits as Any,
                "period": period as Any,
                "config": config as Any,
                "federationLink": federationLink as Any,
            ],
            displayStyle: .struct
        )
    }
}
