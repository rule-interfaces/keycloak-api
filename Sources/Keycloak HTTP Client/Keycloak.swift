#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    public import IETF_RFC_9110
    public import Keycloak

    extension Keycloak {
        public static func client(
            at origin: IETF.RFC.`3986`.URI,
            token: Keycloak.Token,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try client.origin(origin).bearer(token: token.description)
        }
    }
#endif
