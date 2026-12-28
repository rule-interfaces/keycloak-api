import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserFederationProviderRepresentation: Hashable, Sendable, JSON.Coded {
        public var id: String?
        @Named("displayName")
        public var displayName: String?
        @Named("providerName")
        public var providerName: String?
        public var config: [String: String]?
        public var priority: Int32?
        @Named("fullSyncPeriod")
        public var fullSyncPeriod: Int32?
        @Named("changedSyncPeriod")
        public var changedSyncPeriod: Int32?
        @Named("lastSync")
        public var lastSync: Int32?

        public init(
            id: String? = nil,
            displayName: String? = nil,
            providerName: String? = nil,
            config: [String: String]? = nil,
            priority: Int32? = nil,
            fullSyncPeriod: Int32? = nil,
            changedSyncPeriod: Int32? = nil,
            lastSync: Int32? = nil
        ) {
            self.id = id
            self.displayName = displayName
            self.providerName = providerName
            self.config = config
            self.priority = priority
            self.fullSyncPeriod = fullSyncPeriod
            self.changedSyncPeriod = changedSyncPeriod
            self.lastSync = lastSync
        }
    }
}
