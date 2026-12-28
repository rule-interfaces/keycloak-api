import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPConfig: Hashable, Sendable, JSON.Coded {
        public var attributes: [Keycloak.UPAttribute]?
        public var groups: [Keycloak.UPGroup]?
        @Named("unmanagedAttributePolicy")
        public var unmanagedAttributePolicy: Keycloak.UPConfig.UnmanagedAttributePolicy?

        public init(attributes: [Keycloak.UPAttribute]? = nil, groups: [Keycloak.UPGroup]? = nil, unmanagedAttributePolicy: Keycloak.UPConfig.UnmanagedAttributePolicy? = nil) {
            self.attributes = attributes
            self.groups = groups
            self.unmanagedAttributePolicy = unmanagedAttributePolicy
        }
    }
}

extension Keycloak.UPConfig.UnmanagedAttributePolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "ADMIN_VIEW": .adminView
            case "ADMIN_EDIT": .adminEdit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .adminView: "ADMIN_VIEW"
        case .adminEdit: "ADMIN_EDIT"
        case .other(let value): value
        }
    }
}

extension Keycloak.UPConfig {
    public enum UnmanagedAttributePolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case adminView
        case adminEdit
        case other(String)
    }
}
