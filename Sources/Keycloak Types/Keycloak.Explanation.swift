import Coder_Macros
public import HTTP
public import HTTP_Router_JSON
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, HTTP.Explanation, Hashable, Sendable {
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

extension Keycloak.Explanation {
    public init(code: String?, reason: String?) {
        self.init(error: code, errorDescription: reason)
    }

    public var code: String? { error }

    public var reason: String? { errorDescription ?? message }
}
