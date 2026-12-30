public import HTTP
public import HTTP_Router_JSON

extension Keycloak {
    public typealias Failure = HTTP.Explained<Keycloak.Explanation>
}
