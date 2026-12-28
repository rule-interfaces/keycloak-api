import Coder_Macros
public import JSON
public import JSON_Macros

extension Keycloak {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtocolMapperEvaluationRepresentation: Hashable, Sendable, JSON.Coded {
        @Named("mapperId")
        public var mapperId: String?
        @Named("mapperName")
        public var mapperName: String?
        @Named("containerId")
        public var containerId: String?
        @Named("containerName")
        public var containerName: String?
        @Named("containerType")
        public var containerType: String?
        @Named("protocolMapper")
        public var protocolMapper: String?

        public init(mapperId: String? = nil, mapperName: String? = nil, containerId: String? = nil, containerName: String? = nil, containerType: String? = nil, protocolMapper: String? = nil) {
            self.mapperId = mapperId
            self.mapperName = mapperName
            self.containerId = containerId
            self.containerName = containerName
            self.containerType = containerType
            self.protocolMapper = protocolMapper
        }
    }
}
