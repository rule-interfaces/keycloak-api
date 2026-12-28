public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import Keycloak_Types

extension KeycloakContracts3.Realms.Organizations.Members {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MembershipType: MembershipType.Interface, Sendable {
        public protocol Interface {
            func replace(realm: String, orgId: String, memberId: String, _ request: KeycloakContracts3.Realms.Organizations.Members.MembershipType.Request.ReplaceBody) async throws(Keycloak.Failure)
        }
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.MembershipType: HTTP.Interface {}

extension KeycloakContracts3.Realms.Organizations.Members.MembershipType.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "admin/realms"
        \.realm
        "organizations"
        \.orgId
        "members"
        \.memberId
        "membership-type"
        HTTP.Body.json(KeycloakContracts3.Realms.Organizations.Members.MembershipType.Request.ReplaceBody.self)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.MembershipType {
    public enum Request {}
}

extension KeycloakContracts3.Realms.Organizations.Members.MembershipType.Request {
    public enum ReplaceBody: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unmanaged
        case managed
        case other(String)
    }
}

extension KeycloakContracts3.Realms.Organizations.Members.MembershipType.Request.ReplaceBody {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNMANAGED": .unmanaged
            case "MANAGED": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unmanaged: "UNMANAGED"
        case .managed: "MANAGED"
        case .other(let value): value
        }
    }
}
