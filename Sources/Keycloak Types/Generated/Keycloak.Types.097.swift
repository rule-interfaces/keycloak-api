public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UPAttributePermissions: Hashable, Sendable, JSON.Coded {
        public var view: [String]?
        public var edit: [String]?

        public init(view: [String]? = nil, edit: [String]? = nil) {
            self.view = view
            self.edit = edit
        }
    }
}
