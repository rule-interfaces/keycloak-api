# keycloak-api

An unofficial interface for the Keycloak API. Not affiliated with or endorsed by Keycloak.

Keycloak's Admin REST API as a Swift interface package, generated from Keycloak's own description.

Class: composition.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €2,000 a year.

## Install

- `.package(url: "https://github.com/rule-interfaces/keycloak-api", branch: "main")`
- `.product(name: "Keycloak", package: "keycloak-api")`
- `.product(name: "Keycloak HTTP Client", package: "keycloak-api")`, which needs `traits: ["HTTPClient"]` on the `.package` line
- `.product(name: "Keycloak Test Support", package: "keycloak-api")`

Module `Async` here has the same name as the one of vapor/core; to use both, write:

`.product(name: "Async", package: "core", moduleAliases: ["Async": "VaporAsync"])`

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `HTTP` here has the same name as the one of Zewo/zewo, and no alias is known to build both into one app.

Module `Path` here has the same name as the one of mxcl/path.swift; to use both, write:

`.product(name: "Path", package: "path.swift", moduleAliases: ["Path": "MXPath"])`

Module `Path` here has the same name as the one of mxcl/swift-sh, and no alias is known to build both into one app.

Module `Storage` here has the same name as the one of supabase/supabase-swift; to use both, write:

`.product(name: "Storage", package: "supabase-swift", moduleAliases: ["Storage": "SupabaseStorage"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Start

`swift run --traits Generator "Keycloak Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.

## Products

- `Keycloak` (library)
- `Keycloak HTTP Client` (library)
- `Keycloak Test Support` (library)

## Traits

- `HTTPClient`
- `Generator`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Operations

### `KeycloakContracts.API.Realms`

- `list(_:)`: `GET /admin/realms`
- `create(_:)`: `POST /admin/realms`
- `get(realm:)`: `GET /admin/realms/{realm}`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}`
- `delete(realm:)`: `DELETE /admin/realms/{realm}`
- `clientDescriptionConverter(realm:_:)`: `POST /admin/realms/{realm}/client-description-converter`
- `logoutAll(realm:)`: `POST /admin/realms/{realm}/logout-all`
- `partialExport(realm:_:)`: `POST /admin/realms/{realm}/partial-export`
- `partialImport(realm:_:)`: `POST /admin/realms/{realm}/partialImport`
- `pushRevocation(realm:)`: `POST /admin/realms/{realm}/push-revocation`
- `testSmtpConnection(realm:_:)`: `POST /admin/realms/{realm}/testSMTPConnection`

### `KeycloakContracts1.Realms.AdminEvents`

- `list(realm:_:)`: `GET /admin/realms/{realm}/admin-events`
- `delete(realm:)`: `DELETE /admin/realms/{realm}/admin-events`

### `KeycloakContracts1.Realms.AttackDetection.BruteForce.Users`

- `delete(realm:)`: `DELETE /admin/realms/{realm}/attack-detection/brute-force/users`
- `get(realm:userId:)`: `GET /admin/realms/{realm}/attack-detection/brute-force/users/{userId}`
- `delete(realm:userId:)`: `DELETE /admin/realms/{realm}/attack-detection/brute-force/users/{userId}`

### `KeycloakContracts1.Realms.Authentication.AuthenticatorProviders`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/authenticator-providers`

### `KeycloakContracts1.Realms.Authentication.ClientAuthenticatorProviders`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/client-authenticator-providers`

### `KeycloakContracts1.Realms.Authentication.Config`

- `create(realm:_:)`: `POST /admin/realms/{realm}/authentication/config`
- `get(realm:id:)`: `GET /admin/realms/{realm}/authentication/config/{id}`
- `replace(realm:id:_:)`: `PUT /admin/realms/{realm}/authentication/config/{id}`
- `delete(realm:id:)`: `DELETE /admin/realms/{realm}/authentication/config/{id}`

### `KeycloakContracts1.Realms.Authentication.ConfigDescription`

- `get(realm:providerId:)`: `GET /admin/realms/{realm}/authentication/config-description/{providerId}`

### `KeycloakContracts1.Realms.Authentication.Executions`

- `create(realm:_:)`: `POST /admin/realms/{realm}/authentication/executions`
- `get(realm:executionId:)`: `GET /admin/realms/{realm}/authentication/executions/{executionId}`
- `delete(realm:executionId:)`: `DELETE /admin/realms/{realm}/authentication/executions/{executionId}`
- `lowerPriority(realm:executionId:)`: `POST /admin/realms/{realm}/authentication/executions/{executionId}/lower-priority`
- `raisePriority(realm:executionId:)`: `POST /admin/realms/{realm}/authentication/executions/{executionId}/raise-priority`

### `KeycloakContracts1.Realms.Authentication.Executions.Config`

- `create(realm:executionId:_:)`: `POST /admin/realms/{realm}/authentication/executions/{executionId}/config`
- `get(realm:executionId:id:)`: `GET /admin/realms/{realm}/authentication/executions/{executionId}/config/{id}`

### `KeycloakContracts1.Realms.Authentication.Flows`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/flows`
- `create(realm:_:)`: `POST /admin/realms/{realm}/authentication/flows`
- `copy(realm:flowAlias:_:)`: `POST /admin/realms/{realm}/authentication/flows/{flowAlias}/copy`
- `get(realm:id:)`: `GET /admin/realms/{realm}/authentication/flows/{id}`
- `replace(realm:id:_:)`: `PUT /admin/realms/{realm}/authentication/flows/{id}`
- `delete(realm:id:)`: `DELETE /admin/realms/{realm}/authentication/flows/{id}`

### `KeycloakContracts1.Realms.Authentication.Flows.Executions`

- `list(realm:flowAlias:)`: `GET /admin/realms/{realm}/authentication/flows/{flowAlias}/executions`
- `replace(realm:flowAlias:_:)`: `PUT /admin/realms/{realm}/authentication/flows/{flowAlias}/executions`

### `KeycloakContracts1.Realms.Authentication.Flows.Executions.Execution`

- `create(realm:flowAlias:_:)`: `POST /admin/realms/{realm}/authentication/flows/{flowAlias}/executions/execution`

### `KeycloakContracts1.Realms.Authentication.Flows.Executions.Flow`

- `create(realm:flowAlias:_:)`: `POST /admin/realms/{realm}/authentication/flows/{flowAlias}/executions/flow`

### `KeycloakContracts1.Realms.Authentication.FormActionProviders`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/form-action-providers`

### `KeycloakContracts1.Realms.Authentication.FormProviders`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/form-providers`

### `KeycloakContracts1.Realms.Authentication.PerClientConfigDescription`

- `get(realm:)`: `GET /admin/realms/{realm}/authentication/per-client-config-description`

### `KeycloakContracts1.Realms.Authentication.RegisterRequiredAction`

- `create(realm:_:)`: `POST /admin/realms/{realm}/authentication/register-required-action`

### `KeycloakContracts1.Realms.Authentication.RequiredActions`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/required-actions`
- `get(realm:alias:)`: `GET /admin/realms/{realm}/authentication/required-actions/{alias}`
- `replace(realm:alias:_:)`: `PUT /admin/realms/{realm}/authentication/required-actions/{alias}`
- `delete(realm:alias:)`: `DELETE /admin/realms/{realm}/authentication/required-actions/{alias}`
- `lowerPriority(realm:alias:)`: `POST /admin/realms/{realm}/authentication/required-actions/{alias}/lower-priority`
- `raisePriority(realm:alias:)`: `POST /admin/realms/{realm}/authentication/required-actions/{alias}/raise-priority`

### `KeycloakContracts1.Realms.Authentication.RequiredActions.Config`

- `get(realm:alias:)`: `GET /admin/realms/{realm}/authentication/required-actions/{alias}/config`
- `replace(realm:alias:_:)`: `PUT /admin/realms/{realm}/authentication/required-actions/{alias}/config`
- `delete(realm:alias:)`: `DELETE /admin/realms/{realm}/authentication/required-actions/{alias}/config`

### `KeycloakContracts1.Realms.Authentication.RequiredActions.ConfigDescription`

- `get(realm:alias:)`: `GET /admin/realms/{realm}/authentication/required-actions/{alias}/config-description`

### `KeycloakContracts1.Realms.Authentication.UnregisteredRequiredActions`

- `list(realm:)`: `GET /admin/realms/{realm}/authentication/unregistered-required-actions`

### `KeycloakContracts1.Realms.ClientPolicies.Policies`

- `get(realm:_:)`: `GET /admin/realms/{realm}/client-policies/policies`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/client-policies/policies`

### `KeycloakContracts1.Realms.ClientPolicies.Profiles`

- `get(realm:_:)`: `GET /admin/realms/{realm}/client-policies/profiles`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/client-policies/profiles`

### `KeycloakContracts1.Realms.ClientRegistrationPolicy.Providers`

- `list(realm:)`: `GET /admin/realms/{realm}/client-registration-policy/providers`

### `KeycloakContracts1.Realms.ClientScopes`

- `list(realm:)`: `GET /admin/realms/{realm}/client-scopes`
- `create(realm:_:)`: `POST /admin/realms/{realm}/client-scopes`
- `get(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}`
- `replace(realm:clientScopeId:_:)`: `PUT /admin/realms/{realm}/client-scopes/{clientScopeId}`
- `delete(realm:clientScopeId:)`: `DELETE /admin/realms/{realm}/client-scopes/{clientScopeId}`

### `KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.AddModels`

- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/add-models`

### `KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.Models`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/models`
- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/models`
- `get(realm:clientScopeId:id:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/models/{id}`
- `replace(realm:clientScopeId:id:_:)`: `PUT /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/models/{id}`
- `delete(realm:clientScopeId:id:)`: `DELETE /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/models/{id}`

### `KeycloakContracts1.Realms.ClientScopes.ProtocolMappers.ProtocolValue`

- ``list(realm:clientScopeId:`protocol`:)``: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/protocol-mappers/protocol/{protocol}`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings`

- `get(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients`

- `list(realm:clientScopeId:client:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/clients/{client}`
- `create(realm:clientScopeId:client:_:)`: `POST /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/clients/{client}`
- `delete(realm:clientScopeId:client:_:)`: `DELETE /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/clients/{client}`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Available`

- `list(realm:clientScopeId:client:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/clients/{client}/available`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Clients.Composite`

- `list(realm:clientScopeId:client:_:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/clients/{client}/composite`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/realm`
- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/realm`
- `delete(realm:clientScopeId:_:)`: `DELETE /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/realm`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Available`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/realm/available`

### `KeycloakContracts1.Realms.ClientScopes.ScopeMappings.Realm.Composite`

- `list(realm:clientScopeId:_:)`: `GET /admin/realms/{realm}/client-scopes/{clientScopeId}/scope-mappings/realm/composite`

### `KeycloakContracts1.Realms.ClientSessionStats`

- `list(realm:)`: `GET /admin/realms/{realm}/client-session-stats`

### `KeycloakContracts1.Realms.ClientTemplates`

- `list(realm:)`: `GET /admin/realms/{realm}/client-templates`
- `create(realm:_:)`: `POST /admin/realms/{realm}/client-templates`
- `get(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}`
- `replace(realm:clientScopeId:_:)`: `PUT /admin/realms/{realm}/client-templates/{clientScopeId}`
- `delete(realm:clientScopeId:)`: `DELETE /admin/realms/{realm}/client-templates/{clientScopeId}`

### `KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.AddModels`

- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/add-models`

### `KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.Models`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/models`
- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/models`
- `get(realm:clientScopeId:id:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/models/{id}`
- `replace(realm:clientScopeId:id:_:)`: `PUT /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/models/{id}`
- `delete(realm:clientScopeId:id:)`: `DELETE /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/models/{id}`

### `KeycloakContracts1.Realms.ClientTemplates.ProtocolMappers.ProtocolValue`

- ``list(realm:clientScopeId:`protocol`:)``: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/protocol-mappers/protocol/{protocol}`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings`

- `get(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients`

- `list(realm:clientScopeId:client:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/clients/{client}`
- `create(realm:clientScopeId:client:_:)`: `POST /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/clients/{client}`
- `delete(realm:clientScopeId:client:_:)`: `DELETE /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/clients/{client}`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Available`

- `list(realm:clientScopeId:client:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/clients/{client}/available`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Clients.Composite`

- `list(realm:clientScopeId:client:_:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/clients/{client}/composite`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/realm`
- `create(realm:clientScopeId:_:)`: `POST /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/realm`
- `delete(realm:clientScopeId:_:)`: `DELETE /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/realm`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Available`

- `list(realm:clientScopeId:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/realm/available`

### `KeycloakContracts1.Realms.ClientTemplates.ScopeMappings.Realm.Composite`

- `list(realm:clientScopeId:_:)`: `GET /admin/realms/{realm}/client-templates/{clientScopeId}/scope-mappings/realm/composite`

### `KeycloakContracts1.Realms.ClientTypes`

- `get(realm:)`: `GET /admin/realms/{realm}/client-types`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/client-types`

### `KeycloakContracts2.Realms.Clients`

- `list(realm:_:)`: `GET /admin/realms/{realm}/clients`
- `create(realm:_:)`: `POST /admin/realms/{realm}/clients`
- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}`
- `replace(realm:clientUuid:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}`
- `delete(realm:clientUuid:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}`
- `pushRevocation(realm:clientUuid:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/push-revocation`
- `registrationAccessToken(realm:clientUuid:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/registration-access-token`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server`
- `replace(realm:clientUuid:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Import`

- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/import`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/permission`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/permission`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Evaluate`

- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/permission/evaluate`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Providers`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/permission/providers`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Permission.Search`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/permission/search`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/policy`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/policy`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Evaluate`

- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/policy/evaluate`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Providers`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/policy/providers`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Policy.Search`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/policy/search`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource`
- `create(realm:clientUuid:_:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource`
- `get(realm:clientUuid:resourceId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}`
- `replace(realm:clientUuid:resourceId:_:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}`
- `delete(realm:clientUuid:resourceId:_:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Attributes`

- `get(realm:clientUuid:resourceId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}/attributes`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Permissions`

- `list(realm:clientUuid:resourceId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}/permissions`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Scopes`

- `list(realm:clientUuid:resourceId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/{resourceId}/scopes`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Resource.Search`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/resource/search`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope`
- `get(realm:clientUuid:scopeId:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/{scopeId}`
- `replace(realm:clientUuid:scopeId:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/{scopeId}`
- `delete(realm:clientUuid:scopeId:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/{scopeId}`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Permissions`

- `list(realm:clientUuid:scopeId:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/{scopeId}/permissions`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Resources`

- `list(realm:clientUuid:scopeId:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/{scopeId}/resources`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Scope.Search`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/scope/search`

### `KeycloakContracts2.Realms.Clients.Authz.ResourceServer.Settings`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/authz/resource-server/settings`

### `KeycloakContracts2.Realms.Clients.AvailableClientScopes`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/available-client-scopes`

### `KeycloakContracts2.Realms.Clients.Certificates`

- `get(realm:clientUuid:attr:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}`
- `download(realm:clientUuid:attr:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}/download`
- `generate(realm:clientUuid:attr:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}/generate`
- `generateAndDownload(realm:clientUuid:attr:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}/generate-and-download`
- `upload(realm:clientUuid:attr:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}/upload`
- `uploadCertificate(realm:clientUuid:attr:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/certificates/{attr}/upload-certificate`

### `KeycloakContracts2.Realms.Clients.ClientSecret`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/client-secret`
- `create(realm:clientUuid:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/client-secret`

### `KeycloakContracts2.Realms.Clients.ClientSecret.Rotated`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/client-secret/rotated`
- `delete(realm:clientUuid:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/client-secret/rotated`

### `KeycloakContracts2.Realms.Clients.DefaultClientScopes`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/default-client-scopes`
- `add(realm:clientUuid:clientScopeId:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/default-client-scopes/{clientScopeId}`
- `delete(realm:clientUuid:clientScopeId:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/default-client-scopes/{clientScopeId}`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleAccessToken`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/generate-example-access-token`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleIdToken`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/generate-example-id-token`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleSamlResponse`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/generate-example-saml-response`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.GenerateExampleUserinfo`

- `get(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/generate-example-userinfo`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.ProtocolMappers`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/protocol-mappers`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.Granted`

- `list(realm:clientUuid:roleContainerId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/scope-mappings/{roleContainerId}/granted`

### `KeycloakContracts2.Realms.Clients.EvaluateScopes.ScopeMappings.NotGranted`

- `list(realm:clientUuid:roleContainerId:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/evaluate-scopes/scope-mappings/{roleContainerId}/not-granted`

### `KeycloakContracts2.Realms.Clients.Installation.Providers`

- `get(realm:clientUuid:providerId:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/installation/providers/{providerId}`

### `KeycloakContracts2.Realms.Clients.Management.Permissions`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/management/permissions`
- `replace(realm:clientUuid:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/management/permissions`

### `KeycloakContracts2.Realms.Clients.Nodes`

- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/nodes`
- `delete(realm:clientUuid:node:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/nodes/{node}`

### `KeycloakContracts2.Realms.Clients.OfflineSessionCount`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/offline-session-count`

### `KeycloakContracts2.Realms.Clients.OfflineSessions`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/offline-sessions`

### `KeycloakContracts2.Realms.Clients.OptionalClientScopes`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/optional-client-scopes`
- `add(realm:clientUuid:clientScopeId:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/optional-client-scopes/{clientScopeId}`
- `delete(realm:clientUuid:clientScopeId:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/optional-client-scopes/{clientScopeId}`

### `KeycloakContracts2.Realms.Clients.ProtocolMappers.AddModels`

- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/add-models`

### `KeycloakContracts2.Realms.Clients.ProtocolMappers.Models`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/models`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/models`
- `get(realm:clientUuid:id:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/models/{id}`
- `replace(realm:clientUuid:id:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/models/{id}`
- `delete(realm:clientUuid:id:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/models/{id}`

### `KeycloakContracts2.Realms.Clients.ProtocolMappers.ProtocolValue`

- ``list(realm:clientUuid:`protocol`:)``: `GET /admin/realms/{realm}/clients/{clientUuid}/protocol-mappers/protocol/{protocol}`

### `KeycloakContracts2.Realms.Clients.Roles`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/roles`
- `get(realm:clientUuid:roleName:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}`
- `replace(realm:clientUuid:roleName:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}`
- `delete(realm:clientUuid:roleName:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}`

### `KeycloakContracts2.Realms.Clients.Roles.Composites`

- `list(realm:clientUuid:roleName:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/composites`
- `create(realm:clientUuid:roleName:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/composites`
- `delete(realm:clientUuid:roleName:_:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/composites`

### `KeycloakContracts2.Realms.Clients.Roles.Composites.Clients`

- `list(realm:clientUuid:roleName:targetClientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/composites/clients/{targetClientUuid}`

### `KeycloakContracts2.Realms.Clients.Roles.Composites.Realm`

- `list(realm:clientUuid:roleName:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/composites/realm`

### `KeycloakContracts2.Realms.Clients.Roles.Groups`

- `list(realm:clientUuid:roleName:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/groups`

### `KeycloakContracts2.Realms.Clients.Roles.Management.Permissions`

- `get(realm:clientUuid:roleName:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/management/permissions`
- `replace(realm:clientUuid:roleName:_:)`: `PUT /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/management/permissions`

### `KeycloakContracts2.Realms.Clients.Roles.Users`

- `list(realm:clientUuid:roleName:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/roles/{roleName}/users`

### `KeycloakContracts2.Realms.Clients.ScopeMappings`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Clients`

- `list(realm:clientUuid:client:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/clients/{client}`
- `create(realm:clientUuid:client:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/clients/{client}`
- `delete(realm:clientUuid:client:_:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/clients/{client}`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Available`

- `list(realm:clientUuid:client:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/clients/{client}/available`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Clients.Composite`

- `list(realm:clientUuid:client:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/clients/{client}/composite`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Realm`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/realm`
- `create(realm:clientUuid:_:)`: `POST /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/realm`
- `delete(realm:clientUuid:_:)`: `DELETE /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/realm`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Available`

- `list(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/realm/available`

### `KeycloakContracts2.Realms.Clients.ScopeMappings.Realm.Composite`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/scope-mappings/realm/composite`

### `KeycloakContracts2.Realms.Clients.ServiceAccountUser`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/service-account-user`

### `KeycloakContracts2.Realms.Clients.SessionCount`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/session-count`

### `KeycloakContracts2.Realms.Clients.TestNodesAvailable`

- `get(realm:clientUuid:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/test-nodes-available`

### `KeycloakContracts2.Realms.Clients.UserSessions`

- `list(realm:clientUuid:_:)`: `GET /admin/realms/{realm}/clients/{clientUuid}/user-sessions`

### `KeycloakContracts2.Realms.ClientsInitialAccess`

- `list(realm:)`: `GET /admin/realms/{realm}/clients-initial-access`
- `create(realm:_:)`: `POST /admin/realms/{realm}/clients-initial-access`
- `delete(realm:id:)`: `DELETE /admin/realms/{realm}/clients-initial-access/{id}`

### `KeycloakContracts2.Realms.Components`

- `list(realm:_:)`: `GET /admin/realms/{realm}/components`
- `create(realm:_:)`: `POST /admin/realms/{realm}/components`
- `get(realm:id:)`: `GET /admin/realms/{realm}/components/{id}`
- `replace(realm:id:_:)`: `PUT /admin/realms/{realm}/components/{id}`
- `delete(realm:id:)`: `DELETE /admin/realms/{realm}/components/{id}`

### `KeycloakContracts2.Realms.Components.SubComponentTypes`

- `list(realm:id:_:)`: `GET /admin/realms/{realm}/components/{id}/sub-component-types`

### `KeycloakContracts2.Realms.CredentialRegistrators`

- `list(realm:)`: `GET /admin/realms/{realm}/credential-registrators`

### `KeycloakContracts2.Realms.DefaultDefaultClientScopes`

- `list(realm:)`: `GET /admin/realms/{realm}/default-default-client-scopes`
- `add(realm:clientScopeId:)`: `PUT /admin/realms/{realm}/default-default-client-scopes/{clientScopeId}`
- `delete(realm:clientScopeId:)`: `DELETE /admin/realms/{realm}/default-default-client-scopes/{clientScopeId}`

### `KeycloakContracts2.Realms.DefaultGroups`

- `list(realm:)`: `GET /admin/realms/{realm}/default-groups`
- `add(realm:groupId:)`: `PUT /admin/realms/{realm}/default-groups/{groupId}`
- `delete(realm:groupId:)`: `DELETE /admin/realms/{realm}/default-groups/{groupId}`

### `KeycloakContracts2.Realms.DefaultOptionalClientScopes`

- `list(realm:)`: `GET /admin/realms/{realm}/default-optional-client-scopes`
- `add(realm:clientScopeId:)`: `PUT /admin/realms/{realm}/default-optional-client-scopes/{clientScopeId}`
- `delete(realm:clientScopeId:)`: `DELETE /admin/realms/{realm}/default-optional-client-scopes/{clientScopeId}`

### `KeycloakContracts2.Realms.Events`

- `list(realm:_:)`: `GET /admin/realms/{realm}/events`
- `delete(realm:)`: `DELETE /admin/realms/{realm}/events`

### `KeycloakContracts2.Realms.Events.Config`

- `get(realm:)`: `GET /admin/realms/{realm}/events/config`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/events/config`

### `KeycloakContracts2.Realms.GroupByPath`

- `get(realm:path:)`: `GET /admin/realms/{realm}/group-by-path/{path}`

### `KeycloakContracts3.Realms.Groups`

- `list(realm:_:)`: `GET /admin/realms/{realm}/groups`
- `create(realm:_:)`: `POST /admin/realms/{realm}/groups`
- `get(realm:groupId:)`: `GET /admin/realms/{realm}/groups/{groupId}`
- `replace(realm:groupId:_:)`: `PUT /admin/realms/{realm}/groups/{groupId}`
- `delete(realm:groupId:)`: `DELETE /admin/realms/{realm}/groups/{groupId}`

### `KeycloakContracts3.Realms.Groups.Children`

- `list(realm:groupId:_:)`: `GET /admin/realms/{realm}/groups/{groupId}/children`
- `create(realm:groupId:_:)`: `POST /admin/realms/{realm}/groups/{groupId}/children`

### `KeycloakContracts3.Realms.Groups.Count`

- `get(realm:_:)`: `GET /admin/realms/{realm}/groups/count`

### `KeycloakContracts3.Realms.Groups.Management.Permissions`

- `get(realm:groupId:)`: `GET /admin/realms/{realm}/groups/{groupId}/management/permissions`
- `replace(realm:groupId:_:)`: `PUT /admin/realms/{realm}/groups/{groupId}/management/permissions`

### `KeycloakContracts3.Realms.Groups.Members`

- `list(realm:groupId:_:)`: `GET /admin/realms/{realm}/groups/{groupId}/members`

### `KeycloakContracts3.Realms.Groups.RoleMappings`

- `get(realm:groupId:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Clients`

- `list(realm:groupId:clientId:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/clients/{clientId}`
- `create(realm:groupId:clientId:_:)`: `POST /admin/realms/{realm}/groups/{groupId}/role-mappings/clients/{clientId}`
- `delete(realm:groupId:clientId:_:)`: `DELETE /admin/realms/{realm}/groups/{groupId}/role-mappings/clients/{clientId}`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Available`

- `list(realm:groupId:clientId:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/clients/{clientId}/available`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Clients.Composite`

- `list(realm:groupId:clientId:_:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/clients/{clientId}/composite`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Realm`

- `list(realm:groupId:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/realm`
- `create(realm:groupId:_:)`: `POST /admin/realms/{realm}/groups/{groupId}/role-mappings/realm`
- `delete(realm:groupId:_:)`: `DELETE /admin/realms/{realm}/groups/{groupId}/role-mappings/realm`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Available`

- `list(realm:groupId:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/realm/available`

### `KeycloakContracts3.Realms.Groups.RoleMappings.Realm.Composite`

- `list(realm:groupId:_:)`: `GET /admin/realms/{realm}/groups/{groupId}/role-mappings/realm/composite`

### `KeycloakContracts3.Realms.IdentityProvider.ImportConfig`

- `create(realm:_:)`: `POST /admin/realms/{realm}/identity-provider/import-config`
- `createMultipart(realm:_:)`: `POST /admin/realms/{realm}/identity-provider/import-config`

### `KeycloakContracts3.Realms.IdentityProvider.Instances`

- `list(realm:_:)`: `GET /admin/realms/{realm}/identity-provider/instances`
- `create(realm:_:)`: `POST /admin/realms/{realm}/identity-provider/instances`
- `get(realm:alias:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}`
- `replace(realm:alias:_:)`: `PUT /admin/realms/{realm}/identity-provider/instances/{alias}`
- `delete(realm:alias:)`: `DELETE /admin/realms/{realm}/identity-provider/instances/{alias}`

### `KeycloakContracts3.Realms.IdentityProvider.Instances.Export`

- `get(realm:alias:_:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/export`

### `KeycloakContracts3.Realms.IdentityProvider.Instances.Management.Permissions`

- `get(realm:alias:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/management/permissions`
- `replace(realm:alias:_:)`: `PUT /admin/realms/{realm}/identity-provider/instances/{alias}/management/permissions`

### `KeycloakContracts3.Realms.IdentityProvider.Instances.MapperTypes`

- `get(realm:alias:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/mapper-types`

### `KeycloakContracts3.Realms.IdentityProvider.Instances.Mappers`

- `list(realm:alias:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/mappers`
- `create(realm:alias:_:)`: `POST /admin/realms/{realm}/identity-provider/instances/{alias}/mappers`
- `get(realm:alias:id:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/mappers/{id}`
- `replace(realm:alias:id:_:)`: `PUT /admin/realms/{realm}/identity-provider/instances/{alias}/mappers/{id}`
- `delete(realm:alias:id:)`: `DELETE /admin/realms/{realm}/identity-provider/instances/{alias}/mappers/{id}`

### `KeycloakContracts3.Realms.IdentityProvider.Instances.ReloadKeys`

- `get(realm:alias:)`: `GET /admin/realms/{realm}/identity-provider/instances/{alias}/reload-keys`

### `KeycloakContracts3.Realms.IdentityProvider.Providers`

- `get(realm:providerId:)`: `GET /admin/realms/{realm}/identity-provider/providers/{providerId}`

### `KeycloakContracts3.Realms.IdentityProvider.UploadCertificate`

- `create(realm:_:)`: `POST /admin/realms/{realm}/identity-provider/upload-certificate`

### `KeycloakContracts3.Realms.Keys`

- `get(realm:)`: `GET /admin/realms/{realm}/keys`

### `KeycloakContracts3.Realms.Localization`

- `list(realm:)`: `GET /admin/realms/{realm}/localization`
- `get(realm:locale:_:)`: `GET /admin/realms/{realm}/localization/{locale}`
- `update(realm:locale:_:)`: `POST /admin/realms/{realm}/localization/{locale}`
- `delete(realm:locale:)`: `DELETE /admin/realms/{realm}/localization/{locale}`
- `get(realm:locale:key:)`: `GET /admin/realms/{realm}/localization/{locale}/{key}`
- `replace(realm:locale:key:_:)`: `PUT /admin/realms/{realm}/localization/{locale}/{key}`
- `delete(realm:locale:key:)`: `DELETE /admin/realms/{realm}/localization/{locale}/{key}`
- `updateMultipart(realm:locale:_:)`: `POST /admin/realms/{realm}/localization/{locale}`

### `KeycloakContracts3.Realms.Organizations`

- `list(realm:_:)`: `GET /admin/realms/{realm}/organizations`
- `create(realm:_:)`: `POST /admin/realms/{realm}/organizations`
- `get(realm:orgId:)`: `GET /admin/realms/{realm}/organizations/{orgId}`
- `replace(realm:orgId:_:)`: `PUT /admin/realms/{realm}/organizations/{orgId}`
- `delete(realm:orgId:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}`

### `KeycloakContracts3.Realms.Organizations.Count`

- `get(realm:_:)`: `GET /admin/realms/{realm}/organizations/count`

### `KeycloakContracts3.Realms.Organizations.Groups`

- `list(realm:orgId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups`
- `create(realm:orgId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/groups`
- `get(realm:orgId:groupId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}`
- `replace(realm:orgId:groupId:_:)`: `PUT /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}`
- `delete(realm:orgId:groupId:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}`

### `KeycloakContracts3.Realms.Organizations.Groups.Children`

- `list(realm:orgId:groupId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/children`
- `create(realm:orgId:groupId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/children`

### `KeycloakContracts3.Realms.Organizations.Groups.GroupByPath`

- `get(realm:orgId:path:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/group-by-path/{path}`

### `KeycloakContracts3.Realms.Organizations.Groups.Members`

- `list(realm:orgId:groupId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/members`
- `add(realm:orgId:groupId:userId:)`: `PUT /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/members/{userId}`
- `delete(realm:orgId:groupId:userId:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/members/{userId}`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings`

- `get(realm:orgId:groupId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients`

- `list(realm:orgId:groupId:clientId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/clients/{clientId}`
- `create(realm:orgId:groupId:clientId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/clients/{clientId}`
- `delete(realm:orgId:groupId:clientId:_:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/clients/{clientId}`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Available`

- `list(realm:orgId:groupId:clientId:)`: `GET /admin/realms/{realm}/{orgId}/{groupId}/role-mappings/clients/{clientId}/available`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Clients.Composite`

- `list(realm:orgId:groupId:clientId:_:)`: `GET /admin/realms/{realm}/{orgId}/{groupId}/role-mappings/clients/{clientId}/composite`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm`

- `list(realm:orgId:groupId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/realm`
- `create(realm:orgId:groupId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/realm`
- `delete(realm:orgId:groupId:_:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/realm`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Available`

- `list(realm:orgId:groupId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/realm/available`

### `KeycloakContracts3.Realms.Organizations.Groups.RoleMappings.Realm.Composite`

- `list(realm:orgId:groupId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/groups/{groupId}/role-mappings/realm/composite`

### `KeycloakContracts3.Realms.Organizations.IdentityProviders`

- `list(realm:orgId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/identity-providers`
- `create(realm:orgId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/identity-providers`
- `get(realm:orgId:alias:)`: `GET /admin/realms/{realm}/organizations/{orgId}/identity-providers/{alias}`
- `replace(realm:orgId:alias:_:)`: `PUT /admin/realms/{realm}/organizations/{orgId}/identity-providers/{alias}`
- `delete(realm:orgId:alias:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/identity-providers/{alias}`

### `KeycloakContracts3.Realms.Organizations.IdentityProviders.Groups`

- `list(realm:orgId:alias:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/identity-providers/{alias}/groups`

### `KeycloakContracts3.Realms.Organizations.Invitations`

- `list(realm:orgId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/invitations`
- `get(realm:orgId:id:)`: `GET /admin/realms/{realm}/organizations/{orgId}/invitations/{id}`
- `delete(realm:orgId:id:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/invitations/{id}`
- `resend(realm:orgId:id:)`: `POST /admin/realms/{realm}/organizations/{orgId}/invitations/{id}/resend`

### `KeycloakContracts3.Realms.Organizations.Members`

- `list(realm:orgId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/members`
- `create(realm:orgId:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/members`
- `get(realm:orgId:memberId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/members/{memberId}`
- `delete(realm:orgId:memberId:)`: `DELETE /admin/realms/{realm}/organizations/{orgId}/members/{memberId}`

### `KeycloakContracts3.Realms.Organizations.Members.Count`

- `get(realm:orgId:)`: `GET /admin/realms/{realm}/organizations/{orgId}/members/count`

### `KeycloakContracts3.Realms.Organizations.Members.Groups`

- `list(realm:orgId:memberId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/members/{memberId}/groups`

### `KeycloakContracts3.Realms.Organizations.Members.InviteExistingUser`

- `create(realm:orgId:_:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/members/invite-existing-user`

### `KeycloakContracts3.Realms.Organizations.Members.InviteUser`

- `create(realm:orgId:_:_:)`: `POST /admin/realms/{realm}/organizations/{orgId}/members/invite-user`

### `KeycloakContracts3.Realms.Organizations.Members.MembershipType`

- `replace(realm:orgId:memberId:_:)`: `PUT /admin/realms/{realm}/organizations/{orgId}/members/{memberId}/membership-type`

### `KeycloakContracts3.Realms.Organizations.Members.Organizations`

- `list(realm:memberId:_:)`: `GET /admin/realms/{realm}/organizations/members/{memberId}/organizations`
- `list(realm:orgId:memberId:_:)`: `GET /admin/realms/{realm}/organizations/{orgId}/members/{memberId}/organizations`

### `KeycloakContracts3.Realms.Roles`

- `list(realm:_:)`: `GET /admin/realms/{realm}/roles`
- `create(realm:_:)`: `POST /admin/realms/{realm}/roles`
- `get(realm:roleName:)`: `GET /admin/realms/{realm}/roles/{roleName}`
- `replace(realm:roleName:_:)`: `PUT /admin/realms/{realm}/roles/{roleName}`
- `delete(realm:roleName:)`: `DELETE /admin/realms/{realm}/roles/{roleName}`

### `KeycloakContracts3.Realms.Roles.Composites`

- `list(realm:roleName:)`: `GET /admin/realms/{realm}/roles/{roleName}/composites`
- `create(realm:roleName:_:)`: `POST /admin/realms/{realm}/roles/{roleName}/composites`
- `delete(realm:roleName:_:)`: `DELETE /admin/realms/{realm}/roles/{roleName}/composites`

### `KeycloakContracts3.Realms.Roles.Composites.Clients`

- `list(realm:roleName:targetClientUuid:)`: `GET /admin/realms/{realm}/roles/{roleName}/composites/clients/{targetClientUuid}`

### `KeycloakContracts3.Realms.Roles.Composites.Realm`

- `list(realm:roleName:)`: `GET /admin/realms/{realm}/roles/{roleName}/composites/realm`

### `KeycloakContracts3.Realms.Roles.Groups`

- `list(realm:roleName:_:)`: `GET /admin/realms/{realm}/roles/{roleName}/groups`

### `KeycloakContracts3.Realms.Roles.Management.Permissions`

- `get(realm:roleName:)`: `GET /admin/realms/{realm}/roles/{roleName}/management/permissions`
- `replace(realm:roleName:_:)`: `PUT /admin/realms/{realm}/roles/{roleName}/management/permissions`

### `KeycloakContracts3.Realms.Roles.Users`

- `list(realm:roleName:_:)`: `GET /admin/realms/{realm}/roles/{roleName}/users`

### `KeycloakContracts3.Realms.RolesById`

- `get(realm:roleId:)`: `GET /admin/realms/{realm}/roles-by-id/{roleId}`
- `replace(realm:roleId:_:)`: `PUT /admin/realms/{realm}/roles-by-id/{roleId}`
- `delete(realm:roleId:)`: `DELETE /admin/realms/{realm}/roles-by-id/{roleId}`

### `KeycloakContracts3.Realms.RolesById.Composites`

- `list(realm:roleId:_:)`: `GET /admin/realms/{realm}/roles-by-id/{roleId}/composites`
- `create(realm:roleId:_:)`: `POST /admin/realms/{realm}/roles-by-id/{roleId}/composites`
- `delete(realm:roleId:_:)`: `DELETE /admin/realms/{realm}/roles-by-id/{roleId}/composites`

### `KeycloakContracts3.Realms.RolesById.Composites.Clients`

- `list(realm:roleId:clientUuid:)`: `GET /admin/realms/{realm}/roles-by-id/{roleId}/composites/clients/{clientUuid}`

### `KeycloakContracts3.Realms.RolesById.Composites.Realm`

- `list(realm:roleId:)`: `GET /admin/realms/{realm}/roles-by-id/{roleId}/composites/realm`

### `KeycloakContracts3.Realms.RolesById.Management.Permissions`

- `get(realm:roleId:)`: `GET /admin/realms/{realm}/roles-by-id/{roleId}/management/permissions`
- `replace(realm:roleId:_:)`: `PUT /admin/realms/{realm}/roles-by-id/{roleId}/management/permissions`

### `KeycloakContracts3.Realms.Sessions`

- `delete(realm:session:_:)`: `DELETE /admin/realms/{realm}/sessions/{session}`

### `KeycloakContracts4.Realms.Users`

- `list(realm:_:)`: `GET /admin/realms/{realm}/users`
- `create(realm:_:)`: `POST /admin/realms/{realm}/users`
- `get(realm:userId:_:)`: `GET /admin/realms/{realm}/users/{userId}`
- `replace(realm:userId:_:)`: `PUT /admin/realms/{realm}/users/{userId}`
- `delete(realm:userId:)`: `DELETE /admin/realms/{realm}/users/{userId}`
- `impersonation(realm:userId:)`: `POST /admin/realms/{realm}/users/{userId}/impersonation`
- `logout(realm:userId:)`: `POST /admin/realms/{realm}/users/{userId}/logout`

### `KeycloakContracts4.Realms.Users.ConfiguredUserStorageCredentialTypes`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/configured-user-storage-credential-types`

### `KeycloakContracts4.Realms.Users.Consents`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/consents`
- `delete(realm:userId:client:)`: `DELETE /admin/realms/{realm}/users/{userId}/consents/{client}`

### `KeycloakContracts4.Realms.Users.Count`

- `get(realm:_:)`: `GET /admin/realms/{realm}/users/count`

### `KeycloakContracts4.Realms.Users.Credentials`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/credentials`
- `delete(realm:userId:credentialId:)`: `DELETE /admin/realms/{realm}/users/{userId}/credentials/{credentialId}`
- `moveToFirst(realm:userId:credentialId:)`: `POST /admin/realms/{realm}/users/{userId}/credentials/{credentialId}/moveToFirst`

### `KeycloakContracts4.Realms.Users.Credentials.MoveAfter`

- `move(realm:userId:credentialId:newPreviousCredentialId:)`: `POST /admin/realms/{realm}/users/{userId}/credentials/{credentialId}/moveAfter/{newPreviousCredentialId}`

### `KeycloakContracts4.Realms.Users.Credentials.UserLabel`

- `replace(realm:userId:credentialId:_:)`: `PUT /admin/realms/{realm}/users/{userId}/credentials/{credentialId}/userLabel`

### `KeycloakContracts4.Realms.Users.DisableCredentialTypes`

- `disable(realm:userId:_:)`: `PUT /admin/realms/{realm}/users/{userId}/disable-credential-types`

### `KeycloakContracts4.Realms.Users.ExecuteActionsEmail`

- `send(realm:userId:_:_:)`: `PUT /admin/realms/{realm}/users/{userId}/execute-actions-email`

### `KeycloakContracts4.Realms.Users.FederatedIdentity`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/federated-identity`
- `create(realm:userId:provider:_:)`: `POST /admin/realms/{realm}/users/{userId}/federated-identity/{provider}`
- `delete(realm:userId:provider:)`: `DELETE /admin/realms/{realm}/users/{userId}/federated-identity/{provider}`

### `KeycloakContracts4.Realms.Users.FederatedIdentityLinks`

- `list(realm:userId:_:)`: `GET /admin/realms/{realm}/users/{userId}/federated-identity-links`

### `KeycloakContracts4.Realms.Users.Groups`

- `list(realm:userId:_:)`: `GET /admin/realms/{realm}/users/{userId}/groups`
- `add(realm:userId:groupId:)`: `PUT /admin/realms/{realm}/users/{userId}/groups/{groupId}`
- `delete(realm:userId:groupId:)`: `DELETE /admin/realms/{realm}/users/{userId}/groups/{groupId}`

### `KeycloakContracts4.Realms.Users.Groups.Count`

- `get(realm:userId:_:)`: `GET /admin/realms/{realm}/users/{userId}/groups/count`

### `KeycloakContracts4.Realms.Users.OfflineSessions`

- `list(realm:userId:clientUuid:)`: `GET /admin/realms/{realm}/users/{userId}/offline-sessions/{clientUuid}`

### `KeycloakContracts4.Realms.Users.Profile`

- `get(realm:)`: `GET /admin/realms/{realm}/users/profile`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/users/profile`

### `KeycloakContracts4.Realms.Users.Profile.Metadata`

- `get(realm:)`: `GET /admin/realms/{realm}/users/profile/metadata`

### `KeycloakContracts4.Realms.Users.ResetPassword`

- `replace(realm:userId:_:)`: `PUT /admin/realms/{realm}/users/{userId}/reset-password`

### `KeycloakContracts4.Realms.Users.ResetPasswordEmail`

- `send(realm:userId:_:)`: `PUT /admin/realms/{realm}/users/{userId}/reset-password-email`

### `KeycloakContracts4.Realms.Users.RoleMappings`

- `get(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings`

### `KeycloakContracts4.Realms.Users.RoleMappings.Clients`

- `list(realm:userId:clientId:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/clients/{clientId}`
- `create(realm:userId:clientId:_:)`: `POST /admin/realms/{realm}/users/{userId}/role-mappings/clients/{clientId}`
- `delete(realm:userId:clientId:_:)`: `DELETE /admin/realms/{realm}/users/{userId}/role-mappings/clients/{clientId}`

### `KeycloakContracts4.Realms.Users.RoleMappings.Clients.Available`

- `list(realm:userId:clientId:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/clients/{clientId}/available`

### `KeycloakContracts4.Realms.Users.RoleMappings.Clients.Composite`

- `list(realm:userId:clientId:_:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/clients/{clientId}/composite`

### `KeycloakContracts4.Realms.Users.RoleMappings.Realm`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/realm`
- `create(realm:userId:_:)`: `POST /admin/realms/{realm}/users/{userId}/role-mappings/realm`
- `delete(realm:userId:_:)`: `DELETE /admin/realms/{realm}/users/{userId}/role-mappings/realm`

### `KeycloakContracts4.Realms.Users.RoleMappings.Realm.Available`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/realm/available`

### `KeycloakContracts4.Realms.Users.RoleMappings.Realm.Composite`

- `list(realm:userId:_:)`: `GET /admin/realms/{realm}/users/{userId}/role-mappings/realm/composite`

### `KeycloakContracts4.Realms.Users.SendVerifyEmail`

- `send(realm:userId:_:)`: `PUT /admin/realms/{realm}/users/{userId}/send-verify-email`

### `KeycloakContracts4.Realms.Users.Sessions`

- `list(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/sessions`

### `KeycloakContracts4.Realms.Users.UnmanagedAttributes`

- `get(realm:userId:)`: `GET /admin/realms/{realm}/users/{userId}/unmanagedAttributes`

### `KeycloakContracts4.Realms.UsersManagementPermissions`

- `get(realm:)`: `GET /admin/realms/{realm}/users-management-permissions`
- `replace(realm:_:)`: `PUT /admin/realms/{realm}/users-management-permissions`

### `KeycloakContracts4.Realms.Workflows`

- `list(realm:_:)`: `GET /admin/realms/{realm}/workflows`
- `create(realm:_:)`: `POST /admin/realms/{realm}/workflows`
- `get(realm:id:_:)`: `GET /admin/realms/{realm}/workflows/{id}`
- `replace(realm:id:_:)`: `PUT /admin/realms/{realm}/workflows/{id}`
- `delete(realm:id:)`: `DELETE /admin/realms/{realm}/workflows/{id}`

### `KeycloakContracts4.Realms.Workflows.Activate`

- `run(realm:id:type:resourceId:_:)`: `POST /admin/realms/{realm}/workflows/{id}/activate/{type}/{resourceId}`

### `KeycloakContracts4.Realms.Workflows.Deactivate`

- `run(realm:id:type:resourceId:)`: `POST /admin/realms/{realm}/workflows/{id}/deactivate/{type}/{resourceId}`

### `KeycloakContracts4.Realms.Workflows.Migrate`

- `create(realm:_:)`: `POST /admin/realms/{realm}/workflows/migrate`

### `KeycloakContracts4.Realms.Workflows.Scheduled`

- `list(realm:resourceId:)`: `GET /admin/realms/{realm}/workflows/scheduled/{resourceId}`

## Laws

- `Keycloak.API.Laws.reads(_:)`

## Left out

- Getting and renewing an access token: it is Keycloak's OpenID Connect token endpoint, not part of the Admin REST API. `Keycloak.client(at:token:over:)` sends the token it is given.
- Keycloak's other APIs: the endpoints of a realm that applications and users call, the account API, client registration and the protection API.
- What the server answers and Keycloak's description does not state.
- Workflows as YAML: they are sent and read as JSON.

## Notice

`Tests/Fixtures/openapi.json` is Keycloak's own description of its Admin REST API, 417 operations, copied unchanged from [the newest release's documentation](https://www.keycloak.org/docs-api/latest/rest-api/openapi.json) by the [weekly update](.github/workflows/update.yml). It keeps its own licence, the Apache License 2.0 in `Tests/Fixtures/LICENSE`; the licences of this package cover only what we add. This package is independent of Keycloak, whose project neither makes nor endorses it.

The generated code follows Keycloak's server where the description differs from it; `Tests/Fixtures/NOTICE.md` lists each correction. `swift run --traits Generator "Keycloak Generator" generate` writes the code again, and `coverage` in the place of `generate` lists what is missing.
