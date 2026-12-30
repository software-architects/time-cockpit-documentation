---
title: Web API Authentication - PAT, Token & Basic
description: Learn how to authenticate with time cockpit's Web API using PAT (Personal Access Tokens), token authentication, or basic authentication. Includes code examples.
---
# Authentication

Authenticate with a personal access token (PAT). [PAT authentication](https://en.wikipedia.org/wiki/Personal_access_token) is the recommended form of authentication and the one to use for every new integration.

Two older forms of authentication are deprecated. They still work, but will be disabled:

- [Basic authentication](http://en.wikipedia.org/wiki/Basic_access_authentication) with username and password sends both with every request.
- [Token authentication](http://en.wikipedia.org/wiki/Access_token) uses a token that is acquired from the `/token` endpoint with username and password.

> [!WARNING]
> Do not use basic authentication with username and password or the `/token` endpoint any more. Do not build new integrations on them, and move existing integrations, scripts and tools that still send username and password to a PAT.

To move an existing integration, create a PAT as described below and send it in the `Authorization: Bearer` header instead of username and password or the token from `/token`.

### Acquire PAT

To acquire a PAT follow these steps:

1. Navigate to https://auth.timecockpit.com/pat
2. Sign in with your time cockpit username and password
3. Click **Create New PAT** to create a new PAT for your user
4. Enter a description, choose the validity in days (**Validity Days**) and select the scopes (**Scopes**) of the PAT. There are two scopes:
   1. **Account Management**: Allows you to programmatically create and disable users via the Web API
   2. **Data API**: Allows you to manage all data in your account. If you have permissions in your tenant, you get the same permissions with the PAT as your user already has.
![The page Create New PAT with description, validity days and the scope Data API selected](images/create-pat.png "Create PAT")
5. Click **Create** and you are presented with the generated PAT. Copy the PAT to a safe location, e.g. a password safe.

### Authenticate using a PAT

The following snippet shows how to set up a time cockpit Http client in an Azure Function

```cs
[assembly: FunctionsStartup(typeof(Startup))]

namespace ImportExportFunctionApp;

public class Startup : FunctionsStartup
{
	public override void Configure(IFunctionsHostBuilder builder)
	{
		builder.Services.AddLogging();
		ConfigureCommonServices(builder);
	}

	#region Helpers

	public virtual void ConfigureCommonServices(IFunctionsHostBuilder builder)
	{
		var context = builder.GetContext();
		var config = context.Configuration;

		builder.Services.AddLogging();

		ConfigureTimeCockpitHttpClient(builder.Services, config);
	}

	public virtual void ConfigureTimeCockpitHttpClient(IServiceCollection services, IConfiguration config)
	{
		services.AddHttpClient("TimeCockpit", httpClient =>
		{
			httpClient.BaseAddress = new Uri(config["TimeCockpitBaseUri"]);
			httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue($"Bearer", $"{config["TimeCockpitDataApiPAT"]}");
		});
	}

	#endregion
}
```

> [!NOTE]
> We strongly discourage to store the PAT in source code, but to persist sensitive information in e.g. Microsoft Key Vault

### Authenticate with a PAT in tools that only offer basic authentication

<!-- since: 2027.01 -->
<div class="tc-stage-line">
<span class="tc-stage" data-stage="rc">RC</span>

**Not in Prod yet.** What is described here comes with version [January 2027](~/doc/release-notes/2027-01.md), which is the release candidate (RC) for now. It goes to Prod next, on the second Monday of the month. [Which environment do I have?](~/doc/release-notes/overview.md#environments)

</div>
<!-- /since -->

Some tools cannot send a bearer header and only ask for a username and a password, for example the OData feed in Excel or Power BI. In these tools, enter `pat` as username and the PAT as password. Your time cockpit username and password are not needed. This needs time cockpit 2027.01 or later.

The Web API treats such a request like a request with `Authorization: Bearer YOUR_PAT`: the scope and the validity of the PAT apply. From time cockpit 2027.01, the `/token` endpoint does not accept a PAT.

```
GET https://api.timecockpit.com/odata/$metadata HTTP/1.1
Authorization: Basic cGF0OllPVVJfUEFU
Host: api.timecockpit.com
```

The value after `Basic` is the Base64 encoding of `pat:YOUR_PAT`.

### Query Metadata

The following sample shows how to query time cockpit metadata using a PAT:

```cs
var metadataUri = "https://api.timecockpit.com/odata/$metadata";

using (var httpClient = new HttpClient())
{
	httpClient.BaseAddress = new Uri(timeCockpitBaseUri);
	httpClient.DefaultRequestHeaders.Authorization = new AuthenticationHeaderValue($"Bearer", timeCockpitDataApiPAT);

	var response = await httpClient.GetAsync(metadataUri);
	response.EnsureSuccessStatusCode();

	var metadata = await response.Content.ReadAsStringAsync();
}
```

### Metadata Request

```
GET https://api.timecockpit.com/odata/$metadata HTTP/1.1
Authorization: Bearer YOUR_PAT
Host: api.timecockpit.com
```

### Metadata Response

```

HTTP/1.1 200 OK
Content-Length: 2403124
Content-Type: application/xml; charset=utf-8
Server: Microsoft-IIS/10.0
DataServiceVersion: 3.0
X-Powered-By: ASP.NET
Date: Tue, 04 Apr 2023 15:34:22 GMT
Access-Control-Expose-Headers: Request-Context
Request-Context: appId=cid-v1:84a13eca-1545-488e-8dd4-a46a0272dff1

<?xml version="1.0" encoding="utf-8"?>
<edmx:Edmx Version="1.0" xmlns:edmx="http://schemas.microsoft.com/ado/2007/06/edmx">
  <edmx:DataServices m:DataServiceVersion="3.0" xmlns:m="http://schemas.microsoft.com/ado/2007/08/dataservices/metadata">
    <Schema Namespace="cofx" xmlns="http://schemas.microsoft.com/ado/2009/11/edm">
      <EntityType Name="APP_CompensatoryTime">
        <Key>
          <PropertyRef Name="APP_CompensatoryTimeUuid" />
        </Key>
        <Property Name="APP_CompensatoryTimeUuid" Type="Edm.Guid" Nullable="false" />
        <Property Name="APP_BeginTime" Type="Edm.DateTime" />
        <Property Name="APP_Description" Type="Edm.String" />
        <Property Name="APP_DurationInHours" Type="Edm.Decimal" />
        <Property Name="APP_EndTime" Type="Edm.DateTime" />
        <Property Name="APP_IsWholeDay" Type="Edm.Boolean" />
        <Property Name="APP_UserDetailUuid" Type="Edm.Guid" />
        <NavigationProperty Name="APP_UserDetail" Relationship="cofx.cofx_APP__CompensatoryTime_APP__UserDetail_cofx_APP__UserDetail_UserDetailsOfCompensatoryTime" ToRole="APP_UserDetail" FromRole="UserDetailsOfCompensatoryTime" />
      </EntityType>
      ...
</edmx:Edmx>
```
