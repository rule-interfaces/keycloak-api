public import Keycloak

extension Keycloak.API.Realms {
    public enum Laws {}
}

extension Keycloak.API.Realms.Laws {
    public static func reads(_ call: Keycloak.API.Realms.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Keycloak.API.Realms.router)
    }
}
