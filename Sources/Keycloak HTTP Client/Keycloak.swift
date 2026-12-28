#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import Keycloak

    extension Keycloak {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Keycloak.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: token.description)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).bearer(bearer)
        }
    }
#endif
