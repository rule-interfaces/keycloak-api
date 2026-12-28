import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var error: String?
        public var errorDescription: String?
        @Named("errorMessage")
        public var message: String?

        public init(error: String? = nil, errorDescription: String? = nil, message: String? = nil) {
            self.error = error
            self.errorDescription = errorDescription
            self.message = message
        }
    }
}

extension Keycloak.Failure.Explanation {
    public init(code: String?, reason: String?) {
        self.init(error: code, errorDescription: reason)
    }

    public var code: String? { error }

    public var reason: String? { errorDescription ?? message }
}
