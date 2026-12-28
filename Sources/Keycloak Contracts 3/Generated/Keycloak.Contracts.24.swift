public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts3.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IdentityProvider: IdentityProvider.Interface, Sendable {
        public protocol Interface {
            var importConfig: KeycloakContracts3.Realms.IdentityProvider.ImportConfig { get }
            var instances: KeycloakContracts3.Realms.IdentityProvider.Instances { get }
            var providers: KeycloakContracts3.Realms.IdentityProvider.Providers { get }
            var uploadCertificate: KeycloakContracts3.Realms.IdentityProvider.UploadCertificate { get }
        }
    }
}

extension KeycloakContracts3.Realms.IdentityProvider: HTTP.Interface {}
