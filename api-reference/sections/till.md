# Till

## getTillBalance

<a id="opIdgetTillBalance"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/till/{tillId}/balance \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/till/{tillId}/balance',
{
  method: 'GET',

  headers: headers
})
.then(function(res) {
    return res.json();
}).then(function(body) {
    console.log(body);
});

```

```python
import requests
headers = {
  'Accept': '*/*'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/till/{tillId}/balance', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/till/{tillId}/balance`

*Retrieve a till balance*

Get a till balance for the specified business id, client id and till id

<h3 id="gettillbalance-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|tillId|path|string|true|none|
|include_integrated_payments|query|boolean|false|include integrated payment balances in the response|

> Example responses

> 200 Response

<h3 id="gettillbalance-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|OK|[TillBalanceResponse](#schematillbalanceresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

# Schemas

<h2 id="tocS_ErrorResponse">ErrorResponse</h2>
<!-- backwards compatibility -->
<a id="schemaerrorresponse"></a>
<a id="schema_ErrorResponse"></a>
<a id="tocSerrorresponse"></a>
<a id="tocserrorresponse"></a>

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|statusCode|integer(int32)|false|none|none|
|id|string|false|none|none|
|detail|string|false|none|none|
|errorCode|string|false|none|none|

<h2 id="tocS_VoucherUpdateRequest">VoucherUpdateRequest</h2>
<!-- backwards compatibility -->
<a id="schemavoucherupdaterequest"></a>
<a id="schema_VoucherUpdateRequest"></a>
<a id="tocSvoucherupdaterequest"></a>
<a id="tocsvoucherupdaterequest"></a>

```json
{
  "remainingBalance": 123.45
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|remainingBalance|number|true|none|none|

<h2 id="tocS_Link">Link</h2>
<!-- backwards compatibility -->
<a id="schemalink"></a>
<a id="schema_Link"></a>
<a id="tocSlink"></a>
<a id="tocslink"></a>

```json
{
  "rel": "string",
  "href": "string",
  "hreflang": "string",
  "media": "string",
  "title": "string",
  "type": "string",
  "deprecation": "string",
  "profile": "string",
  "name": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|rel|string|false|none|none|
|href|string|false|none|none|
|hreflang|string|false|none|none|
|media|string|false|none|none|
|title|string|false|none|none|
|type|string|false|none|none|
|deprecation|string|false|none|none|
|profile|string|false|none|none|
|name|string|false|none|none|

<h2 id="tocS_VoucherResponse">VoucherResponse</h2>
<!-- backwards compatibility -->
<a id="schemavoucherresponse"></a>
<a id="schema_VoucherResponse"></a>
<a id="tocSvoucherresponse"></a>
<a id="tocsvoucherresponse"></a>

```json
{
  "serialNumber": "123456",
  "issueDate": "2019-08-24T14:15:22Z",
  "expiryDate": "2019-08-24T14:15:22Z",
  "clientId": "WwEaIb0m4bhJphVtm2VgIw",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "originalBalance": 123.12,
  "notes": "Example note",
  "voucherId": "ab-123",
  "createdAt": "2019-08-24T14:15:22Z",
  "updatedAt": "2019-08-24T14:15:22Z",
  "remainingBalance": 123.45,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serialNumber|string|false|none|none|
|issueDate|string(date-time)|true|none|none|
|expiryDate|string(date-time)|true|none|none|
|clientId|string|false|none|none|
|creatingBranchId|string|true|none|none|
|originalBalance|number|true|none|none|
|notes|string|false|none|none|
|voucherId|string|false|none|none|
|createdAt|string(date-time)|false|none|none|
|updatedAt|string(date-time)|false|none|none|
|remainingBalance|number|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_ClientCourseUpdateRequest">ClientCourseUpdateRequest</h2>
<!-- backwards compatibility -->
<a id="schemaclientcourseupdaterequest"></a>
<a id="schema_ClientCourseUpdateRequest"></a>
<a id="tocSclientcourseupdaterequest"></a>
<a id="tocsclientcourseupdaterequest"></a>

```json
{
  "clientCourseId": "ab123",
  "archived": false,
  "purchaseDate": "2018-01-01",
  "expiryDate": "2018-01-01",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientCourseId|string|false|none|none|
|archived|boolean|false|none|none|
|purchaseDate|string(date)|false|none|none|
|expiryDate|string(date)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_ClientCourseItem">ClientCourseItem</h2>
<!-- backwards compatibility -->
<a id="schemaclientcourseitem"></a>
<a id="schema_ClientCourseItem"></a>
<a id="tocSclientcourseitem"></a>
<a id="tocsclientcourseitem"></a>

```json
{
  "clientCourseItemId": "ab123",
  "courseItemId": "ab123",
  "serviceId": "ab123",
  "initialUnits": 10,
  "remainingUnits": 5,
  "grossPrice": 100,
  "netPrice": 80,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientCourseItemId|string|false|read-only|none|
|courseItemId|string|false|read-only|none|
|serviceId|string|false|read-only|none|
|initialUnits|integer(int32)|false|none|none|
|remainingUnits|integer(int32)|false|none|none|
|grossPrice|number|false|none|none|
|netPrice|number|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_ClientCourseResponse">ClientCourseResponse</h2>
<!-- backwards compatibility -->
<a id="schemaclientcourseresponse"></a>
<a id="schema_ClientCourseResponse"></a>
<a id="tocSclientcourseresponse"></a>
<a id="tocsclientcourseresponse"></a>

```json
{
  "clientCourseId": "ab123",
  "archived": false,
  "purchaseDate": "2018-01-01",
  "expiryDate": "2018-01-01",
  "clientId": "ab123",
  "purchasingBranchId": "ab123",
  "courseId": "ab123",
  "courseName": "10 x Massage",
  "grossPrice": 100,
  "netPrice": 80,
  "clientCourseItems": [
    {
      "clientCourseItemId": "ab123",
      "courseItemId": "ab123",
      "serviceId": "ab123",
      "initialUnits": 10,
      "remainingUnits": 5,
      "grossPrice": 100,
      "netPrice": 80,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientCourseId|string|false|none|none|
|archived|boolean|false|none|none|
|purchaseDate|string(date)|false|none|none|
|expiryDate|string(date)|false|none|none|
|clientId|string|false|none|none|
|purchasingBranchId|string|false|none|none|
|courseId|string|false|none|none|
|courseName|string|false|none|none|
|grossPrice|number|false|none|none|
|netPrice|number|false|none|none|
|clientCourseItems|[[ClientCourseItem](#schemaclientcourseitem)]|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_AddressData">AddressData</h2>
<!-- backwards compatibility -->
<a id="schemaaddressdata"></a>
<a id="schema_AddressData"></a>
<a id="tocSaddressdata"></a>
<a id="tocsaddressdata"></a>

```json
{
  "streetAddress1": "string",
  "streetAddress2": "string",
  "city": "string",
  "state": "string",
  "postalCode": "string",
  "country": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|streetAddress1|string|false|none|none|
|streetAddress2|string|false|none|none|
|city|string|false|none|none|
|state|string|false|none|none|
|postalCode|string|false|none|none|
|country|string|false|none|none|

<h2 id="tocS_ClientUpdateRequest">ClientUpdateRequest</h2>
<!-- backwards compatibility -->
<a id="schemaclientupdaterequest"></a>
<a id="schema_ClientUpdateRequest"></a>
<a id="tocSclientupdaterequest"></a>
<a id="tocsclientupdaterequest"></a>

```json
{
  "linkedClientMobile": "871229345",
  "landLine": "35312345667",
  "email": "test@phorest.com",
  "address": {
    "streetAddress1": "string",
    "streetAddress2": "string",
    "city": "string",
    "state": "string",
    "postalCode": "string",
    "country": "string"
  },
  "birthDate": "2024-11-01",
  "clientSince": "2024-11-01T09:00:00Z",
  "gender": "MALE",
  "notes": "sample",
  "smsMarketingConsent": true,
  "emailMarketingConsent": true,
  "smsReminderConsent": true,
  "emailReminderConsent": true,
  "preferredStaffId": "SE-J0emUgQnya14mOGdQS",
  "externalId": "123456789",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "archived": false,
  "banned": false,
  "clientCategoryIds": [
    "hAhxpPMKsDWX59Ir-LX_WQ",
    "Yj9wkv0RRVrfgX7YNvhEQw"
  ],
  "clientId": "ab123",
  "version": 1,
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "871229345",
  "firstVisit": "2024-11-01",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|linkedClientMobile|string|false|none|none|
|landLine|string|false|none|none|
|email|string|false|none|none|
|address|[AddressData](#schemaaddressdata)|false|none|none|
|birthDate|string(date)|false|none|none|
|clientSince|string(date-time)|false|none|none|
|gender|string|false|none|none|
|notes|string|false|none|none|
|smsMarketingConsent|boolean|false|none|none|
|emailMarketingConsent|boolean|false|none|none|
|smsReminderConsent|boolean|false|none|none|
|emailReminderConsent|boolean|false|none|none|
|preferredStaffId|string|false|none|none|
|externalId|string|false|none|none|
|creatingBranchId|string|false|none|none|
|archived|boolean|false|none|none|
|banned|boolean|false|none|none|
|clientCategoryIds|[string]|false|none|The list of client category IDs associated with this client|
|clientId|string|false|none|none|
|version|integer(int64)|false|none|none|
|firstName|string|true|none|none|
|lastName|string|true|none|none|
|mobile|string|false|none|none|
|firstVisit|string(date)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|gender|MALE|
|gender|FEMALE|

<h2 id="tocS_ClientResponse">ClientResponse</h2>
<!-- backwards compatibility -->
<a id="schemaclientresponse"></a>
<a id="schema_ClientResponse"></a>
<a id="tocSclientresponse"></a>
<a id="tocsclientresponse"></a>

```json
{
  "linkedClientMobile": "871229345",
  "landLine": "35312345667",
  "email": "test@phorest.com",
  "address": {
    "streetAddress1": "string",
    "streetAddress2": "string",
    "city": "string",
    "state": "string",
    "postalCode": "string",
    "country": "string"
  },
  "birthDate": "2024-11-01",
  "clientSince": "2024-11-01T09:00:00Z",
  "gender": "MALE",
  "notes": "sample",
  "smsMarketingConsent": true,
  "emailMarketingConsent": true,
  "smsReminderConsent": true,
  "emailReminderConsent": true,
  "preferredStaffId": "SE-J0emUgQnya14mOGdQS",
  "externalId": "123456789",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "archived": false,
  "banned": false,
  "clientCategoryIds": [
    "hAhxpPMKsDWX59Ir-LX_WQ",
    "Yj9wkv0RRVrfgX7YNvhEQw"
  ],
  "clientId": "ab123",
  "version": 1,
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "871229345",
  "createdAt": "2024-11-01T09:00:00Z",
  "updatedAt": "2024-11-01T09:00:00Z",
  "photoUrl": "https://some-picture.com/photo.jpg",
  "creditAccount": {
    "outstandingBalance": 123.12,
    "creditDays": 5,
    "creditLimit": 502.32
  },
  "loyaltyCard": {
    "serial": "1424242",
    "points": 100
  },
  "mergedToClientId": "ab123",
  "deleted": false,
  "firstVisit": "2024-11-01",
  "lastVisit": "2024-11-01",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|linkedClientMobile|string|false|none|none|
|landLine|string|false|none|none|
|email|string|false|none|none|
|address|[AddressData](#schemaaddressdata)|false|none|none|
|birthDate|string(date)|false|none|none|
|clientSince|string(date-time)|false|none|none|
|gender|string|false|none|none|
|notes|string|false|none|none|
|smsMarketingConsent|boolean|false|none|none|
|emailMarketingConsent|boolean|false|none|none|
|smsReminderConsent|boolean|false|none|none|
|emailReminderConsent|boolean|false|none|none|
|preferredStaffId|string|false|none|none|
|externalId|string|false|none|none|
|creatingBranchId|string|false|none|none|
|archived|boolean|false|none|none|
|banned|boolean|false|none|none|
|clientCategoryIds|[string]|false|none|The list of client category IDs associated with this client|
|clientId|string|false|none|none|
|version|integer(int64)|false|none|none|
|firstName|string|true|none|none|
|lastName|string|true|none|none|
|mobile|string|false|none|none|
|createdAt|string(date-time)|false|none|none|
|updatedAt|string(date-time)|false|none|none|
|photoUrl|string|false|none|none|
|creditAccount|[CreditAccount](#schemacreditaccount)|false|none|none|
|loyaltyCard|[LoyaltyCard](#schemaloyaltycard)|false|none|none|
|mergedToClientId|string|false|none|none|
|deleted|boolean|false|none|none|
|firstVisit|string(date)|false|none|none|
|lastVisit|string(date)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|gender|MALE|
|gender|FEMALE|

<h2 id="tocS_CreditAccount">CreditAccount</h2>
<!-- backwards compatibility -->
<a id="schemacreditaccount"></a>
<a id="schema_CreditAccount"></a>
<a id="tocScreditaccount"></a>
<a id="tocscreditaccount"></a>

```json
{
  "outstandingBalance": 123.12,
  "creditDays": 5,
  "creditLimit": 502.32
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|outstandingBalance|number|false|none|none|
|creditDays|integer(int32)|false|none|none|
|creditLimit|number|false|none|none|

<h2 id="tocS_LoyaltyCard">LoyaltyCard</h2>
<!-- backwards compatibility -->
<a id="schemaloyaltycard"></a>
<a id="schema_LoyaltyCard"></a>
<a id="tocSloyaltycard"></a>
<a id="tocsloyaltycard"></a>

```json
{
  "serial": "1424242",
  "points": 100
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serial|string|false|none|none|
|points|integer(int32)|false|none|none|

<h2 id="tocS_BreakUpdateRequest">BreakUpdateRequest</h2>
<!-- backwards compatibility -->
<a id="schemabreakupdaterequest"></a>
<a id="schema_BreakUpdateRequest"></a>
<a id="tocSbreakupdaterequest"></a>
<a id="tocsbreakupdaterequest"></a>

```json
{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true,
  "breakId": "ab123",
  "version": 1,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|breakDate|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|false|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|staffId|string|false|none|none|
|roomId|string|false|none|none|
|machineId|string|false|none|none|
|label|string|false|none|none|
|paidBreak|boolean|false|none|none|
|breakId|string|false|none|none|
|version|integer(int64)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_Chronology">Chronology</h2>
<!-- backwards compatibility -->
<a id="schemachronology"></a>
<a id="schema_Chronology"></a>
<a id="tocSchronology"></a>
<a id="tocschronology"></a>

```json
{
  "zone": {
    "fixed": true,
    "id": "string"
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|zone|[DateTimeZone](#schemadatetimezone)|false|none|none|

<h2 id="tocS_DateTimeField">DateTimeField</h2>
<!-- backwards compatibility -->
<a id="schemadatetimefield"></a>
<a id="schema_DateTimeField"></a>
<a id="tocSdatetimefield"></a>
<a id="tocsdatetimefield"></a>

```json
{
  "durationField": {
    "precise": true,
    "unitMillis": 0,
    "name": "string",
    "type": {
      "name": "string"
    },
    "supported": true
  },
  "minimumValue": 0,
  "maximumValue": 0,
  "rangeDurationField": {
    "precise": true,
    "unitMillis": 0,
    "name": "string",
    "type": {
      "name": "string"
    },
    "supported": true
  },
  "leapDurationField": {
    "precise": true,
    "unitMillis": 0,
    "name": "string",
    "type": {
      "name": "string"
    },
    "supported": true
  },
  "lenient": true,
  "name": "string",
  "type": {
    "durationType": {
      "name": "string"
    },
    "rangeDurationType": {
      "name": "string"
    },
    "name": "string"
  },
  "supported": true
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|durationField|[DurationField](#schemadurationfield)|false|none|none|
|minimumValue|integer(int32)|false|none|none|
|maximumValue|integer(int32)|false|none|none|
|rangeDurationField|[DurationField](#schemadurationfield)|false|none|none|
|leapDurationField|[DurationField](#schemadurationfield)|false|none|none|
|lenient|boolean|false|none|none|
|name|string|false|none|none|
|type|[DateTimeFieldType](#schemadatetimefieldtype)|false|none|none|
|supported|boolean|false|none|none|

<h2 id="tocS_DateTimeFieldType">DateTimeFieldType</h2>
<!-- backwards compatibility -->
<a id="schemadatetimefieldtype"></a>
<a id="schema_DateTimeFieldType"></a>
<a id="tocSdatetimefieldtype"></a>
<a id="tocsdatetimefieldtype"></a>

```json
{
  "durationType": {
    "name": "string"
  },
  "rangeDurationType": {
    "name": "string"
  },
  "name": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|durationType|[DurationFieldType](#schemadurationfieldtype)|false|none|none|
|rangeDurationType|[DurationFieldType](#schemadurationfieldtype)|false|none|none|
|name|string|false|none|none|

<h2 id="tocS_DateTimeZone">DateTimeZone</h2>
<!-- backwards compatibility -->
<a id="schemadatetimezone"></a>
<a id="schema_DateTimeZone"></a>
<a id="tocSdatetimezone"></a>
<a id="tocsdatetimezone"></a>

```json
{
  "fixed": true,
  "id": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|fixed|boolean|false|none|none|
|id|string|false|none|none|

<h2 id="tocS_DurationField">DurationField</h2>
<!-- backwards compatibility -->
<a id="schemadurationfield"></a>
<a id="schema_DurationField"></a>
<a id="tocSdurationfield"></a>
<a id="tocsdurationfield"></a>

```json
{
  "precise": true,
  "unitMillis": 0,
  "name": "string",
  "type": {
    "name": "string"
  },
  "supported": true
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|precise|boolean|false|none|none|
|unitMillis|integer(int64)|false|none|none|
|name|string|false|none|none|
|type|[DurationFieldType](#schemadurationfieldtype)|false|none|none|
|supported|boolean|false|none|none|

<h2 id="tocS_DurationFieldType">DurationFieldType</h2>
<!-- backwards compatibility -->
<a id="schemadurationfieldtype"></a>
<a id="schema_DurationFieldType"></a>
<a id="tocSdurationfieldtype"></a>
<a id="tocsdurationfieldtype"></a>

```json
{
  "name": "string"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|name|string|false|none|none|

<h2 id="tocS_LocalTime">LocalTime</h2>
<!-- backwards compatibility -->
<a id="schemalocaltime"></a>
<a id="schema_LocalTime"></a>
<a id="tocSlocaltime"></a>
<a id="tocslocaltime"></a>

```json
"13:00:00"

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|minuteOfHour|integer(int32)|false|none|none|
|hourOfDay|integer(int32)|false|none|none|
|millisOfSecond|integer(int32)|false|none|none|
|millisOfDay|integer(int32)|false|none|none|
|secondOfMinute|integer(int32)|false|none|none|
|chronology|[Chronology](#schemachronology)|false|none|none|
|fieldTypes|[[DateTimeFieldType](#schemadatetimefieldtype)]|false|none|none|
|values|[integer]|false|none|none|
|fields|[[DateTimeField](#schemadatetimefield)]|false|none|none|

<h2 id="tocS_BreakResponse">BreakResponse</h2>
<!-- backwards compatibility -->
<a id="schemabreakresponse"></a>
<a id="schema_BreakResponse"></a>
<a id="tocSbreakresponse"></a>
<a id="tocsbreakresponse"></a>

```json
{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true,
  "breakId": "ab123",
  "version": 1,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|breakDate|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|false|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|staffId|string|false|none|none|
|roomId|string|false|none|none|
|machineId|string|false|none|none|
|label|string|false|none|none|
|paidBreak|boolean|false|none|none|
|breakId|string|false|read-only|none|
|version|integer(int64)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_AppointmentUpdateRequest">AppointmentUpdateRequest</h2>
<!-- backwards compatibility -->
<a id="schemaappointmentupdaterequest"></a>
<a id="schema_AppointmentUpdateRequest"></a>
<a id="tocSappointmentupdaterequest"></a>
<a id="tocsappointmentupdaterequest"></a>

```json
{
  "appointmentId": "ab123",
  "version": 1,
  "appointmentDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "price": 40,
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "confirmed": true,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|appointmentId|string|true|none|none|
|version|integer(int64)|true|none|none|
|appointmentDate|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|true|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|price|number|false|none|none|
|staffId|string|true|none|none|
|roomId|string|false|none|none|
|machineId|string|false|none|none|
|confirmed|boolean|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_AppointmentResponse">AppointmentResponse</h2>
<!-- backwards compatibility -->
<a id="schemaappointmentresponse"></a>
<a id="schema_AppointmentResponse"></a>
<a id="tocSappointmentresponse"></a>
<a id="tocsappointmentresponse"></a>

```json
{
  "appointmentId": "ab123",
  "version": 1,
  "appointmentDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "price": 40,
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "confirmed": true,
  "createdAt": "2019-08-24T14:15:22Z",
  "updatedAt": "2019-08-24T14:15:22Z",
  "staffRequest": true,
  "preferredStaff": true,
  "clientId": "clientid",
  "serviceId": "serviceid",
  "serviceRewardId": "servicerewardid",
  "courseId": "courseId",
  "courseName": "courseName",
  "clientCourseId": "clientCourseId",
  "clientCourseItemId": "clientcourseitemid",
  "purchasingBranchId": "purchasingBranchId",
  "serviceGroupItemOptionId": "servicegroupitemoptionid",
  "serviceGroupId": "servicegroupid",
  "serviceName": "serviceName",
  "state": "BOOKED",
  "activationState": "ACTIVE",
  "waitingListDateTime": "2019-08-24T14:15:22Z",
  "depositAmount": 20,
  "depositDateTime": "2019-08-24T14:15:22Z",
  "bookingId": "bookingid",
  "source": "source",
  "groupBookingId": "groupbookingid",
  "deleted": true,
  "notes": "This is a note about the appointment",
  "internetServiceCategories": [
    {
      "id": "ab123",
      "name": "Cut & Style"
    }
  ],
  "branchId": "X9QpRsZ3bSvhJAaakg9TXQ",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|appointmentId|string|true|none|none|
|version|integer(int64)|true|none|none|
|appointmentDate|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|true|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|price|number|false|none|none|
|staffId|string|true|none|none|
|roomId|string|false|none|none|
|machineId|string|false|none|none|
|confirmed|boolean|false|none|none|
|createdAt|string(date-time)|false|none|none|
|updatedAt|string(date-time)|false|none|none|
|staffRequest|boolean|false|none|none|
|preferredStaff|boolean|false|none|none|
|clientId|string|false|none|none|
|serviceId|string|false|none|none|
|serviceRewardId|string|false|none|none|
|courseId|string|false|none|none|
|courseName|string|false|none|none|
|clientCourseId|string|false|none|none|
|clientCourseItemId|string|false|none|none|
|purchasingBranchId|string|false|none|none|
|serviceGroupItemOptionId|string|false|none|none|
|serviceGroupId|string|false|none|none|
|serviceName|string|false|none|none|
|state|string|false|none|none|
|activationState|string|false|none|none|
|waitingListDateTime|string(date-time)|false|none|none|
|depositAmount|number|false|none|none|
|depositDateTime|string(date-time)|false|none|none|
|bookingId|string|false|none|none|
|source|string|false|none|none|
|groupBookingId|string|false|none|none|
|deleted|boolean|false|none|none|
|notes|string|false|none|none|
|internetServiceCategories|[[InternetServiceCategory](#schemainternetservicecategory)]|false|none|Contains list of the ID and name of an internet service category that a service belongs to. This data is available only if <code>fetch_online_category</code> parameter is set to true|
|branchId|string|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|state|BOOKED|
|state|CHECKED_IN|
|state|PAID|
|activationState|RESERVED|
|activationState|ACTIVE|
|activationState|CANCELED|

<h2 id="tocS_InternetServiceCategory">InternetServiceCategory</h2>
<!-- backwards compatibility -->
<a id="schemainternetservicecategory"></a>
<a id="schema_InternetServiceCategory"></a>
<a id="tocSinternetservicecategory"></a>
<a id="tocsinternetservicecategory"></a>

```json
{
  "id": "ab123",
  "name": "Cut & Style"
}

```

Contains list of the ID and name of an internet service category that a service belongs to. This data is available only if <code>fetch_online_category</code> parameter is set to true

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|id|string|false|read-only|none|
|name|string|false|read-only|none|

<h2 id="tocS_VoucherCreateRequest">VoucherCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemavouchercreaterequest"></a>
<a id="schema_VoucherCreateRequest"></a>
<a id="tocSvouchercreaterequest"></a>
<a id="tocsvouchercreaterequest"></a>

```json
{
  "serialNumber": "123456",
  "issueDate": "2019-08-24T14:15:22Z",
  "expiryDate": "2019-08-24T14:15:22Z",
  "clientId": "WwEaIb0m4bhJphVtm2VgIw",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "originalBalance": 123.12,
  "notes": "Example note",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serialNumber|string|false|none|none|
|issueDate|string(date-time)|true|none|none|
|expiryDate|string(date-time)|true|none|none|
|clientId|string|false|none|none|
|creatingBranchId|string|true|none|none|
|originalBalance|number|true|none|none|
|notes|string|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_LoyaltyPointsRequest">LoyaltyPointsRequest</h2>
<!-- backwards compatibility -->
<a id="schemaloyaltypointsrequest"></a>
<a id="schema_LoyaltyPointsRequest"></a>
<a id="tocSloyaltypointsrequest"></a>
<a id="tocsloyaltypointsrequest"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "pointsChange": 10,
  "date": "2025-04-30T17:15:38Z",
  "operationType": "DEDUCT"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|true|none|The unique identifier of the client for which this loyalty points applies.|
|branchId|string|true|none|none|
|description|string|true|none|none|
|pointsChange|integer(int32)|true|none|This represent the amount to either be added or deducted from the loyalty point|
|date|string(date-time)|false|read-only|none|
|operationType|string|true|none|Represents the type of action to be performed. Both add and deduct from loyalty point are supported|

#### Enumerated Values

|Property|Value|
|---|---|
|operationType|DEDUCT|
|operationType|ADD|

<h2 id="tocS_LoyaltyPointsResponse">LoyaltyPointsResponse</h2>
<!-- backwards compatibility -->
<a id="schemaloyaltypointsresponse"></a>
<a id="schema_LoyaltyPointsResponse"></a>
<a id="tocSloyaltypointsresponse"></a>
<a id="tocsloyaltypointsresponse"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "pointsChange": 10,
  "date": "2025-04-30T17:15:38Z"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|true|none|The unique identifier of the client for which this loyalty points applies.|
|branchId|string|true|none|none|
|description|string|true|none|none|
|pointsChange|integer(int32)|true|none|This represent the amount to either be added or deducted from the loyalty point|
|date|string(date-time)|false|read-only|none|

<h2 id="tocS_CreditAccountTransactionCreateRequest">CreditAccountTransactionCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemacreditaccounttransactioncreaterequest"></a>
<a id="schema_CreditAccountTransactionCreateRequest"></a>
<a id="tocScreditaccounttransactioncreaterequest"></a>
<a id="tocscreditaccounttransactioncreaterequest"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "transactionAmount": 123.12,
  "staffId": "staffid"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|true|none|The unique identifier of the client for which this credit account transaction applies.|
|branchId|string|true|none|none|
|description|string|true|none|none|
|transactionAmount|number|true|none|The transaction amount is the value that will change the clients outstanding balance. Adding a positive value will add to the clients outstanding balance while a negative amount will take away from it|
|staffId|string|false|none|none|

<h2 id="tocS_CreditAccountTransactionResponse">CreditAccountTransactionResponse</h2>
<!-- backwards compatibility -->
<a id="schemacreditaccounttransactionresponse"></a>
<a id="schema_CreditAccountTransactionResponse"></a>
<a id="tocScreditaccounttransactionresponse"></a>
<a id="tocscreditaccounttransactionresponse"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "transactionAmount": 123.12,
  "staffId": "staffid",
  "outstandingBalance": 123.12
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|true|none|The unique identifier of the client for which this credit account transaction applies.|
|branchId|string|true|none|none|
|description|string|true|none|none|
|transactionAmount|number|true|none|The transaction amount is the value that will change the clients outstanding balance. Adding a positive value will add to the clients outstanding balance while a negative amount will take away from it|
|staffId|string|false|none|none|
|outstandingBalance|number|false|none|Clients current balance - read only|

<h2 id="tocS_ClientCreateRequest">ClientCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemaclientcreaterequest"></a>
<a id="schema_ClientCreateRequest"></a>
<a id="tocSclientcreaterequest"></a>
<a id="tocsclientcreaterequest"></a>

```json
{
  "linkedClientMobile": "871229345",
  "landLine": "35312345667",
  "email": "test@phorest.com",
  "address": {
    "streetAddress1": "string",
    "streetAddress2": "string",
    "city": "string",
    "state": "string",
    "postalCode": "string",
    "country": "string"
  },
  "birthDate": "2024-11-01",
  "clientSince": "2024-11-01T09:00:00Z",
  "gender": "MALE",
  "notes": "sample",
  "smsMarketingConsent": true,
  "emailMarketingConsent": true,
  "smsReminderConsent": true,
  "emailReminderConsent": true,
  "preferredStaffId": "SE-J0emUgQnya14mOGdQS",
  "externalId": "123456789",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "archived": false,
  "banned": false,
  "clientCategoryIds": [
    "hAhxpPMKsDWX59Ir-LX_WQ",
    "Yj9wkv0RRVrfgX7YNvhEQw"
  ],
  "clientId": "ab123",
  "version": 1,
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "871229345",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|linkedClientMobile|string|false|none|none|
|landLine|string|false|none|none|
|email|string|false|none|none|
|address|[AddressData](#schemaaddressdata)|false|none|none|
|birthDate|string(date)|false|none|none|
|clientSince|string(date-time)|false|none|none|
|gender|string|false|none|none|
|notes|string|false|none|none|
|smsMarketingConsent|boolean|false|none|none|
|emailMarketingConsent|boolean|false|none|none|
|smsReminderConsent|boolean|false|none|none|
|emailReminderConsent|boolean|false|none|none|
|preferredStaffId|string|false|none|none|
|externalId|string|false|none|none|
|creatingBranchId|string|false|none|none|
|archived|boolean|false|none|none|
|banned|boolean|false|none|none|
|clientCategoryIds|[string]|false|none|The list of client category IDs associated with this client|
|clientId|string|false|read-only|none|
|version|integer(int64)|false|read-only|none|
|firstName|string|true|none|none|
|lastName|string|true|none|none|
|mobile|string|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|gender|MALE|
|gender|FEMALE|

<h2 id="tocS_Stock">Stock</h2>
<!-- backwards compatibility -->
<a id="schemastock"></a>
<a id="schema_Stock"></a>
<a id="tocSstock"></a>
<a id="tocsstock"></a>

```json
{
  "barcode": "ab123",
  "quantity": 2,
  "operationType": "DEDUCT"
}

```

The items to be processed

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|barcode|string|true|none|This represent the barcode for the product|
|quantity|integer(int32)|true|none|This represent the amount to either be added or deducted from the stock|
|operationType|string|true|none|Represents the type of action to be performed. Currently only increase and deduction from stock are supported|

#### Enumerated Values

|Property|Value|
|---|---|
|operationType|DEDUCT|
|operationType|INCREASE|

<h2 id="tocS_StockAdjustmentRequest">StockAdjustmentRequest</h2>
<!-- backwards compatibility -->
<a id="schemastockadjustmentrequest"></a>
<a id="schema_StockAdjustmentRequest"></a>
<a id="tocSstockadjustmentrequest"></a>
<a id="tocsstockadjustmentrequest"></a>

```json
{
  "stocks": [
    {
      "barcode": "ab123",
      "quantity": 2,
      "operationType": "DEDUCT"
    }
  ],
  "barcodes": [
    "string"
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|stocks|[[Stock](#schemastock)]|false|none|The items to be processed|
|barcodes|[string]|false|none|none|

<h2 id="tocS_CreatePurchaseRequest">CreatePurchaseRequest</h2>
<!-- backwards compatibility -->
<a id="schemacreatepurchaserequest"></a>
<a id="schema_CreatePurchaseRequest"></a>
<a id="tocScreatepurchaserequest"></a>
<a id="tocscreatepurchaserequest"></a>

```json
{
  "number": "588b1601-cd57-40ad-b206-ddb5e5b9359l",
  "clientId": "UGiia_GpNmkR9dZQbgtLaA",
  "payments": [
    {
      "type": "CREDIT",
      "amount": 399.9,
      "customPaymentTypeId": "RCq7f3ez5JC2qxGlq434qQ"
    }
  ],
  "items": [
    {
      "description": "The course description",
      "price": 199.95,
      "courseId": "eT9l8zjGevYQonvm5tJhrg",
      "staffId": "t52lOhAWWMU-sGGDgwOk7Q",
      "outstandingBalancePayment": true,
      "quantity": 2,
      "appointmentId": "t52lOhAWWMU-sGGDgwOk7Q",
      "branchProductId": "t52lOhAWWMU-sGGDgwOk7Q",
      "taxRates": [
        {
          "taxId": "mWkA6EjdLDyTGL7APWsPxw",
          "name": "VAT 12.5% rate",
          "rate": 12.35,
          "type": "SERVICE",
          "links": [
            {
              "rel": "string",
              "href": "string",
              "hreflang": "string",
              "media": "string",
              "title": "string",
              "type": "string",
              "deprecation": "string",
              "profile": "string",
              "name": "string"
            }
          ]
        }
      ],
      "voucher": {
        "expiryDate": "2019-08-24T14:15:22Z",
        "serialNumber": "123456",
        "voucherRef": "urn:x-memento:Voucher:123",
        "links": [
          {
            "rel": "string",
            "href": "string",
            "hreflang": "string",
            "media": "string",
            "title": "string",
            "type": "string",
            "deprecation": "string",
            "profile": "string",
            "name": "string"
          }
        ]
      }
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|number|string|true|none|Must be unique across all purchases|
|clientId|string|true|none|The client making the purchase|
|payments|[[Payment](#schemapayment)]|false|none|The payment method(s) used to make the purchase. Only a single payment method is supported currently|
|items|[[Item](#schemaitem)]|false|none|The items being purchased|

<h2 id="tocS_Item">Item</h2>
<!-- backwards compatibility -->
<a id="schemaitem"></a>
<a id="schema_Item"></a>
<a id="tocSitem"></a>
<a id="tocsitem"></a>

```json
{
  "description": "The course description",
  "price": 199.95,
  "courseId": "eT9l8zjGevYQonvm5tJhrg",
  "staffId": "t52lOhAWWMU-sGGDgwOk7Q",
  "outstandingBalancePayment": true,
  "quantity": 2,
  "appointmentId": "t52lOhAWWMU-sGGDgwOk7Q",
  "branchProductId": "t52lOhAWWMU-sGGDgwOk7Q",
  "taxRates": [
    {
      "taxId": "mWkA6EjdLDyTGL7APWsPxw",
      "name": "VAT 12.5% rate",
      "rate": 12.35,
      "type": "SERVICE",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "voucher": {
    "expiryDate": "2019-08-24T14:15:22Z",
    "serialNumber": "123456",
    "voucherRef": "urn:x-memento:Voucher:123",
    "links": [
      {
        "rel": "string",
        "href": "string",
        "hreflang": "string",
        "media": "string",
        "title": "string",
        "type": "string",
        "deprecation": "string",
        "profile": "string",
        "name": "string"
      }
    ]
  }
}

```

The items being purchased

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|description|string|false|none|A description of the course.|
|price|number|true|none|The price of the course or voucher.|
|courseId|string|false|none|The id of the course being purchased|
|staffId|string|false|none|The id of the staff member associated with the purchase|
|outstandingBalancePayment|boolean|false|none|Set to true to create a client credit account transaction|
|quantity|number|false|none|The quantity to be purchased|
|appointmentId|string|false|none|The id of the appointment that is to be paid|
|branchProductId|string|false|none|The id of a product that is to be paid|
|taxRates|[[TaxRateResponse](#schemataxrateresponse)]|false|none|The tax rates associated with the purchase|
|voucher|[VoucherPurchase](#schemavoucherpurchase)|false|none|The voucher purchase item|

<h2 id="tocS_Payment">Payment</h2>
<!-- backwards compatibility -->
<a id="schemapayment"></a>
<a id="schema_Payment"></a>
<a id="tocSpayment"></a>
<a id="tocspayment"></a>

```json
{
  "type": "CREDIT",
  "amount": 399.9,
  "customPaymentTypeId": "RCq7f3ez5JC2qxGlq434qQ"
}

```

The payment method(s) used to make the purchase. Only a single payment method is supported currently

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|type|string|true|none|Can be one of CASH, CREDIT, DEBIT, OTHER. If OTHER is specified, it indicates a custom payment type was used and therefore it must be accompanied by the id of the custom payment type in the customPaymentTypeId field.|
|amount|number|true|none|The total payment amount.|
|customPaymentTypeId|string|false|none|The id of the custom payment type. Only required if type is 'OTHER'|

#### Enumerated Values

|Property|Value|
|---|---|
|type|CASH|
|type|CREDIT|
|type|DEBIT|
|type|OTHER|

<h2 id="tocS_TaxRateResponse">TaxRateResponse</h2>
<!-- backwards compatibility -->
<a id="schemataxrateresponse"></a>
<a id="schema_TaxRateResponse"></a>
<a id="tocStaxrateresponse"></a>
<a id="tocstaxrateresponse"></a>

```json
{
  "taxId": "mWkA6EjdLDyTGL7APWsPxw",
  "name": "VAT 12.5% rate",
  "rate": 12.35,
  "type": "SERVICE",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|taxId|string|false|none|Unique id for the taxRate|
|name|string|false|none|The customTypeName given to the tax rate.|
|rate|number|false|none|The total tax amount.|
|type|string|false|none|The type of item this tax applies to. Can be either SERVICE or PRODUCT|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|type|SERVICE|
|type|PRODUCT|

<h2 id="tocS_VoucherPurchase">VoucherPurchase</h2>
<!-- backwards compatibility -->
<a id="schemavoucherpurchase"></a>
<a id="schema_VoucherPurchase"></a>
<a id="tocSvoucherpurchase"></a>
<a id="tocsvoucherpurchase"></a>

```json
{
  "expiryDate": "2019-08-24T14:15:22Z",
  "serialNumber": "123456",
  "voucherRef": "urn:x-memento:Voucher:123",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

The voucher purchase item

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|expiryDate|string(date-time)|false|none|Expiration date of a voucher.|
|serialNumber|string|false|none|Unique id for the voucher. If not provided, system will generate voucher serial number|
|voucherRef|string(uri)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_LeadCreateRequest">LeadCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemaleadcreaterequest"></a>
<a id="schema_LeadCreateRequest"></a>
<a id="tocSleadcreaterequest"></a>
<a id="tocsleadcreaterequest"></a>

```json
{
  "businessId": "Xf7saoBpuqy2t0RRIkBpXg",
  "branchId": "hPfzdyamWjxp9GzYVUETRg",
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "123456789",
  "email": "john.doe@example.com",
  "contactableByEmail": true,
  "contactableByMobile": true,
  "marketingOptIn": true,
  "metaAdId": "123",
  "note": "Some note up to 255 characters"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|businessId|string|true|none|The business ID|
|branchId|string|true|none|The branch ID|
|firstName|string|true|none|First name of the lead|
|lastName|string|true|none|Last name of the lead|
|mobile|string|true|none|Mobile phone number|
|email|string|true|none|Email address|
|contactableByEmail|boolean|false|none|Whether the lead can be contacted by email|
|contactableByMobile|boolean|false|none|Whether the lead can be contacted by mobile|
|marketingOptIn|boolean|false|none|Whether the lead has opted in for marketing|
|metaAdId|string|false|none|Meta ad ID|
|note|string|false|none|Additional notes about the lead|

<h2 id="tocS_LeadCreateResponse">LeadCreateResponse</h2>
<!-- backwards compatibility -->
<a id="schemaleadcreateresponse"></a>
<a id="schema_LeadCreateResponse"></a>
<a id="tocSleadcreateresponse"></a>
<a id="tocsleadcreateresponse"></a>

```json
{
  "success": true,
  "message": "Lead created successfully"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|success|boolean|false|none|Whether the lead was successfully created|
|message|string|false|none|Response message|

<h2 id="tocS_CsvExportJob">CsvExportJob</h2>
<!-- backwards compatibility -->
<a id="schemacsvexportjob"></a>
<a id="schema_CsvExportJob"></a>
<a id="tocScsvexportjob"></a>
<a id="tocscsvexportjob"></a>

```json
{
  "jobId": "abc-12345678",
  "jobType": "TRANSACTIONS_CSV",
  "jobStatus": "SCHEDULED",
  "started": "2019-08-24T14:15:22Z",
  "finished": "2019-08-24T14:15:22Z",
  "startFilter": "2019-08-24",
  "finishFilter": "2019-08-24",
  "filterExpression": "updated=<2018-01-31T23:59:59.999Z&updated=>2018-01-01T00:0:00.000Z",
  "totalRows": 530,
  "succeededRows": 492,
  "tempCsvExternalUrl": "https://eu1-mem.s3-eu-west-1.amazonaws.com/mem-prd/business/eTC3QY5W3p_HmGHezKfxJw/csvexport",
  "failureReason": "No records found",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|jobId|string|false|read-only|none|
|jobType|string|false|none|none|
|jobStatus|string|false|read-only|none|
|started|string(date-time)|false|read-only|Job start time|
|finished|string(date-time)|false|read-only|Job end time|
|startFilter|string(date)|false|none|none|
|finishFilter|string(date)|false|none|none|
|filterExpression|string|false|none|none|
|totalRows|integer(int32)|false|read-only|none|
|succeededRows|integer(int32)|false|read-only|none|
|tempCsvExternalUrl|string|false|read-only|Url to csv file generated|
|failureReason|string|false|read-only|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|jobType|TRANSACTIONS_CSV|
|jobType|SUNDRIES_CSV|
|jobType|DATEV_CSV|
|jobType|CLIENT_COURSES_CSV|
|jobType|CLIENT_COURSE_TRANSACTIONS_CSV|
|jobType|CLIENT_CSV|
|jobStatus|SCHEDULED|
|jobStatus|RUNNING|
|jobStatus|FAILED|
|jobStatus|DONE|

<h2 id="tocS_BreakCreateRequest">BreakCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemabreakcreaterequest"></a>
<a id="schema_BreakCreateRequest"></a>
<a id="tocSbreakcreaterequest"></a>
<a id="tocsbreakcreaterequest"></a>

```json
{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true,
  "breakId": "ab123",
  "version": 1,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|breakDate|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|false|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|staffId|string|false|none|none|
|roomId|string|false|none|none|
|machineId|string|false|none|none|
|label|string|false|none|none|
|paidBreak|boolean|false|none|none|
|breakId|string|false|read-only|none|
|version|integer(int64)|false|read-only|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_BookingCreateRequest">BookingCreateRequest</h2>
<!-- backwards compatibility -->
<a id="schemabookingcreaterequest"></a>
<a id="schema_BookingCreateRequest"></a>
<a id="tocSbookingcreaterequest"></a>
<a id="tocsbookingcreaterequest"></a>

```json
{
  "bookingStatus": "ACTIVE",
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "note": "string",
  "schedules": [
    {
      "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
      "startTime": "2019-08-24T14:15:22Z",
      "endTime": "2019-08-24T14:15:22Z",
      "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
      "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
      "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "alternativeStaffMember": false,
      "staffRequest": true,
      "clientCourseItemId": "string",
      "price": 0
    }
  ],
  "clientAppointmentSchedules": [
    {
      "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
      "serviceSchedules": [
        {
          "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
          "startTime": "2019-08-24T14:15:22Z",
          "endTime": "2019-08-24T14:15:22Z",
          "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
          "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
          "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "alternativeStaffMember": false,
          "staffRequest": true,
          "clientCourseItemId": "string",
          "price": 0
        }
      ]
    }
  ],
  "bookingId": "ab123",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

booking details

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|bookingStatus|string|false|none|none|
|clientId|string|true|none|The unique identifier of the client for which this booking applies.|
|note|string|false|none|The service/colour note to append for the client on the booking date. This is a write-only property|
|schedules|[[ServiceSchedule](#schemaserviceschedule)]|false|none|Deprecated - Use clientAppointmentSchedules instead. The list of services to schedule in one booking|
|clientAppointmentSchedules|[[ClientAppointmentSchedule](#schemaclientappointmentschedule)]|false|none|The list of appointment schedules per client|
|bookingId|string|false|read-only|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|bookingStatus|ACTIVE|
|bookingStatus|RESERVED|
|bookingStatus|CANCELED|

<h2 id="tocS_ClientAppointmentSchedule">ClientAppointmentSchedule</h2>
<!-- backwards compatibility -->
<a id="schemaclientappointmentschedule"></a>
<a id="schema_ClientAppointmentSchedule"></a>
<a id="tocSclientappointmentschedule"></a>
<a id="tocsclientappointmentschedule"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "serviceSchedules": [
    {
      "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
      "startTime": "2019-08-24T14:15:22Z",
      "endTime": "2019-08-24T14:15:22Z",
      "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
      "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
      "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "alternativeStaffMember": false,
      "staffRequest": true,
      "clientCourseItemId": "string",
      "price": 0
    }
  ]
}

```

List of the appointment schedules, grouped by client, for this appointment slot

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|false|none|The unique identifier of the client for which this service schedule applies. Only present if the request specified the client identifier as part of the service selections|
|serviceSchedules|[[ServiceSchedule](#schemaserviceschedule)]|false|none|Details of the schedule for the client's chosen set of services|

<h2 id="tocS_ServiceSchedule">ServiceSchedule</h2>
<!-- backwards compatibility -->
<a id="schemaserviceschedule"></a>
<a id="schema_ServiceSchedule"></a>
<a id="tocSserviceschedule"></a>
<a id="tocsserviceschedule"></a>

```json
{
  "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
  "startTime": "2019-08-24T14:15:22Z",
  "endTime": "2019-08-24T14:15:22Z",
  "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
  "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
  "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
  "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
  "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
  "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
  "alternativeStaffMember": false,
  "staffRequest": true,
  "clientCourseItemId": "string",
  "price": 0
}

```

Details of the schedule for the client's chosen set of services

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceId|string|true|none|The unique identifier for the service|
|startTime|string(date-time)|true|none|The time this service would start|
|endTime|string(date-time)|false|none|The time this service would end|
|appointmentId|string|false|none|The unique identifier of the appointment that this service is scheduled for.|
|staffId|string|true|none|The unique identifier of the staff member who would be performing the service|
|roomId|string|false|none|The unique identifier of the room where the service would be performed|
|machineId|string|false|none|The unique identifier of the machine which would be used to perform this service, if applicable for the service|
|branchServiceGroupId|string|false|none|The unique identifier of the group to which this service belongs. Applicable only if this service is part of a grouping of services for the purpose of a package or special offer|
|serviceGroupItemOptionId|string|false|none|The unique identifier of the option within the group to which this service belongs. Applicable only if this service is part of a grouping of services for the purpose of a package or special offer|
|alternativeStaffMember|boolean|false|none|Will only be set to true if a staff member was specified in the request to perform the service but a different staff member was specified in the staffId field of the response. This will happen if the preferred staff member is unable to perform the service but another suitable staff member is available|
|staffRequest|boolean|false|none|Set to true if a staff member was specified in the request to perform the service|
|clientCourseItemId|string|false|none|The unique identifier of the course item id. If this is passed with a booking request, the system will try to deduct the service unit from the remaining number of units in the course.|
|price|number|false|none|The price of the service. If this is passed with a booking request, it will override the system price. If not sent the price will be calculated automatically using the branches configuration|

<h2 id="tocS_BookingResponse">BookingResponse</h2>
<!-- backwards compatibility -->
<a id="schemabookingresponse"></a>
<a id="schema_BookingResponse"></a>
<a id="tocSbookingresponse"></a>
<a id="tocsbookingresponse"></a>

```json
{
  "bookingStatus": "ACTIVE",
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "note": "string",
  "schedules": [
    {
      "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
      "startTime": "2019-08-24T14:15:22Z",
      "endTime": "2019-08-24T14:15:22Z",
      "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
      "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
      "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
      "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
      "alternativeStaffMember": false,
      "staffRequest": true,
      "clientCourseItemId": "string",
      "price": 0
    }
  ],
  "clientAppointmentSchedules": [
    {
      "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
      "serviceSchedules": [
        {
          "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
          "startTime": "2019-08-24T14:15:22Z",
          "endTime": "2019-08-24T14:15:22Z",
          "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
          "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
          "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "alternativeStaffMember": false,
          "staffRequest": true,
          "clientCourseItemId": "string",
          "price": 0
        }
      ]
    }
  ],
  "bookingId": "ab123",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|bookingStatus|string|false|none|none|
|clientId|string|true|none|The unique identifier of the client for which this booking applies.|
|note|string|false|none|The service/colour note to append for the client on the booking date. This is a write-only property|
|schedules|[[ServiceSchedule](#schemaserviceschedule)]|false|none|Deprecated - Use clientAppointmentSchedules instead. The list of services to schedule in one booking|
|clientAppointmentSchedules|[[ClientAppointmentSchedule](#schemaclientappointmentschedule)]|false|none|The list of appointment schedules per client|
|bookingId|string|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|bookingStatus|ACTIVE|
|bookingStatus|RESERVED|
|bookingStatus|CANCELED|

<h2 id="tocS_AppendNoteRequest">AppendNoteRequest</h2>
<!-- backwards compatibility -->
<a id="schemaappendnoterequest"></a>
<a id="schema_AppendNoteRequest"></a>
<a id="tocSappendnoterequest"></a>
<a id="tocsappendnoterequest"></a>

```json
{
  "note": "test note"
}

```

note text

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|note|string|true|none|The appointment note to append|

<h2 id="tocS_BookingActivateRequest">BookingActivateRequest</h2>
<!-- backwards compatibility -->
<a id="schemabookingactivaterequest"></a>
<a id="schema_BookingActivateRequest"></a>
<a id="tocSbookingactivaterequest"></a>
<a id="tocsbookingactivaterequest"></a>

```json
{
  "depositAmount": 1.5
}

```

booking deposit

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|depositAmount|number|false|none|The deposit amount paid by the client to confirm the booking. Deposit can only be set when activating an already reserved booking. When creating a new booking with state ACTIVE deposit is set to 0 by default.|

<h2 id="tocS_AppointmentAvailabilityRequest">AppointmentAvailabilityRequest</h2>
<!-- backwards compatibility -->
<a id="schemaappointmentavailabilityrequest"></a>
<a id="schema_AppointmentAvailabilityRequest"></a>
<a id="tocSappointmentavailabilityrequest"></a>
<a id="tocsappointmentavailabilityrequest"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "startTime": "2019-08-24T14:15:22Z",
  "endTime": "2019-08-24T14:15:22Z",
  "clientServiceSelections": [
    {
      "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
      "serviceSelections": [
        {
          "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
          "branchServiceGroupId": "b6xtq-4iX7LJ2_cPQQYDTQ",
          "staffId": "G4iZa1VHaKCPcyv6Lt3BoA"
        }
      ]
    }
  ],
  "rescheduleBookingId": "b6xtq-4iX7LJ2_cPQQYDTQ",
  "isOnlineAvailability": true
}

```

Details of the required appointment

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|false|none|The unique client identifier|
|startTime|string(date-time)|true|none|The earliest time to consider an available appointment in ISO 8601 format|
|endTime|string(date-time)|true|none|The latest time to consider an available appointment in ISO 8601 format|
|clientServiceSelections|[[ClientServiceSelection](#schemaclientserviceselection)]|true|none|List of services, grouped by the client who selected those services, for which availability should be checked. Currently only service selections for a single client will be accepted|
|rescheduleBookingId|string|false|none|The id of an existing appointment, if the request is being made to find availability in order to reschedule that existing appointment|
|isOnlineAvailability|boolean|false|none|Fetch staff available online|

<h2 id="tocS_ClientServiceSelection">ClientServiceSelection</h2>
<!-- backwards compatibility -->
<a id="schemaclientserviceselection"></a>
<a id="schema_ClientServiceSelection"></a>
<a id="tocSclientserviceselection"></a>
<a id="tocsclientserviceselection"></a>

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "serviceSelections": [
    {
      "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
      "branchServiceGroupId": "b6xtq-4iX7LJ2_cPQQYDTQ",
      "staffId": "G4iZa1VHaKCPcyv6Lt3BoA"
    }
  ]
}

```

List of services, grouped by the client who selected those services, for which availability should be checked. Currently only service selections for a single client will be accepted

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|clientId|string|false|none|The unique identifier of the client for which these service selections apply, if the client is known|
|serviceSelections|[[ServiceSelection](#schemaserviceselection)]|true|none|The services selected by this client|

<h2 id="tocS_ServiceSelection">ServiceSelection</h2>
<!-- backwards compatibility -->
<a id="schemaserviceselection"></a>
<a id="schema_ServiceSelection"></a>
<a id="tocSserviceselection"></a>
<a id="tocsserviceselection"></a>

```json
{
  "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
  "branchServiceGroupId": "b6xtq-4iX7LJ2_cPQQYDTQ",
  "staffId": "G4iZa1VHaKCPcyv6Lt3BoA"
}

```

The services selected by this client

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceId|string|true|none|The unique identifier for the service|
|branchServiceGroupId|string|false|none|The unique identifier of the group to which this service belongs. Applicable only if this service is part of a grouping of services for the purpose of a package or special offer|
|staffId|string|false|none|The unique identifier of the staff member who has been selected to perform the service. Applicable only if there is a preference for a specific staff member to perform the service|

<h2 id="tocS_AppointmentAvailabilityResponse">AppointmentAvailabilityResponse</h2>
<!-- backwards compatibility -->
<a id="schemaappointmentavailabilityresponse"></a>
<a id="schema_AppointmentAvailabilityResponse"></a>
<a id="tocSappointmentavailabilityresponse"></a>
<a id="tocsappointmentavailabilityresponse"></a>

```json
{
  "data": [
    {
      "startTime": "2019-08-24T14:15:22Z",
      "clientSchedules": [
        {
          "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
          "serviceSchedules": [
            {
              "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
              "startTime": "2019-08-24T14:15:22Z",
              "endTime": "2019-08-24T14:15:22Z",
              "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
              "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
              "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
              "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
              "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
              "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
              "alternativeStaffMember": false,
              "staffRequest": true,
              "clientCourseItemId": "string",
              "price": 0
            }
          ]
        }
      ]
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|data|[[AvailableAppointment](#schemaavailableappointment)]|false|none|List of available appointment slots from which an appointment can chosen|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_AvailableAppointment">AvailableAppointment</h2>
<!-- backwards compatibility -->
<a id="schemaavailableappointment"></a>
<a id="schema_AvailableAppointment"></a>
<a id="tocSavailableappointment"></a>
<a id="tocsavailableappointment"></a>

```json
{
  "startTime": "2019-08-24T14:15:22Z",
  "clientSchedules": [
    {
      "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
      "serviceSchedules": [
        {
          "serviceId": "C-FYeVKIwfwL3av2WYcYjA",
          "startTime": "2019-08-24T14:15:22Z",
          "endTime": "2019-08-24T14:15:22Z",
          "appointmentId": "TZcha-e8oanJ2KXwSIYkuA",
          "staffId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "roomId": "G4iZa1VHaKCPcyv6Lt3BoA",
          "machineId": "cFoBTXLnUrYNf1uM8HfDcR",
          "branchServiceGroupId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "serviceGroupItemOptionId": "VsB-vaCGhhnKuOSONFWcHgH1UNXM21Qvb_bJPOAI5QI",
          "alternativeStaffMember": false,
          "staffRequest": true,
          "clientCourseItemId": "string",
          "price": 0
        }
      ]
    }
  ]
}

```

List of available appointment slots from which an appointment can chosen

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|startTime|string(date-time)|false|none|The start time of the appointment|
|clientSchedules|[[ClientAppointmentSchedule](#schemaclientappointmentschedule)]|false|none|List of the appointment schedules, grouped by client, for this appointment slot|

<h2 id="tocS_AppointmentNoteResponse">AppointmentNoteResponse</h2>
<!-- backwards compatibility -->
<a id="schemaappointmentnoteresponse"></a>
<a id="schema_AppointmentNoteResponse"></a>
<a id="tocSappointmentnoteresponse"></a>
<a id="tocsappointmentnoteresponse"></a>

```json
{
  "noteId": "ab123",
  "serviceNote": "note",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|noteId|string|false|read-only|none|
|serviceNote|string|true|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelAppointmentResponse">DataPagedModelAppointmentResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelappointmentresponse"></a>
<a id="schema_DataPagedModelAppointmentResponse"></a>
<a id="tocSdatapagedmodelappointmentresponse"></a>
<a id="tocsdatapagedmodelappointmentresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "appointmentId": "ab123",
      "version": 1,
      "appointmentDate": "2018-01-01",
      "startTime": "13:00:00",
      "endTime": "13:00:00",
      "price": 40,
      "staffId": "staffid",
      "roomId": "roomid",
      "machineId": "machineid",
      "confirmed": true,
      "createdAt": "2019-08-24T14:15:22Z",
      "updatedAt": "2019-08-24T14:15:22Z",
      "staffRequest": true,
      "preferredStaff": true,
      "clientId": "clientid",
      "serviceId": "serviceid",
      "serviceRewardId": "servicerewardid",
      "courseId": "courseId",
      "courseName": "courseName",
      "clientCourseId": "clientCourseId",
      "clientCourseItemId": "clientcourseitemid",
      "purchasingBranchId": "purchasingBranchId",
      "serviceGroupItemOptionId": "servicegroupitemoptionid",
      "serviceGroupId": "servicegroupid",
      "serviceName": "serviceName",
      "state": "BOOKED",
      "activationState": "ACTIVE",
      "waitingListDateTime": "2019-08-24T14:15:22Z",
      "depositAmount": 20,
      "depositDateTime": "2019-08-24T14:15:22Z",
      "bookingId": "bookingid",
      "source": "source",
      "groupBookingId": "groupbookingid",
      "deleted": true,
      "notes": "This is a note about the appointment",
      "internetServiceCategories": [
        {
          "id": "ab123",
          "name": "Cut & Style"
        }
      ],
      "branchId": "X9QpRsZ3bSvhJAaakg9TXQ",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[AppointmentResponse](#schemaappointmentresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_PageMetadata">PageMetadata</h2>
<!-- backwards compatibility -->
<a id="schemapagemetadata"></a>
<a id="schema_PageMetadata"></a>
<a id="tocSpagemetadata"></a>
<a id="tocspagemetadata"></a>

```json
{
  "size": 0,
  "totalElements": 0,
  "totalPages": 0,
  "number": 0
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|size|integer(int64)|false|none|none|
|totalElements|integer(int64)|false|none|none|
|totalPages|integer(int64)|false|none|none|
|number|integer(int64)|false|none|none|

<h2 id="tocS_DataPagedModelVoucherResponse">DataPagedModelVoucherResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelvoucherresponse"></a>
<a id="schema_DataPagedModelVoucherResponse"></a>
<a id="tocSdatapagedmodelvoucherresponse"></a>
<a id="tocsdatapagedmodelvoucherresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "serialNumber": "123456",
      "issueDate": "2019-08-24T14:15:22Z",
      "expiryDate": "2019-08-24T14:15:22Z",
      "clientId": "WwEaIb0m4bhJphVtm2VgIw",
      "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
      "originalBalance": 123.12,
      "notes": "Example note",
      "voucherId": "ab-123",
      "createdAt": "2019-08-24T14:15:22Z",
      "updatedAt": "2019-08-24T14:15:22Z",
      "remainingBalance": 123.45,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[VoucherResponse](#schemavoucherresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_DataPagedModelSupplementalPaymentType">DataPagedModelSupplementalPaymentType</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelsupplementalpaymenttype"></a>
<a id="schema_DataPagedModelSupplementalPaymentType"></a>
<a id="tocSdatapagedmodelsupplementalpaymenttype"></a>
<a id="tocsdatapagedmodelsupplementalpaymenttype"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "paymentTypeId": "mWkA6EjdLDyTGL7APWsPxw",
      "name": "Cash",
      "code": "AC",
      "archived": false,
      "builtIn": false,
      "banked": false,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[SupplementalPaymentType](#schemasupplementalpaymenttype)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_SupplementalPaymentType">SupplementalPaymentType</h2>
<!-- backwards compatibility -->
<a id="schemasupplementalpaymenttype"></a>
<a id="schema_SupplementalPaymentType"></a>
<a id="tocSsupplementalpaymenttype"></a>
<a id="tocssupplementalpaymenttype"></a>

```json
{
  "paymentTypeId": "mWkA6EjdLDyTGL7APWsPxw",
  "name": "Cash",
  "code": "AC",
  "archived": false,
  "builtIn": false,
  "banked": false,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|paymentTypeId|string|false|none|Unique id for the paymentType|
|name|string|false|none|The customTypeName given to the payment type.|
|code|string|false|none|Unique code for payment type|
|archived|boolean|false|none|Payment type is archived|
|builtIn|boolean|false|none|System built in payment type - CASH, CARD, ACCOUNT etc.|
|banked|boolean|false|none|Payment type is banked|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelClientCourseResponse">DataPagedModelClientCourseResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelclientcourseresponse"></a>
<a id="schema_DataPagedModelClientCourseResponse"></a>
<a id="tocSdatapagedmodelclientcourseresponse"></a>
<a id="tocsdatapagedmodelclientcourseresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "clientCourseId": "ab123",
      "archived": false,
      "purchaseDate": "2018-01-01",
      "expiryDate": "2018-01-01",
      "clientId": "ab123",
      "purchasingBranchId": "ab123",
      "courseId": "ab123",
      "courseName": "10 x Massage",
      "grossPrice": 100,
      "netPrice": 80,
      "clientCourseItems": [
        {
          "clientCourseItemId": "ab123",
          "courseItemId": "ab123",
          "serviceId": "ab123",
          "initialUnits": 10,
          "remainingUnits": 5,
          "grossPrice": 100,
          "netPrice": 80,
          "links": [
            {
              "rel": "string",
              "href": "string",
              "hreflang": "string",
              "media": "string",
              "title": "string",
              "type": "string",
              "deprecation": "string",
              "profile": "string",
              "name": "string"
            }
          ]
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ClientCourseResponse](#schemaclientcourseresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_DataPagedModelClientResponse">DataPagedModelClientResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelclientresponse"></a>
<a id="schema_DataPagedModelClientResponse"></a>
<a id="tocSdatapagedmodelclientresponse"></a>
<a id="tocsdatapagedmodelclientresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "linkedClientMobile": "871229345",
      "landLine": "35312345667",
      "email": "test@phorest.com",
      "address": {
        "streetAddress1": "string",
        "streetAddress2": "string",
        "city": "string",
        "state": "string",
        "postalCode": "string",
        "country": "string"
      },
      "birthDate": "2024-11-01",
      "clientSince": "2024-11-01T09:00:00Z",
      "gender": "MALE",
      "notes": "sample",
      "smsMarketingConsent": true,
      "emailMarketingConsent": true,
      "smsReminderConsent": true,
      "emailReminderConsent": true,
      "preferredStaffId": "SE-J0emUgQnya14mOGdQS",
      "externalId": "123456789",
      "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
      "archived": false,
      "banned": false,
      "clientCategoryIds": [
        "hAhxpPMKsDWX59Ir-LX_WQ",
        "Yj9wkv0RRVrfgX7YNvhEQw"
      ],
      "clientId": "ab123",
      "version": 1,
      "firstName": "John",
      "lastName": "Doe",
      "mobile": "871229345",
      "createdAt": "2024-11-01T09:00:00Z",
      "updatedAt": "2024-11-01T09:00:00Z",
      "photoUrl": "https://some-picture.com/photo.jpg",
      "creditAccount": {
        "outstandingBalance": 123.12,
        "creditDays": 5,
        "creditLimit": 502.32
      },
      "loyaltyCard": {
        "serial": "1424242",
        "points": 100
      },
      "mergedToClientId": "ab123",
      "deleted": false,
      "firstVisit": "2024-11-01",
      "lastVisit": "2024-11-01",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ClientResponse](#schemaclientresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_ClientServiceHistory">ClientServiceHistory</h2>
<!-- backwards compatibility -->
<a id="schemaclientservicehistory"></a>
<a id="schema_ClientServiceHistory"></a>
<a id="tocSclientservicehistory"></a>
<a id="tocsclientservicehistory"></a>

```json
{
  "branchId": "branch123",
  "clientId": "client123",
  "notes": "Some notes",
  "systemNotes": "Some system notes",
  "date": "2016-04-06",
  "bookingId": "onlineBooking123",
  "services": [
    {
      "appointmentId": "appointmentId123",
      "staffId": "staff123",
      "serviceId": "service123",
      "clientCourseItemId": "course123",
      "groupBookingId": "groupBooking123",
      "serviceCategoryId": "serviceCategory123",
      "serviceGroupId": "serviceGroup123",
      "serviceGroupItemOptionId": "serviceGroupItemOption123",
      "serviceRewardId": "serviceReward123",
      "time": "2019-08-24T14:15:22Z",
      "description": "Some description",
      "depositAmount": 12.12,
      "depositTime": "2019-08-24T14:15:22Z",
      "duration": 60,
      "discount": 12,
      "fee": 50,
      "originalPrice": 65,
      "waitingList": false,
      "checkedIn": true,
      "cancelled": true
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|branchId|string|false|none|none|
|clientId|string|false|none|none|
|notes|string|false|none|none|
|systemNotes|string|false|none|none|
|date|string(date)|false|none|none|
|bookingId|string|false|none|none|
|services|[[SingleServiceHistory](#schemasingleservicehistory)]|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelClientServiceHistory">DataPagedModelClientServiceHistory</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelclientservicehistory"></a>
<a id="schema_DataPagedModelClientServiceHistory"></a>
<a id="tocSdatapagedmodelclientservicehistory"></a>
<a id="tocsdatapagedmodelclientservicehistory"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "branchId": "branch123",
      "clientId": "client123",
      "notes": "Some notes",
      "systemNotes": "Some system notes",
      "date": "2016-04-06",
      "bookingId": "onlineBooking123",
      "services": [
        {
          "appointmentId": "appointmentId123",
          "staffId": "staff123",
          "serviceId": "service123",
          "clientCourseItemId": "course123",
          "groupBookingId": "groupBooking123",
          "serviceCategoryId": "serviceCategory123",
          "serviceGroupId": "serviceGroup123",
          "serviceGroupItemOptionId": "serviceGroupItemOption123",
          "serviceRewardId": "serviceReward123",
          "time": "2019-08-24T14:15:22Z",
          "description": "Some description",
          "depositAmount": 12.12,
          "depositTime": "2019-08-24T14:15:22Z",
          "duration": 60,
          "discount": 12,
          "fee": 50,
          "originalPrice": 65,
          "waitingList": false,
          "checkedIn": true,
          "cancelled": true
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ClientServiceHistory](#schemaclientservicehistory)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_SingleServiceHistory">SingleServiceHistory</h2>
<!-- backwards compatibility -->
<a id="schemasingleservicehistory"></a>
<a id="schema_SingleServiceHistory"></a>
<a id="tocSsingleservicehistory"></a>
<a id="tocssingleservicehistory"></a>

```json
{
  "appointmentId": "appointmentId123",
  "staffId": "staff123",
  "serviceId": "service123",
  "clientCourseItemId": "course123",
  "groupBookingId": "groupBooking123",
  "serviceCategoryId": "serviceCategory123",
  "serviceGroupId": "serviceGroup123",
  "serviceGroupItemOptionId": "serviceGroupItemOption123",
  "serviceRewardId": "serviceReward123",
  "time": "2019-08-24T14:15:22Z",
  "description": "Some description",
  "depositAmount": 12.12,
  "depositTime": "2019-08-24T14:15:22Z",
  "duration": 60,
  "discount": 12,
  "fee": 50,
  "originalPrice": 65,
  "waitingList": false,
  "checkedIn": true,
  "cancelled": true
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|appointmentId|string|false|none|none|
|staffId|string|false|none|none|
|serviceId|string|false|none|none|
|clientCourseItemId|string|false|none|none|
|groupBookingId|string|false|none|none|
|serviceCategoryId|string|false|none|none|
|serviceGroupId|string|false|none|none|
|serviceGroupItemOptionId|string|false|none|none|
|serviceRewardId|string|false|none|none|
|time|string(date-time)|false|none|none|
|description|string|false|none|none|
|depositAmount|number|false|none|none|
|depositTime|string(date-time)|false|none|none|
|duration|integer(int32)|false|none|in minutes|
|discount|number|false|none|none|
|fee|number|false|none|none|
|originalPrice|number|false|none|none|
|waitingList|boolean|false|none|none|
|checkedIn|boolean|false|none|none|
|cancelled|boolean|false|none|none|

<h2 id="tocS_ClientCategoryResponse">ClientCategoryResponse</h2>
<!-- backwards compatibility -->
<a id="schemaclientcategoryresponse"></a>
<a id="schema_ClientCategoryResponse"></a>
<a id="tocSclientcategoryresponse"></a>
<a id="tocsclientcategoryresponse"></a>

```json
{
  "categoryId": "ab123",
  "name": "Loyal Customer",
  "description": "Has made many visits",
  "archived": false,
  "discountOffers": false,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|categoryId|string|false|read-only|none|
|name|string|false|none|none|
|description|string|false|none|none|
|archived|boolean|false|none|none|
|discountOffers|boolean|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelClientCategoryResponse">DataPagedModelClientCategoryResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelclientcategoryresponse"></a>
<a id="schema_DataPagedModelClientCategoryResponse"></a>
<a id="tocSdatapagedmodelclientcategoryresponse"></a>
<a id="tocsdatapagedmodelclientcategoryresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "categoryId": "ab123",
      "name": "Loyal Customer",
      "description": "Has made many visits",
      "archived": false,
      "discountOffers": false,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ClientCategoryResponse](#schemaclientcategoryresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_BranchResponse">BranchResponse</h2>
<!-- backwards compatibility -->
<a id="schemabranchresponse"></a>
<a id="schema_BranchResponse"></a>
<a id="tocSbranchresponse"></a>
<a id="tocsbranchresponse"></a>

```json
{
  "branchId": "ab123",
  "name": "Wicklow Street",
  "timeZone": "Europe/London",
  "latitude": 53.200905,
  "longitude": -6.111074,
  "streetAddress1": "56",
  "streetAddress2": "Haughton Rd",
  "city": "London",
  "state": "County Durham",
  "postalCode": "DL1 1ST\"",
  "country": "United Kingdom",
  "currencyCode": "GBP",
  "accountId": 1234,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|branchId|string|false|read-only|none|
|name|string|false|none|none|
|timeZone|string|false|none|none|
|latitude|number|false|none|none|
|longitude|number|false|none|none|
|streetAddress1|string|false|none|none|
|streetAddress2|string|false|none|none|
|city|string|false|none|none|
|state|string|false|none|none|
|postalCode|string|false|none|none|
|country|string|false|none|none|
|currencyCode|string|false|none|none|
|accountId|integer(int64)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelBranchResponse">DataPagedModelBranchResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelbranchresponse"></a>
<a id="schema_DataPagedModelBranchResponse"></a>
<a id="tocSdatapagedmodelbranchresponse"></a>
<a id="tocsdatapagedmodelbranchresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "branchId": "ab123",
      "name": "Wicklow Street",
      "timeZone": "Europe/London",
      "latitude": 53.200905,
      "longitude": -6.111074,
      "streetAddress1": "56",
      "streetAddress2": "Haughton Rd",
      "city": "London",
      "state": "County Durham",
      "postalCode": "DL1 1ST\"",
      "country": "United Kingdom",
      "currencyCode": "GBP",
      "accountId": 1234,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[BranchResponse](#schemabranchresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_WorkTimeSlot">WorkTimeSlot</h2>
<!-- backwards compatibility -->
<a id="schemaworktimeslot"></a>
<a id="schema_WorkTimeSlot"></a>
<a id="tocSworktimeslot"></a>
<a id="tocsworktimeslot"></a>

```json
{
  "date": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "timeOffStartTime": "13:00:00",
  "timeOffEndTime": "13:00:00",
  "type": "NON_WORKING",
  "custom": "conference",
  "branchId": "branchid123",
  "workActivityId": "workActivityId123"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|date|string(date)|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|false|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|
|timeOffStartTime|[LocalTime](#schemalocaltime)|false|none|none|
|timeOffEndTime|[LocalTime](#schemalocaltime)|false|none|none|
|type|string|false|none|none|
|custom|string|false|none|none|
|branchId|string|false|none|none|
|workActivityId|string|false|none|none|

#### Enumerated Values

|Property|Value|
|---|---|
|type|WORKING|
|type|NON_WORKING|
|type|NOT_SPECIFIED|

<h2 id="tocS_WorkTimeTable">WorkTimeTable</h2>
<!-- backwards compatibility -->
<a id="schemaworktimetable"></a>
<a id="schema_WorkTimeTable"></a>
<a id="tocSworktimetable"></a>
<a id="tocsworktimetable"></a>

```json
{
  "staffId": "staffid",
  "branchId": "branchid",
  "timeSlots": [
    {
      "date": "2018-01-01",
      "startTime": "13:00:00",
      "endTime": "13:00:00",
      "timeOffStartTime": "13:00:00",
      "timeOffEndTime": "13:00:00",
      "type": "NON_WORKING",
      "custom": "conference",
      "branchId": "branchid123",
      "workActivityId": "workActivityId123"
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|staffId|string|false|none|none|
|branchId|string|false|none|none|
|timeSlots|[[WorkTimeSlot](#schemaworktimeslot)]|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_IntegratedPaymentTotal">IntegratedPaymentTotal</h2>
<!-- backwards compatibility -->
<a id="schemaintegratedpaymenttotal"></a>
<a id="schema_IntegratedPaymentTotal"></a>
<a id="tocSintegratedpaymenttotal"></a>
<a id="tocsintegratedpaymenttotal"></a>

```json
{
  "name": "string",
  "localizedName": "string",
  "amount": 0
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|name|string|false|none|none|
|localizedName|string|false|none|none|
|amount|number|false|none|none|

<h2 id="tocS_PaymentAmount">PaymentAmount</h2>
<!-- backwards compatibility -->
<a id="schemapaymentamount"></a>
<a id="schema_PaymentAmount"></a>
<a id="tocSpaymentamount"></a>
<a id="tocspaymentamount"></a>

```json
{
  "type": "CASH",
  "supplementalPaymentTypeRef": "http://example.com",
  "amount": 0
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|type|string|false|none|none|
|supplementalPaymentTypeRef|string(uri)|false|none|none|
|amount|number|false|none|none|

#### Enumerated Values

|Property|Value|
|---|---|
|type|CASH|
|type|CREDIT|
|type|DEBIT|
|type|PHOREST_PAY_CREDIT_CARD|
|type|PHOREST_PAY_DEBIT_CARD|
|type|CHEQUE|
|type|VOUCHER|
|type|ACCOUNT|
|type|MEMBERSHIP|
|type|APPOINTMENT_DEPOSIT|
|type|OTHER|

<h2 id="tocS_TillBalanceResponse">TillBalanceResponse</h2>
<!-- backwards compatibility -->
<a id="schematillbalanceresponse"></a>
<a id="schema_TillBalanceResponse"></a>
<a id="tocStillbalanceresponse"></a>
<a id="tocstillbalanceresponse"></a>

```json
{
  "balances": [
    {
      "type": "CASH",
      "supplementalPaymentTypeRef": "http://example.com",
      "amount": 0
    }
  ],
  "integratedPaymentsTotals": [
    {
      "name": "string",
      "localizedName": "string",
      "amount": 0
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|balances|[[PaymentAmount](#schemapaymentamount)]|false|none|none|
|integratedPaymentsTotals|[[IntegratedPaymentTotal](#schemaintegratedpaymenttotal)]|false|none|none|

<h2 id="tocS_DataPagedModelTaxRateResponse">DataPagedModelTaxRateResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodeltaxrateresponse"></a>
<a id="schema_DataPagedModelTaxRateResponse"></a>
<a id="tocSdatapagedmodeltaxrateresponse"></a>
<a id="tocsdatapagedmodeltaxrateresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "taxId": "mWkA6EjdLDyTGL7APWsPxw",
      "name": "VAT 12.5% rate",
      "rate": 12.35,
      "type": "SERVICE",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[TaxRateResponse](#schemataxrateresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_DataPagedModelStaff">DataPagedModelStaff</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelstaff"></a>
<a id="schema_DataPagedModelStaff"></a>
<a id="tocSdatapagedmodelstaff"></a>
<a id="tocsdatapagedmodelstaff"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "staffId": "staff123",
      "branchId": "SE-J0emUgQnya14mOGdQS",
      "staffCategoryId": "l7fizkAS1JA8TzMoO4iliA",
      "userId": "TyfizkAS1JA8TzMoO4iliA",
      "staffCategoryName": "Administrator",
      "firstName": "John",
      "lastName": "Doe",
      "birthDate": "2019-08-24",
      "startDate": "2019-08-24",
      "selfEmployed": false,
      "archived": false,
      "mobile": "01321312312",
      "email": "user@gmail.com",
      "gender": "female",
      "notes": "Same sample notes",
      "onlineProfile": "Online Profile Desc",
      "hideFromOnlineBookings": true,
      "hideFromAppointmentScreen": true,
      "imageUrl": "string",
      "disqualifiedServices": "serviceId",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[Staff](#schemastaff)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_Staff">Staff</h2>
<!-- backwards compatibility -->
<a id="schemastaff"></a>
<a id="schema_Staff"></a>
<a id="tocSstaff"></a>
<a id="tocsstaff"></a>

```json
{
  "staffId": "staff123",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "staffCategoryId": "l7fizkAS1JA8TzMoO4iliA",
  "userId": "TyfizkAS1JA8TzMoO4iliA",
  "staffCategoryName": "Administrator",
  "firstName": "John",
  "lastName": "Doe",
  "birthDate": "2019-08-24",
  "startDate": "2019-08-24",
  "selfEmployed": false,
  "archived": false,
  "mobile": "01321312312",
  "email": "user@gmail.com",
  "gender": "female",
  "notes": "Same sample notes",
  "onlineProfile": "Online Profile Desc",
  "hideFromOnlineBookings": true,
  "hideFromAppointmentScreen": true,
  "imageUrl": "string",
  "disqualifiedServices": "serviceId",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|staffId|string|false|none|none|
|branchId|string|false|read-only|none|
|staffCategoryId|string|false|none|none|
|userId|string|false|none|none|
|staffCategoryName|string|false|none|none|
|firstName|string|false|read-only|none|
|lastName|string|false|read-only|none|
|birthDate|string(date)|false|read-only|none|
|startDate|string(date)|false|read-only|none|
|selfEmployed|boolean|false|read-only|none|
|archived|boolean|false|read-only|none|
|mobile|string|false|read-only|none|
|email|string|false|read-only|none|
|gender|string|false|read-only|none|
|notes|string|false|read-only|none|
|onlineProfile|string|false|read-only|none|
|hideFromOnlineBookings|boolean|false|read-only|none|
|hideFromAppointmentScreen|boolean|false|read-only|none|
|imageUrl|string|false|read-only|none|
|disqualifiedServices|[string]|false|none|The list of disqualified serviceIds for a staff member|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelWorkTimeTable">DataPagedModelWorkTimeTable</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelworktimetable"></a>
<a id="schema_DataPagedModelWorkTimeTable"></a>
<a id="tocSdatapagedmodelworktimetable"></a>
<a id="tocsdatapagedmodelworktimetable"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "staffId": "staffid",
      "branchId": "branchid",
      "timeSlots": [
        {
          "date": "2018-01-01",
          "startTime": "13:00:00",
          "endTime": "13:00:00",
          "timeOffStartTime": "13:00:00",
          "timeOffEndTime": "13:00:00",
          "type": "NON_WORKING",
          "custom": "conference",
          "branchId": "branchid123",
          "workActivityId": "workActivityId123"
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[WorkTimeTable](#schemaworktimetable)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_DataPagedModelService">DataPagedModelService</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelservice"></a>
<a id="schema_DataPagedModelService"></a>
<a id="tocSdatapagedmodelservice"></a>
<a id="tocsdatapagedmodelservice"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "serviceId": "ab123",
      "version": 1,
      "archived": false,
      "categoryId": "category1",
      "duration": 20,
      "gapTime": 15,
      "name": "Blow dry",
      "price": 25.5,
      "disqualifiedStaff": [
        "staff1",
        "staff2"
      ],
      "machines": [
        "machine1",
        "machine2"
      ],
      "rooms": [
        "room1",
        "room2"
      ],
      "taxRates": [
        "taxRateRef",
        "taxRateRef2"
      ],
      "internetName": "online name",
      "staffCategories": {
        "prices": [
          {
            "id": "priceCategory1",
            "price": 55.1
          }
        ]
      },
      "userDurations": [
        {
          "userRef": "userID1",
          "duration": 60
        }
      ],
      "userGapTimes": [
        {
          "userRef": "userID1",
          "gapTime": 10
        }
      ],
      "department": "\"id\": \"department1\", \"name\": \"Department 1\"",
      "categoryName": "category name",
      "internetEnabled": false,
      "internetDescription": "service description",
      "internetServiceCategories": [
        {
          "id": "ab123",
          "name": "Cut & Style"
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[Service](#schemaservice)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_Department">Department</h2>
<!-- backwards compatibility -->
<a id="schemadepartment"></a>
<a id="schema_Department"></a>
<a id="tocSdepartment"></a>
<a id="tocsdepartment"></a>

```json
"\"id\": \"department1\", \"name\": \"Department 1\""

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|id|string|false|read-only|none|
|name|string|false|read-only|none|

<h2 id="tocS_PriceStaffCategory">PriceStaffCategory</h2>
<!-- backwards compatibility -->
<a id="schemapricestaffcategory"></a>
<a id="schema_PriceStaffCategory"></a>
<a id="tocSpricestaffcategory"></a>
<a id="tocspricestaffcategory"></a>

```json
{
  "id": "priceCategory1",
  "price": 55.1
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|id|string|false|none|none|
|price|number|false|none|none|

<h2 id="tocS_Service">Service</h2>
<!-- backwards compatibility -->
<a id="schemaservice"></a>
<a id="schema_Service"></a>
<a id="tocSservice"></a>
<a id="tocsservice"></a>

```json
{
  "serviceId": "ab123",
  "version": 1,
  "archived": false,
  "categoryId": "category1",
  "duration": 20,
  "gapTime": 15,
  "name": "Blow dry",
  "price": 25.5,
  "disqualifiedStaff": [
    "staff1",
    "staff2"
  ],
  "machines": [
    "machine1",
    "machine2"
  ],
  "rooms": [
    "room1",
    "room2"
  ],
  "taxRates": [
    "taxRateRef",
    "taxRateRef2"
  ],
  "internetName": "online name",
  "staffCategories": {
    "prices": [
      {
        "id": "priceCategory1",
        "price": 55.1
      }
    ]
  },
  "userDurations": [
    {
      "userRef": "userID1",
      "duration": 60
    }
  ],
  "userGapTimes": [
    {
      "userRef": "userID1",
      "gapTime": 10
    }
  ],
  "department": "\"id\": \"department1\", \"name\": \"Department 1\"",
  "categoryName": "category name",
  "internetEnabled": false,
  "internetDescription": "service description",
  "internetServiceCategories": [
    {
      "id": "ab123",
      "name": "Cut & Style"
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceId|string|false|read-only|none|
|version|integer(int64)|false|none|none|
|archived|boolean|false|none|none|
|categoryId|string|false|none|none|
|duration|integer(int32)|false|none|in minutes|
|gapTime|integer(int32)|false|none|in minutes|
|name|string|false|none|none|
|price|number|false|none|none|
|disqualifiedStaff|[string]|false|none|none|
|machines|[string]|false|none|none|
|rooms|[string]|false|none|none|
|taxRates|[string]|false|none|none|
|internetName|string|false|none|none|
|staffCategories|[StaffCategories](#schemastaffcategories)|false|none|none|
|userDurations|[[UserDuration](#schemauserduration)]|false|none|none|
|userGapTimes|[[UserGapTime](#schemausergaptime)]|false|none|none|
|department|[Department](#schemadepartment)|false|none|none|
|categoryName|string|false|none|none|
|internetEnabled|boolean|false|none|none|
|internetDescription|string|false|none|none|
|internetServiceCategories|[[InternetServiceCategory](#schemainternetservicecategory)]|false|none|Contains list of the ID and name of an internet service category that a service belongs to. This data is available only if <code>fetch_online_category</code> parameter is set to true|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_StaffCategories">StaffCategories</h2>
<!-- backwards compatibility -->
<a id="schemastaffcategories"></a>
<a id="schema_StaffCategories"></a>
<a id="tocSstaffcategories"></a>
<a id="tocsstaffcategories"></a>

```json
{
  "prices": [
    {
      "id": "priceCategory1",
      "price": 55.1
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|prices|[[PriceStaffCategory](#schemapricestaffcategory)]|false|none|none|

<h2 id="tocS_UserDuration">UserDuration</h2>
<!-- backwards compatibility -->
<a id="schemauserduration"></a>
<a id="schema_UserDuration"></a>
<a id="tocSuserduration"></a>
<a id="tocsuserduration"></a>

```json
{
  "userRef": "userID1",
  "duration": 60
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|userRef|string|false|none|none|
|duration|integer(int32)|false|none|in minutes|

<h2 id="tocS_UserGapTime">UserGapTime</h2>
<!-- backwards compatibility -->
<a id="schemausergaptime"></a>
<a id="schema_UserGapTime"></a>
<a id="tocSusergaptime"></a>
<a id="tocsusergaptime"></a>

```json
{
  "userRef": "userID1",
  "gapTime": 10
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|userRef|string|false|none|none|
|gapTime|integer(int32)|false|none|in minutes|

<h2 id="tocS_AvailablePeriod">AvailablePeriod</h2>
<!-- backwards compatibility -->
<a id="schemaavailableperiod"></a>
<a id="schema_AvailablePeriod"></a>
<a id="tocSavailableperiod"></a>
<a id="tocsavailableperiod"></a>

```json
{
  "everyDay": true,
  "day": "MO",
  "allDay": true,
  "startTime": "13:00:00",
  "endTime": "13:00:00"
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|everyDay|boolean|false|none|none|
|day|string|false|none|none|
|allDay|boolean|false|none|none|
|startTime|[LocalTime](#schemalocaltime)|false|none|none|
|endTime|[LocalTime](#schemalocaltime)|false|none|none|

<h2 id="tocS_DataPagedModelServiceGroupResponse">DataPagedModelServiceGroupResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelservicegroupresponse"></a>
<a id="schema_DataPagedModelServiceGroupResponse"></a>
<a id="tocSdatapagedmodelservicegroupresponse"></a>
<a id="tocsdatapagedmodelservicegroupresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "serviceGroupId": "ab123",
      "serviceGroupName": "Make-up and Hair bundle",
      "serviceGroupDescription": "Great deal to avail of",
      "categoryId": "category1",
      "availableOnline": true,
      "numberOfPeople": 1,
      "startDate": "2016-04-07",
      "endDate": "2016-04-08",
      "maxConcurrent": 1,
      "maxPerDay": 4,
      "excludedStaffIds": "staff1, staff2, staff3",
      "availablePeriods": [
        {
          "everyDay": true,
          "day": "MO",
          "allDay": true,
          "startTime": "13:00:00",
          "endTime": "13:00:00"
        }
      ],
      "serviceGroupItems": [
        {
          "serviceGroupItemOptions": [
            {
              "serviceId": "service1",
              "serviceGroupItemOptionId": "serviceGroupItem1",
              "price": 55.1,
              "priceStaffCategories": [
                {
                  "id": "priceCategory1",
                  "price": 55.1
                }
              ]
            }
          ]
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ServiceGroupResponse](#schemaservicegroupresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_ServiceGroupItem">ServiceGroupItem</h2>
<!-- backwards compatibility -->
<a id="schemaservicegroupitem"></a>
<a id="schema_ServiceGroupItem"></a>
<a id="tocSservicegroupitem"></a>
<a id="tocsservicegroupitem"></a>

```json
{
  "serviceGroupItemOptions": [
    {
      "serviceId": "service1",
      "serviceGroupItemOptionId": "serviceGroupItem1",
      "price": 55.1,
      "priceStaffCategories": [
        {
          "id": "priceCategory1",
          "price": 55.1
        }
      ]
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceGroupItemOptions|[[ServiceGroupItemOption](#schemaservicegroupitemoption)]|false|none|none|

<h2 id="tocS_ServiceGroupItemOption">ServiceGroupItemOption</h2>
<!-- backwards compatibility -->
<a id="schemaservicegroupitemoption"></a>
<a id="schema_ServiceGroupItemOption"></a>
<a id="tocSservicegroupitemoption"></a>
<a id="tocsservicegroupitemoption"></a>

```json
{
  "serviceId": "service1",
  "serviceGroupItemOptionId": "serviceGroupItem1",
  "price": 55.1,
  "priceStaffCategories": [
    {
      "id": "priceCategory1",
      "price": 55.1
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceId|string|false|none|none|
|serviceGroupItemOptionId|string|false|none|none|
|price|number|false|none|none|
|priceStaffCategories|[[PriceStaffCategory](#schemapricestaffcategory)]|false|none|none|

<h2 id="tocS_ServiceGroupResponse">ServiceGroupResponse</h2>
<!-- backwards compatibility -->
<a id="schemaservicegroupresponse"></a>
<a id="schema_ServiceGroupResponse"></a>
<a id="tocSservicegroupresponse"></a>
<a id="tocsservicegroupresponse"></a>

```json
{
  "serviceGroupId": "ab123",
  "serviceGroupName": "Make-up and Hair bundle",
  "serviceGroupDescription": "Great deal to avail of",
  "categoryId": "category1",
  "availableOnline": true,
  "numberOfPeople": 1,
  "startDate": "2016-04-07",
  "endDate": "2016-04-08",
  "maxConcurrent": 1,
  "maxPerDay": 4,
  "excludedStaffIds": "staff1, staff2, staff3",
  "availablePeriods": [
    {
      "everyDay": true,
      "day": "MO",
      "allDay": true,
      "startTime": "13:00:00",
      "endTime": "13:00:00"
    }
  ],
  "serviceGroupItems": [
    {
      "serviceGroupItemOptions": [
        {
          "serviceId": "service1",
          "serviceGroupItemOptionId": "serviceGroupItem1",
          "price": 55.1,
          "priceStaffCategories": [
            {
              "id": "priceCategory1",
              "price": 55.1
            }
          ]
        }
      ]
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|serviceGroupId|string|false|read-only|none|
|serviceGroupName|string|false|none|none|
|serviceGroupDescription|string|false|none|none|
|categoryId|string|false|none|none|
|availableOnline|boolean|false|none|none|
|numberOfPeople|integer(int32)|false|none|none|
|startDate|string(date)|false|none|none|
|endDate|string(date)|false|none|none|
|maxConcurrent|integer(int32)|false|none|none|
|maxPerDay|integer(int32)|false|none|none|
|excludedStaffIds|[string]|false|none|none|
|availablePeriods|[[AvailablePeriod](#schemaavailableperiod)]|false|none|none|
|serviceGroupItems|[[ServiceGroupItem](#schemaservicegroupitem)]|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelServiceCategoryResponse">DataPagedModelServiceCategoryResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelservicecategoryresponse"></a>
<a id="schema_DataPagedModelServiceCategoryResponse"></a>
<a id="tocSdatapagedmodelservicecategoryresponse"></a>
<a id="tocsdatapagedmodelservicecategoryresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "categoryId": "ab123",
      "name": "Make-up",
      "description": "Make-up category",
      "color": 105,
      "internetServiceCategories": [
        {
          "id": "ab123",
          "name": "Cut & Style"
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ServiceCategoryResponse](#schemaservicecategoryresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_ServiceCategoryResponse">ServiceCategoryResponse</h2>
<!-- backwards compatibility -->
<a id="schemaservicecategoryresponse"></a>
<a id="schema_ServiceCategoryResponse"></a>
<a id="tocSservicecategoryresponse"></a>
<a id="tocsservicecategoryresponse"></a>

```json
{
  "categoryId": "ab123",
  "name": "Make-up",
  "description": "Make-up category",
  "color": 105,
  "internetServiceCategories": [
    {
      "id": "ab123",
      "name": "Cut & Style"
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|categoryId|string|false|none|none|
|name|string|false|none|none|
|description|string|false|none|none|
|color|integer(int32)|false|none|none|
|internetServiceCategories|[[InternetServiceCategory](#schemainternetservicecategory)]|false|none|Contains list of the ID and name of an internet service category that a service belongs to.|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelSaleFee">DataPagedModelSaleFee</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelsalefee"></a>
<a id="schema_DataPagedModelSaleFee"></a>
<a id="tocSdatapagedmodelsalefee"></a>
<a id="tocsdatapagedmodelsalefee"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "saleFeeId": "eTC3QY5W3p_HmGHezKfxJw",
      "name": "Additional fee",
      "type": "PERCENT",
      "value": 7,
      "taxRateId": "eTC3QY5W3p_HmGHezKfxJw",
      "automatic": false,
      "servicesOnly": false,
      "archived": false,
      "active": true,
      "deleted": false,
      "createTime": "2025-06-10T11:33:38Z",
      "updateTime": "2025-05-26T14:32:08Z",
      "restrictedServiceIds": "serviceId",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[SaleFee](#schemasalefee)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_SaleFee">SaleFee</h2>
<!-- backwards compatibility -->
<a id="schemasalefee"></a>
<a id="schema_SaleFee"></a>
<a id="tocSsalefee"></a>
<a id="tocssalefee"></a>

```json
{
  "saleFeeId": "eTC3QY5W3p_HmGHezKfxJw",
  "name": "Additional fee",
  "type": "PERCENT",
  "value": 7,
  "taxRateId": "eTC3QY5W3p_HmGHezKfxJw",
  "automatic": false,
  "servicesOnly": false,
  "archived": false,
  "active": true,
  "deleted": false,
  "createTime": "2025-06-10T11:33:38Z",
  "updateTime": "2025-05-26T14:32:08Z",
  "restrictedServiceIds": "serviceId",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|saleFeeId|string|false|none|none|
|name|string|false|none|none|
|type|string|false|none|The type of fee. Can be either PERCENT or AMOUNT|
|value|number|false|none|none|
|taxRateId|string|false|none|none|
|automatic|boolean|false|none|Is the fee automatically applied to sales|
|servicesOnly|boolean|false|none|Does the fee only apply to services|
|archived|boolean|false|none|none|
|active|boolean|false|none|none|
|deleted|boolean|false|none|none|
|createTime|string(date-time)|false|read-only|none|
|updateTime|string(date-time)|false|read-only|none|
|restrictedServiceIds|[string]|false|none|List of service ids the sale fee does not apply to|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|type|PERCENT|
|type|AMOUNT|

<h2 id="tocS_Room">Room</h2>
<!-- backwards compatibility -->
<a id="schemaroom"></a>
<a id="schema_Room"></a>
<a id="tocSroom"></a>
<a id="tocsroom"></a>

```json
{
  "roomId": "ab-123",
  "name": "123456",
  "description": "The machine description",
  "color": 0,
  "capacity": 1,
  "capacityForGroup": true,
  "archived": false,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|roomId|string|true|read-only|none|
|name|string|false|none|none|
|description|string|false|none|none|
|color|integer(int32)|false|none|none|
|capacity|integer(int32)|false|none|none|
|capacityForGroup|boolean|false|none|none|
|archived|boolean|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelReviewResponse">DataPagedModelReviewResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelreviewresponse"></a>
<a id="schema_DataPagedModelReviewResponse"></a>
<a id="tocSdatapagedmodelreviewresponse"></a>
<a id="tocsdatapagedmodelreviewresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "reviewId": "r12434",
      "clientId": "ab123",
      "clientFirstName": "John",
      "clientLastName": "Doe",
      "reviewDate": "2017-01-19",
      "visitDate": "2020-10-23",
      "staffId": "xyz321",
      "staffFirstName": "Joe",
      "staffLastName": "Bloggs",
      "text": "Great Service",
      "rating": 5,
      "facebookReview": true,
      "twitterReview": false,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[ReviewResponse](#schemareviewresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_ReviewResponse">ReviewResponse</h2>
<!-- backwards compatibility -->
<a id="schemareviewresponse"></a>
<a id="schema_ReviewResponse"></a>
<a id="tocSreviewresponse"></a>
<a id="tocsreviewresponse"></a>

```json
{
  "reviewId": "r12434",
  "clientId": "ab123",
  "clientFirstName": "John",
  "clientLastName": "Doe",
  "reviewDate": "2017-01-19",
  "visitDate": "2020-10-23",
  "staffId": "xyz321",
  "staffFirstName": "Joe",
  "staffLastName": "Bloggs",
  "text": "Great Service",
  "rating": 5,
  "facebookReview": true,
  "twitterReview": false,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|reviewId|string|false|none|none|
|clientId|string|false|none|none|
|clientFirstName|string|false|none|none|
|clientLastName|string|false|none|none|
|reviewDate|string|false|none|none|
|visitDate|string|false|none|none|
|staffId|string|false|none|none|
|staffFirstName|string|false|none|none|
|staffLastName|string|false|none|none|
|text|string|false|none|none|
|rating|integer(int32)|false|none|none|
|facebookReview|boolean|false|none|none|
|twitterReview|boolean|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelProduct">DataPagedModelProduct</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelproduct"></a>
<a id="schema_DataPagedModelProduct"></a>
<a id="tocSdatapagedmodelproduct"></a>
<a id="tocsdatapagedmodelproduct"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "productId": "12323",
      "parentProductId": "12323",
      "name": "Gentle Foaming Cleanser Combination/Oily Skin",
      "brandId": "123",
      "brandName": "100% Pure",
      "categoryId": "123456",
      "categoryName": "2 Minute Root Touch-ups",
      "archived": false,
      "price": 30,
      "minQuantity": 1,
      "maxQuantity": 19,
      "type": "RETAIL, COLOUR, PROFESSIONAL",
      "barcode": "2313131312",
      "measurementQuantity": 8,
      "measurementUnit": "ml",
      "reorderCount": 10,
      "reorderCost": 20,
      "quantityInStock": -2,
      "code": "134",
      "createdAt": "2019-08-24T14:15:22Z",
      "updatedAt": "2019-08-24T14:15:22Z",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[Product](#schemaproduct)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_Product">Product</h2>
<!-- backwards compatibility -->
<a id="schemaproduct"></a>
<a id="schema_Product"></a>
<a id="tocSproduct"></a>
<a id="tocsproduct"></a>

```json
{
  "productId": "12323",
  "parentProductId": "12323",
  "name": "Gentle Foaming Cleanser Combination/Oily Skin",
  "brandId": "123",
  "brandName": "100% Pure",
  "categoryId": "123456",
  "categoryName": "2 Minute Root Touch-ups",
  "archived": false,
  "price": 30,
  "minQuantity": 1,
  "maxQuantity": 19,
  "type": "RETAIL, COLOUR, PROFESSIONAL",
  "barcode": "2313131312",
  "measurementQuantity": 8,
  "measurementUnit": "ml",
  "reorderCount": 10,
  "reorderCost": 20,
  "quantityInStock": -2,
  "code": "134",
  "createdAt": "2019-08-24T14:15:22Z",
  "updatedAt": "2019-08-24T14:15:22Z",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|productId|string|false|read-only|none|
|parentProductId|string|false|read-only|none|
|name|string|false|none|none|
|brandId|string|false|none|none|
|brandName|string|false|none|none|
|categoryId|string|false|none|none|
|categoryName|string|false|none|none|
|archived|boolean|false|none|none|
|price|number|false|none|none|
|minQuantity|number|false|none|none|
|maxQuantity|number|false|none|none|
|type|string|false|none|none|
|barcode|string|false|none|none|
|measurementQuantity|number|false|none|none|
|measurementUnit|string|false|none|none|
|reorderCount|integer(int32)|false|none|none|
|reorderCost|number|false|none|none|
|quantityInStock|number|false|none|none|
|code|string|false|none|none|
|createdAt|string(date-time)|false|none|none|
|updatedAt|string(date-time)|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_DataPagedModelMachine">DataPagedModelMachine</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelmachine"></a>
<a id="schema_DataPagedModelMachine"></a>
<a id="tocSdatapagedmodelmachine"></a>
<a id="tocsdatapagedmodelmachine"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "machineId": "ab-123",
      "name": "123456",
      "description": "The machine description",
      "color": 0,
      "archived": false,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[Machine](#schemamachine)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_Machine">Machine</h2>
<!-- backwards compatibility -->
<a id="schemamachine"></a>
<a id="schema_Machine"></a>
<a id="tocSmachine"></a>
<a id="tocsmachine"></a>

```json
{
  "machineId": "ab-123",
  "name": "123456",
  "description": "The machine description",
  "color": 0,
  "archived": false,
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|machineId|string|true|read-only|none|
|name|string|false|none|none|
|description|string|false|none|none|
|color|integer(int32)|false|none|none|
|archived|boolean|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_Course">Course</h2>
<!-- backwards compatibility -->
<a id="schemacourse"></a>
<a id="schema_Course"></a>
<a id="tocScourse"></a>
<a id="tocscourse"></a>

```json
{
  "courseId": "ab123",
  "courseName": "10 x Massage",
  "availableOnline": true,
  "archived": false,
  "multiBranchCourse": true,
  "minDaysBetweenSessions": 7,
  "maxDaysBetweenSessions": 30,
  "totalPrice": 100,
  "courseItems": [
    {
      "courseItemId": "ab123",
      "unitType": "SESSIONS, MINUTES",
      "totalUnits": 10,
      "totalPrice": 100,
      "serviceId": "service1",
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|courseId|string|false|read-only|none|
|courseName|string|false|none|none|
|availableOnline|boolean|false|none|none|
|archived|boolean|false|none|none|
|multiBranchCourse|boolean|false|none|none|
|minDaysBetweenSessions|integer(int32)|false|none|none|
|maxDaysBetweenSessions|integer(int32)|false|none|none|
|totalPrice|number|false|none|none|
|courseItems|[[CourseItem](#schemacourseitem)]|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

<h2 id="tocS_CourseItem">CourseItem</h2>
<!-- backwards compatibility -->
<a id="schemacourseitem"></a>
<a id="schema_CourseItem"></a>
<a id="tocScourseitem"></a>
<a id="tocscourseitem"></a>

```json
{
  "courseItemId": "ab123",
  "unitType": "SESSIONS, MINUTES",
  "totalUnits": 10,
  "totalPrice": 100,
  "serviceId": "service1",
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ]
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|courseItemId|string|false|read-only|none|
|unitType|string|false|none|none|
|totalUnits|integer(int32)|false|none|none|
|totalPrice|number|false|none|none|
|serviceId|string|false|none|none|
|links|[[Link](#schemalink)]|false|read-only|none|

#### Enumerated Values

|Property|Value|
|---|---|
|unitType|SESSIONS|
|unitType|MINUTES|

<h2 id="tocS_DataPagedModelCourse">DataPagedModelCourse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelcourse"></a>
<a id="schema_DataPagedModelCourse"></a>
<a id="tocSdatapagedmodelcourse"></a>
<a id="tocsdatapagedmodelcourse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "courseId": "ab123",
      "courseName": "10 x Massage",
      "availableOnline": true,
      "archived": false,
      "multiBranchCourse": true,
      "minDaysBetweenSessions": 7,
      "maxDaysBetweenSessions": 30,
      "totalPrice": 100,
      "courseItems": [
        {
          "courseItemId": "ab123",
          "unitType": "SESSIONS, MINUTES",
          "totalUnits": 10,
          "totalPrice": 100,
          "serviceId": "service1",
          "links": [
            {
              "rel": "string",
              "href": "string",
              "hreflang": "string",
              "media": "string",
              "title": "string",
              "type": "string",
              "deprecation": "string",
              "profile": "string",
              "name": "string"
            }
          ]
        }
      ],
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[Course](#schemacourse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|

<h2 id="tocS_DataPagedModelBreakResponse">DataPagedModelBreakResponse</h2>
<!-- backwards compatibility -->
<a id="schemadatapagedmodelbreakresponse"></a>
<a id="schema_DataPagedModelBreakResponse"></a>
<a id="tocSdatapagedmodelbreakresponse"></a>
<a id="tocsdatapagedmodelbreakresponse"></a>

```json
{
  "links": [
    {
      "rel": "string",
      "href": "string",
      "hreflang": "string",
      "media": "string",
      "title": "string",
      "type": "string",
      "deprecation": "string",
      "profile": "string",
      "name": "string"
    }
  ],
  "_embedded": [
    {
      "breakDate": "2018-01-01",
      "startTime": "13:00:00",
      "endTime": "13:00:00",
      "staffId": "staffid",
      "roomId": "roomid",
      "machineId": "machineid",
      "label": "lunch break",
      "paidBreak": true,
      "breakId": "ab123",
      "version": 1,
      "links": [
        {
          "rel": "string",
          "href": "string",
          "hreflang": "string",
          "media": "string",
          "title": "string",
          "type": "string",
          "deprecation": "string",
          "profile": "string",
          "name": "string"
        }
      ]
    }
  ],
  "page": {
    "size": 0,
    "totalElements": 0,
    "totalPages": 0,
    "number": 0
  }
}

```

### Properties

|Name|Type|Required|Restrictions|Description|
|---|---|---|---|---|
|links|[[Link](#schemalink)]|false|none|none|
|_embedded|[[BreakResponse](#schemabreakresponse)]|false|none|none|
|page|[PageMetadata](#schemapagemetadata)|false|none|none|