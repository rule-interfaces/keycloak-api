import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Confirmation: Hashable, Sendable, JSON.Coded {
        @Named("x5t#S256")
        public var x5tS256: String?
        public var jkt: String?
        @Named("kc-jkt-type")
        public var kcJktType: String?

        public init(x5tS256: String? = nil, jkt: String? = nil, kcJktType: String? = nil) {
            self.x5tS256 = x5tS256
            self.jkt = jkt
            self.kcJktType = kcJktType
        }
    }
}
