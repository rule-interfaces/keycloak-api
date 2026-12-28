public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms.AttackDetection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BruteForce: BruteForce.Interface, Sendable {
        public protocol Interface {
            var users: KeycloakContracts1.Realms.AttackDetection.BruteForce.Users { get }
        }
    }
}

extension KeycloakContracts1.Realms.AttackDetection.BruteForce: HTTP.Interface {}
