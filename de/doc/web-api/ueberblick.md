---
title: Web API - REST-API für Integrationen
description: REST-API mit OData, Query-Endpunkt und Aktionen für Daten in time cockpit. Integration mit PowerBI, Excel und eigenen Anwendungen.
en_page: doc/web-api/overview.md
---
# Web API
Time cockpit bietet eine webbasierte API. Über HTTP, REST und JSON können Sie Informationen abrufen und ändern, Geschäftslogik ausführen oder einen Bericht erzeugen, ohne von unserem .NET SDK abhängig zu sein. Dieser Dienst wird öffentlich gehostet, Kunden müssen keine zusätzlichen Installations- oder Konfigurationsschritte durchführen.

Die time cockpit API bietet verschiedene Endpunkte:

- [OData-Endpunkt](~/doc/web-api/odata-endpunkt.md): Unterstützt gefilterte Abfragen, Metadaten-Reflection und Datenmanipulation (d. h. Einfügen, Ändern, Löschen)
- [Query-Endpunkt](~/doc/web-api/query-endpunkt.md): Unterstützt Abfragen von Daten in time cockpit mit der [time cockpit Abfragesprache](~/doc/tcql/ueberblick.md) (TCQL).
- [ExecuteList-Endpunkt](~/doc/web-api/executelist-endpunkt.md): Führt time cockpit [Listen](~/doc/datenmodell-anpassung/liste.md) aus. Listen zeigen Daten in der Benutzeroberfläche in Tabellenform an, ihre Daten können aber auch über die Web API abgerufen werden.
- [ExecuteAction-Endpunkt](~/doc/web-api/executeaction-endpunkt.md): Führt time cockpit [Aktionen](~/doc/scripting/aktionen.md) aus. Eine Aktion ist eigene Geschäftslogik, die in Ihrem time cockpit Tenant gehostet wird.
- [Reporting-Endpunkt](~/doc/web-api/reporting-endpunkt.md): Führt einen time cockpit [SSRS-Bericht](~/doc/berichte/ueberblick.md) aus.

## Basisadresse

Die Basisadresse unserer Web API ist https://api.timecockpit.com. Sie ist nur über HTTPS erreichbar, und Sie müssen sich authentifizieren, bevor Sie die API verwenden können.

## Authentifizierung

Authentifizieren Sie sich mit einem Personal Access Token (PAT). Die [PAT-Authentifizierung](https://en.wikipedia.org/wiki/Personal_access_token) ist die empfohlene Art der Authentifizierung und für jede neue Integration zu verwenden.

Zwei ältere Arten der Authentifizierung sind veraltet. Sie funktionieren noch, werden aber deaktiviert:

- [Basic-Authentifizierung](http://en.wikipedia.org/wiki/Basic_access_authentication) mit Benutzername und Passwort sendet beides mit jeder Anfrage.
- [Token-Authentifizierung](http://en.wikipedia.org/wiki/Access_token) verwendet ein Token, das mit Benutzername und Passwort vom Endpunkt `/token` abgerufen wird.

> [!WARNING]
> Verwenden Sie die Basic-Authentifizierung mit Benutzername und Passwort und den Endpunkt `/token` nicht mehr. Bauen Sie keine neuen Integrationen darauf auf und stellen Sie bestehende Integrationen, Skripte und Werkzeuge, die noch Benutzername und Passwort senden, auf ein PAT um.

Ab time cockpit 2027.01 können Werkzeuge, die nur Basic-Authentifizierung anbieten, ein PAT anstelle eines Passworts senden, siehe [Authentifizierung](~/doc/web-api/authentifizierung.md#mit-einem-pat-in-werkzeugen-authentifizieren-die-nur-basic-authentifizierung-anbieten).

Wie Sie sich bei unserer Web API authentifizieren, lesen Sie unter [Authentifizierung](~/doc/web-api/authentifizierung.md).

## Fehlerantworten

Eine fehlgeschlagene Anfrage antwortet mit einem HTTP-Statuscode ab 400 und einem JSON-Inhalt, der ein Objekt `odata.error` enthält:

```json
{
  "odata.error": {
    "code": "TimeCockpit.Data.DataModel.ValidationException",
    "message": { "lang": "en-US", "value": "Begin must be before end." },
    "cofx.errorid": "4bf92f3577b34da6a3ce929d0e0e4736"
  }
}
```

| Element | Inhalt |
|---|---|
| `code` | Die Art des Fehlers. |
| `message` | Die Fehlermeldung; ihr Text steht in `value`. |
| `cofx.errorid` | Optional. Die ID, unter der time cockpit den Fehler protokolliert hat. Geben Sie sie an, wenn Sie unseren Support kontaktieren: Sie führt uns zur fehlgeschlagenen Anfrage. Fehler, die time cockpit nicht protokolliert, haben keine ID, zum Beispiel ein Konflikt beim Anlegen eines Datensatzes oder ein abgelehnter Schreibzugriff auf eine Systementität. |
| `cofx.additionalinfo` | Optional. Weiterer Text zum Fehler. Ist ein Skript Ihres Mandanten fehlgeschlagen, zum Beispiel ein Trigger oder eine [Aktion](~/doc/scripting/aktionen.md), enthält es den Python-Stacktrace dieses Skripts. |
| `cofx.validationerrors` | Optional. Die fehlgeschlagenen Validierungsregeln eines abgelehnten Speicherns, als JSON-Array in einer Zeichenkette. |

> [!NOTE]
> `cofx.errorid` und `cofx.additionalinfo` werden ab time cockpit 2027.01 gesendet. Bis time cockpit 2026.12 enthielt ein Fehler stattdessen das Element `cofx.netexception` mit der serialisierten .NET-Exception. Es wird nicht mehr gesendet. Lesen Sie stattdessen `code` und `message`.
