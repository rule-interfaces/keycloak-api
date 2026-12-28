import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GlobalRequestResult: Hashable, Sendable, JSON.Coded {
        @Named("successRequests")
        public var successRequests: [String]?
        @Named("failedRequests")
        public var failedRequests: [String]?

        public init(successRequests: [String]? = nil, failedRequests: [String]? = nil) {
            self.successRequests = successRequests
            self.failedRequests = failedRequests
        }
    }
}
