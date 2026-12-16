---
title: Web API - REST API for Integration
description: Access time cockpit data via REST API with OData, query endpoints, and action execution. Integrate with PowerBI, Excel, and custom applications.
---
# Web API
Time cockpit offers a web-based API. HTTP, REST and JSON can be used to access and modify information, execute business logic or generating a report without depending on our .NET SDK. This service is publicly hosted and customers do not have to perform any additional installation or configuration steps.

The time cockpit API provides various endpoints:

- [OData Endpoint](odata.md): Supports filtered queries, metadata reflection, and data manipulation (i.e. insert, update, delete)
- [Query Endpoint](query.md): Supports querying time cockpit data using the [time cockpit query language](~/doc/tcql/overview.md) (TCQL).
- [ExecuteList Endpoint](executelist.md): Execute time cockpit [lists](~/doc/data-model-customization/list.md). Lists are used to display data in a tabular form in the UI, but their data can also be fetched using the Web API.
- [ExecuteAction Endpoint](executeaction.md): Execute time cockpit [actions](~/doc/scripting/actions.md). An action is custom business logic that is hosted in your time cockpit tenant.
- [Reporting Endpoint](reporting.md): Execute a time cockpit [SSRS report](~/doc/reporting/overview.md).

## Base Address

The base address of our web API is https://api.timecockpit.com. It is only accessible via HTTPS and you need to authenticate before you can use the API.

## Authentication

Authenticate with a personal access token (PAT). [PAT authentication](https://en.wikipedia.org/wiki/Personal_access_token) is the recommended form of authentication and the one to use for every new integration.

Two older forms of authentication are deprecated. They still work, but will be disabled:

- [Basic authentication](http://en.wikipedia.org/wiki/Basic_access_authentication) with username and password sends both with every request.
- [Token authentication](http://en.wikipedia.org/wiki/Access_token) uses a token that is acquired from the `/token` endpoint with username and password.

> [!WARNING]
> Do not use basic authentication with username and password or the `/token` endpoint any more. Do not build new integrations on them, and move existing integrations, scripts and tools that still send username and password to a PAT.

From time cockpit 2027.01, tools that only offer basic authentication can send a PAT instead of a password, see [authentication](authentication.md#authenticate-with-a-pat-in-tools-that-only-offer-basic-authentication).

To learn how to authenticate against our Web API refer to [authentication](authentication.md).

## Error Responses

A failed request answers with an HTTP status code of 400 or above and a JSON body that holds an `odata.error` object:

```json
{
  "odata.error": {
    "code": "TimeCockpit.Data.DataModel.ValidationException",
    "message": { "lang": "en-US", "value": "Begin must be before end." },
    "cofx.errorid": "4bf92f3577b34da6a3ce929d0e0e4736"
  }
}
```

| Member | Content |
|---|---|
| `code` | The kind of error. |
| `message` | The error message; its text is in `value`. |
| `cofx.errorid` | Optional. The id under which time cockpit logged the error. Include it when you contact our support: it leads us to the failed request. Errors that time cockpit does not log have no id, for example a conflict when creating a record or a rejected write to a system entity. |
| `cofx.additionalinfo` | Optional. Further text about the error. If a script of your tenant failed, for example a trigger or an [action](~/doc/scripting/actions.md), it holds the Python stack trace of that script. |
| `cofx.validationerrors` | Optional. The failed validation rules of a rejected save, as a JSON array in a string. |

> [!NOTE]
> `cofx.errorid` and `cofx.additionalinfo` are sent from time cockpit 2027.01. Up to time cockpit 2026.12, an error held the member `cofx.netexception` with the serialized .NET exception instead. It is no longer sent. Read `code` and `message` instead.
