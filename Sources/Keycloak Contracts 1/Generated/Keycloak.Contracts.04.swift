public import HTTP
public import HTTP_Router_Interface
public import Interface

extension KeycloakContracts1.Realms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AttackDetection: AttackDetection.Interface, Sendable {
        public protocol Interface {
            var bruteForce: KeycloakContracts1.Realms.AttackDetection.BruteForce { get }
        }
    }
}

extension KeycloakContracts1.Realms.AttackDetection: HTTP.Interface {}
