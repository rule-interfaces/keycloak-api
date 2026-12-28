public import Keycloak

extension Keycloak.API {
    public enum Laws {}
}

extension Keycloak.API.Laws {
    public static func reads(_ call: Keycloak.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Keycloak.API.router)
    }
}
