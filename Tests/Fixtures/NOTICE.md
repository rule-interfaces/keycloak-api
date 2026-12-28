# Notice

`openapi.json` in this folder is Keycloak's description of its Admin REST API, OpenAPI 3.0.3, 417 operations. It is
`keycloak-api-docs-26.8.4/rest-api/openapi.json` of the release archive
<https://repo1.maven.org/maven2/org/keycloak/keycloak-api-docs-dist/26.8.4/keycloak-api-docs-dist-26.8.4.zip>
(SHA-1 `19a2d4f587c3e83f3e1598a1cbfb3fdd6d352bfa`), then the newest release. It was copied on 28 December 2026 from
Google's mirror of Maven Central, which holds the same archive. It is licensed under the Apache License 2.0, the text
of which is in `LICENSE`, taken unchanged from `LICENSE.txt` of https://github.com/keycloak/keycloak at tag `26.8.4`.
That repository has no `NOTICE` file.

The file was not changed: it is byte-identical to the one in the archive.

The file of the same name in Keycloak's repository holds only a few operations and is not used.

## Corrections

The generator reads the description with the corrections of `profile.json`. Each follows Keycloak's server code at
commit `25276dfef2cd63ca74882346ba44a4d90cf31488` (tag `26.8.4`), in `services/src/main/java/org/keycloak`.

| Correction | Source |
|---|---|
| the client policies and profiles are replaced with a 204 | `services/resources/admin/ClientPoliciesResource.java`, `ClientProfilesResource.java` |
| a scope is created with a 201 that holds it, and replaced and deleted with a 204 | `authorization/admin/ScopeService.java` |
| the rotated client secret is deleted with a 204 | `services/resources/admin/ClientResource.java` |
| a component is created with a 201 and replaced with a 204; a mapper is created with a 201 | `ComponentResource.java`, `IdentityProviderResource.java` |
| an identity provider is deleted with a 204 | `IdentityProviderResource.java` |
| the attributes of a resource are a list of texts for each name | `authorization/admin/ResourceSetService.java` |
| an export of an identity provider and an installation file are whatever their provider writes: bytes | `IdentityProviderResource.java`, `ClientResource.java` |
| the workflows, and those scheduled for a resource, are lists | `workflow/admin/resource/WorkflowsResource.java` |
| the mapper types of an identity provider are JSON | the description's own schema, under `*/*` |
| a client description is sent as the text it is, not as a JSON string | `services/resources/admin/RealmAdminResource.java` |
| a certificate, a key, an identity provider's file and a file of texts are uploaded as a form with the file | `services/util/CertificateInfoHelper.java`, `IdentityProvidersResource.java`, `RealmLocalizationResource.java` |
| a realm, a partial import, a permission and a policy are sent as JSON documents, not as JSON strings | `RealmsAdminResource.java`, `RealmAdminResource.java`, `authorization/admin` |
| passwords, secrets and tokens are hidden when a value is printed | the meaning of each property |

The first five are read from the server's return statements.

## Names

The rest of `profile.json` is no correction: `root` takes `/admin` off every call, and `operations` and `steps` name
calls and the steps of addresses.
