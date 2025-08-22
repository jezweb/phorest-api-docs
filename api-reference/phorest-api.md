---
title: Third Party API v1.18.0
language_tabs:
  - shell: Shell
  - javascript: JavaScript
  - python: Python
language_clients:
  - shell: ""
  - javascript: ""
  - python: ""
toc_footers: []
includes: []
search: true
highlight_theme: darkula
headingLevel: 2

---

<!-- Generator: Widdershins v4.0.1 -->

<h1 id="third-party-api">Third Party API v1.18.0</h1>

> Scroll down for code samples, example requests and responses. Select a language for code samples from the tabs above or the mobile navigation menu.

This API allow third parties to integrate with Phorest internal core services such as core, online-booking, planner, etc. Please, see the <a href="http://dev-changelog.s3-website-eu-west-1.amazonaws.com/?prefix=/third-party-api-server/" target="_blank">CHANGELOG</a> for further information on API updates.

Base URLs:

* <a href="http://api-gateway-eu.phorest.com/third-party-api-server">http://api-gateway-eu.phorest.com/third-party-api-server</a>

* <a href="http://api-gateway-us.phorest.com/third-party-api-server">http://api-gateway-us.phorest.com/third-party-api-server</a>

License: <a href="http://www.apache.org/licenses/LICENSE-2.0.html">Apache 2.0</a>

# Authentication

- HTTP Authentication, scheme: basic 

<h1 id="third-party-api-review">Review</h1>

Review Controller

## getReviewList

<a id="opIdgetReviewList"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/review`

*List reviews*

Get a list of reviews for the specified business id and branch id. List can be filtered by client id, client's first name or surname, staff member's first name or surname and date of review

<h3 id="getreviewlist-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|clientId|query|string|false|Client id to filter by|
|clientName|query|string|false|Client first name or surname to filter by|
|staffName|query|string|false|Staff member first name or surname to filter by|
|reviewDate|query|string|false|Date of review to filter by. yyyy-MM-dd|
|size|query|integer|false|number of review records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getreviewlist-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Reviews listed|[DataPagedModelReviewResponse](#schemadatapagedmodelreviewresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getReview

<a id="opIdgetReview"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review/{reviewId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review/{reviewId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/review/{reviewId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/review/{reviewId}`

*Retrieve a review*

Get a review for the specified business id, branch id and review id

<h3 id="getreview-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|reviewId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getreview-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified review retrieved|[ReviewResponse](#schemareviewresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or review with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-client-credit-account-transaction">Client Credit Account Transaction</h1>

Credit Account Transaction Controller

## createTransaction

<a id="opIdcreateTransaction"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/creditaccounttransaction \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "transactionAmount": 123.12,
  "staffId": "staffid"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/creditaccounttransaction',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/creditaccounttransaction', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/creditaccounttransaction`

*Create a client credit account transaction*

Create and return a client credit account transaction for the specified business id

> Body parameter

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "transactionAmount": 123.12,
  "staffId": "staffid"
}
```

<h3 id="createtransaction-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|body|body|[CreditAccountTransactionCreateRequest](#schemacreditaccounttransactioncreaterequest)|true|none|

> Example responses

> 201 Response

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

<h3 id="createtransaction-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Client credit account transaction created successfully|[CreditAccountTransactionResponse](#schemacreditaccounttransactionresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Client credit account transaction data is invalid, unable to create client credit account transaction|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while performing the operation|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-client">Client</h1>

Client Controller

## getClient

<a id="opIdgetClient"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/client/{clientId}`

*Retrieve a client*

Get a client for the specified business id and client id

<h3 id="getclient-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getclient-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified client retrieved|[ClientResponse](#schemaclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## updateClient

<a id="opIdupdateClient"></a>

> Code samples

```shell
# You can also use wget
curl -X PUT http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId} \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
  "firstVisit": "2024-11-01"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}',
{
  method: 'PUT',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.put('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}', headers = headers)

print(r.json())

```

`PUT /api/business/{businessId}/client/{clientId}`

*Update a client*

Update and return a client for the specified business id and client id

> Body parameter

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
  "firstVisit": "2024-11-01"
}
```

<h3 id="updateclient-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientId|path|string|true|none|
|body|body|[ClientUpdateRequest](#schemaclientupdaterequest)|true|none|

> Example responses

> 200 Response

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

> 500 Response

<h3 id="updateclient-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Client updated successfully|[ClientResponse](#schemaclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Client data is invalid, unable to update a client|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|409|[Conflict](https://tools.ietf.org/html/rfc7231#section-6.5.8)|Client has been updated since it was read|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getClients

<a id="opIdgetClients"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/client`

*List clients*

Get a list of clients for the specified business id. List can be filtered by email, phone, DateTime of update, first and last name, external id and possibility to include archived and deleted clients

<h3 id="getclients-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|email|query|string|false|client email address to filter by|
|phone|query|string|false|client mobile number to filter by|
|updatedAfter|query|string|false|updatedAfter date to filter clients updated after a set date. yyyy-MM-dd'T'HH:mm:ss.SSZ|
|updatedBefore|query|string|false|updatedBefore date to filter clients updated before a set date. yyyy-MM-dd'T'HH:mm:ss.SSZ|
|firstName|query|string|false|client first name to filter by. To search by exact match use John. To query by matching first letters use ~Jo% which will find both John and Joe|
|lastName|query|string|false|client last name to filter by. To search by exact match use Doe. To query by matching first letters use ~Do% which will find both Doe and Doran|
|externalId|query|string|false|client externalId to filter by|
|includeArchived|query|boolean|false|include archived clients in the list|
|includeDeleted|query|boolean|false|include deleted clients in the list|
|size|query|integer|false|number of client records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getclients-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Clients listed|[DataPagedModelClientResponse](#schemadatapagedmodelclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## createClient

<a id="opIdcreateClient"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "871229345"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/client`

*Create a client*

Create and return a client for the specified business id

> Body parameter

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
  "firstName": "John",
  "lastName": "Doe",
  "mobile": "871229345"
}
```

<h3 id="createclient-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|body|body|[ClientCreateRequest](#schemaclientcreaterequest)|true|none|

> Example responses

> 201 Response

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

> 500 Response

<h3 id="createclient-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Client created successfully|[ClientResponse](#schemaclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Client data is invalid, unable to create a client|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getClientServiceHistories

<a id="opIdgetClientServiceHistories"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}/service-history \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}/service-history',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/{clientId}/service-history', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/client/{clientId}/service-history`

*Retrieve client's service histories*

Get a list of client service histories for specified business id and client id

<h3 id="getclientservicehistories-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientId|path|string|true|none|
|size|query|integer|false|number of client service history records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getclientservicehistories-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Client's service histories listed|[DataPagedModelClientServiceHistory](#schemadatapagedmodelclientservicehistory)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getWalkInClient

<a id="opIdgetWalkInClient"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/walk-in \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/walk-in',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client/walk-in', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/client/walk-in`

*Retrieve walk-in client*

Get a walk-in client for the specified business id

<h3 id="getwalkinclient-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getwalkinclient-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|walk-in client retrieved|[ClientResponse](#schemaclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getClientBatch

<a id="opIdgetClientBatch"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client-batch?client_id=string \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client-batch?client_id=string',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/client-batch', params={
  'client_id': [
  "string"
]
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/client-batch`

*Retrieve a batch of clients*

Get a batch of clients for the specified client ids

<h3 id="getclientbatch-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|client_id|query|array[string]|true|list of client ids|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getclientbatch-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Batch of clients retrieved|[DataPagedModelClientResponse](#schemadatapagedmodelclientresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-clientcategory">ClientCategory</h1>

ClientCategory Controller

## getClientCategories

<a id="opIdgetClientCategories"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/category/client`

*List client categories*

Get a list of client categories for the specified business id. List can be filtered by name and possibility to include archived client categories as well as an option to list only archived client categories

<h3 id="getclientcategories-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|name|query|string|false|client category name to filter by|
|archivedOnly|query|boolean|false|include archived client categories in the list|
|size|query|integer|false|number of client category records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getclientcategories-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Client categories listed|[DataPagedModelClientCategoryResponse](#schemadatapagedmodelclientcategoryresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getClientCategory

<a id="opIdgetClientCategory"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client/{categoryId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client/{categoryId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/category/client/{categoryId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/category/client/{categoryId}`

*Retrieve a client category*

Get a client category for the specified business id and category id

<h3 id="getclientcategory-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|categoryId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getclientcategory-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified client category retrieved|[ClientCategoryResponse](#schemaclientcategoryresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client category with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-checkin">CheckIn</h1>

CheckIn Controller

## checkIn

<a id="opIdcheckIn"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/client/{clientId}/checkin \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/client/{clientId}/checkin',
{
  method: 'POST',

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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/client/{clientId}/checkin', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/client/{clientId}/checkin`

*Check in appointments*

Check in appointments for the specified business id, branch id and client id in the specified time range (defaults to today)

<h3 id="checkin-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|clientId|path|string|true|none|
|date|query|string(date)|false|none|

> Example responses

> 400 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="checkin-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointments checked in successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or client with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-tax">Tax</h1>

Tax Controller

## getTaxRates

<a id="opIdgetTaxRates"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/taxrate`

*List tax rates*

Get a list of tax rates for the specified business id and branch id

<h3 id="gettaxrates-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|size|query|integer|false|number of tax rate records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="gettaxrates-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Tax rates listed|[DataPagedModelTaxRateResponse](#schemadatapagedmodeltaxrateresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getTaxRate

<a id="opIdgetTaxRate"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate/{taxId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate/{taxId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/taxrate/{taxId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/taxrate/{taxId}`

*Retrieve a tax rate*

Get a tax rate for the specified business id, branch id and tax rate id

<h3 id="gettaxrate-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|taxId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="gettaxrate-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified tax rate retrieved|[TaxRateResponse](#schemataxrateresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or tax rate with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-stock">Stock</h1>

Stock Controller

## performStockAdjustment

<a id="opIdperformStockAdjustment"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/stock/adjustment \
  -H 'Content-Type: application/json' \
  -H 'Accept: */*'

```

```javascript
const inputBody = '{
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
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/stock/adjustment',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': '*/*'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/stock/adjustment', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/stock/adjustment`

*Adjust stock quantity*

Adjust stock quantity for the specified business id and branch id. Currently only stock increase and deduction are supported

> Body parameter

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

<h3 id="performstockadjustment-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[StockAdjustmentRequest](#schemastockadjustmentrequest)|true|none|

> Example responses

> 400 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="performstockadjustment-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|204|[No Content](https://tools.ietf.org/html/rfc7231#section-6.3.5)|Stock quantity adjusted successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-service-special-offer">Service Special Offer</h1>

Service Special Offer Controller

## getServices_1

<a id="opIdgetServices_1"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-special-offer \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-special-offer',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-special-offer', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/service-special-offer`

*List service special offers*

Get a list of service special offers for the specified business id and branch id. List can be filtered by service category id

<h3 id="getservices_1-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|category_id|query|string|false|service category id to filter by|
|size|query|integer|false|number of service special offers records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getservices_1-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Service special offers listed|[DataPagedModelServiceGroupResponse](#schemadatapagedmodelservicegroupresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-branch">Branch</h1>

Branch Controller

## getBranches

<a id="opIdgetBranches"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch`

*List branches*

Get a list of branches for the specified business id

<h3 id="getbranches-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|size|query|integer|false|number of branches to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getbranches-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Branches listed|[DataPagedModelBranchResponse](#schemadatapagedmodelbranchresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-break">Break</h1>

Break Controller

## getStaffBreak

<a id="opIdgetStaffBreak"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/break/{breakId}`

*Retrieve a break*

Get a break for the specified business id, branch id and break id

<h3 id="getstaffbreak-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|breakId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getstaffbreak-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified break retrieved|[BreakResponse](#schemabreakresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or break with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## updateBreak

<a id="opIdupdateBreak"></a>

> Code samples

```shell
# You can also use wget
curl -X PUT http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId} \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true,
  "breakId": "ab123",
  "version": 1
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}',
{
  method: 'PUT',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.put('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}', headers = headers)

print(r.json())

```

`PUT /api/business/{businessId}/branch/{branchId}/break/{breakId}`

*Update a break*

Update and return a break for the specified business id, branch id and break id

> Body parameter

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
  "version": 1
}
```

<h3 id="updatebreak-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|breakId|path|string|true|none|
|body|body|[BreakUpdateRequest](#schemabreakupdaterequest)|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="updatebreak-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Break updated successfully|[BreakResponse](#schemabreakresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or break with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|409|[Conflict](https://tools.ietf.org/html/rfc7231#section-6.5.8)|Break has been updated since it was read|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## deleteBreak

<a id="opIddeleteBreak"></a>

> Code samples

```shell
# You can also use wget
curl -X DELETE http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId} \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}',
{
  method: 'DELETE',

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

r = requests.delete('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break/{breakId}', headers = headers)

print(r.json())

```

`DELETE /api/business/{businessId}/branch/{branchId}/break/{breakId}`

*Delete a break*

Delete a break for the specified business id, branch id and break id

<h3 id="deletebreak-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|breakId|path|string|true|none|

> Example responses

> 400 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="deletebreak-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|204|[No Content](https://tools.ietf.org/html/rfc7231#section-6.3.5)|Break deleted successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or break with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getBreaks

<a id="opIdgetBreaks"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break?from_date=2018-01-01&to_date=2018-01-01 \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break?from_date=2018-01-01&to_date=2018-01-01',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break', params={
  'from_date': '2018-01-01',  'to_date': '2018-01-01'
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/break`

*List breaks*

Get a list of breaks for the specified business id and branch id, with a maximum one month date range. List can be filtered by date of break, staff id, room id and machine id

<h3 id="getbreaks-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|from_date|query|string(date)|true|from date to query from. yyyy-MM-dd|
|to_date|query|string(date)|true|to date (inclusive) to query to. yyyy-MM-dd|
|staff_id|query|string|false|staff id to filter by|
|room_id|query|string|false|room id to filter by|
|machine_id|query|string|false|machine id to filter by|
|size|query|integer|false|number of breaks to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getbreaks-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Breaks listed|[DataPagedModelBreakResponse](#schemadatapagedmodelbreakresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## createBreak

<a id="opIdcreateBreak"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/break', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/break`

*Create a break*

Create and return a break for the specified business id and branch id

> Body parameter

```json
{
  "breakDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "label": "lunch break",
  "paidBreak": true
}
```

<h3 id="createbreak-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[BreakCreateRequest](#schemabreakcreaterequest)|true|none|

> Example responses

> 201 Response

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

> 400 Response

<h3 id="createbreak-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Break created successfully|[BreakResponse](#schemabreakresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-branch-service">Branch Service</h1>

Branch Service Controller

## getServices

<a id="opIdgetServices"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/service`

*List branch services*

Get a list of branch services for the specified business id and branch id. List can be filtered by service category id, possibility to include archived branch services in the list and option to fetch online categories of branch services

<h3 id="getservices-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|category_id|query|string|false|service category id to filter by|
|includeArchived|query|boolean|false|include archived branch services in the list|
|fetch_online_category|query|boolean|false|include online categories of branch services|
|size|query|integer|false|number of branch service records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getservices-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Branch services listed|[DataPagedModelService](#schemadatapagedmodelservice)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with a given id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getService

<a id="opIdgetService"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service/{serviceId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service/{serviceId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service/{serviceId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/service/{serviceId}`

*Retrieve a branch service*

Get a branch service for the specified business id, branch id and branch service id. There is an option to fetch online categories of branch services

<h3 id="getservice-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|serviceId|path|string|true|none|
|fetch_online_category|query|boolean|false|include online categories of branch services|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getservice-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified branch service retrieved|[Service](#schemaservice)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Branch service with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-staff-worktimetable">Staff WorkTimeTable</h1>

Staff WorkTimeTable Controller

## getStaffWorkTimeTables

<a id="opIdgetStaffWorkTimeTables"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/worktimetable?from_date=2018-01-01&to_date=2018-01-01 \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/worktimetable?from_date=2018-01-01&to_date=2018-01-01',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/worktimetable', params={
  'from_date': '2018-01-01',  'to_date': '2018-01-01'
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/staff/worktimetable`

*List staff timetables*

Get a list of staff timetables for the specified business id and branch id, with a maximum one month date range. List can be filtered by date

<h3 id="getstaffworktimetables-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|from_date|query|string(date)|true|from date to query from. yyyy-MM-dd|
|to_date|query|string(date)|true|to date (inclusive) to query to. yyyy-MM-dd|
|activity_type|query|string|false|specifies a specific type of work activity to return|
|size|query|integer|false|number of staff timetables to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getstaffworktimetables-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Staff timetables listed|[DataPagedModelWorkTimeTable](#schemadatapagedmodelworktimetable)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-course">Course</h1>

Course Controller

## getCourses

<a id="opIdgetCourses"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/course \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/course',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/course', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/course`

*List courses*

Get a list of courses for the specified business id and branch id. There is a possibility to include archived courses

<h3 id="getcourses-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|includeArchived|query|boolean|false|include archived courses in the list|
|size|query|integer|false|number of course records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getcourses-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Courses listed|[DataPagedModelCourse](#schemadatapagedmodelcourse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-csv-export-job">CSV Export Job</h1>

CSV Export Job Controller

## createCsvExportJob

<a id="opIdcreateCsvExportJob"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "jobType": "TRANSACTIONS_CSV",
  "startFilter": "2019-08-24",
  "finishFilter": "2019-08-24",
  "filterExpression": "updated=<2018-01-31T23:59:59.999Z&updated=>2018-01-01T00:0:00.000Z"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/csvexportjob`

*Create a CSV export job*

Create and return a CSV export job for the specified business id and branch id

> Body parameter

```json
{
  "jobType": "TRANSACTIONS_CSV",
  "startFilter": "2019-08-24",
  "finishFilter": "2019-08-24",
  "filterExpression": "updated=<2018-01-31T23:59:59.999Z&updated=>2018-01-01T00:0:00.000Z"
}
```

<h3 id="createcsvexportjob-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[CsvExportJob](#schemacsvexportjob)|true|none|

> Example responses

> 201 Response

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

> 400 Response

<h3 id="createcsvexportjob-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|CSV export job created successfully|[CsvExportJob](#schemacsvexportjob)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getCsvExportJob

<a id="opIdgetCsvExportJob"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob/{jobId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob/{jobId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/csvexportjob/{jobId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/csvexportjob/{jobId}`

*Retrieve a CSV export job*

Get a CSV export job for the specified business id, branch id and job id

<h3 id="getcsvexportjob-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|jobId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getcsvexportjob-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified CSV export job retrieved|[CsvExportJob](#schemacsvexportjob)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or job with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-service-category">Service Category</h1>

Service Category Controller

## getServiceCategories

<a id="opIdgetServiceCategories"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-category \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-category',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/service-category', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/service-category`

*List service categories*

Get a list of service categories for the specified business id and branch id

<h3 id="getservicecategories-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|size|query|integer|false|number of service category records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getservicecategories-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Service categories listed|[DataPagedModelServiceCategoryResponse](#schemadatapagedmodelservicecategoryresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-purchase">Purchase</h1>

Purchase Controller

## createPurchase

<a id="opIdcreatePurchase"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/purchase \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
          "type": "SERVICE"
        }
      ],
      "voucher": {
        "expiryDate": "2019-08-24T14:15:22Z",
        "serialNumber": "123456",
        "voucherRef": "urn:x-memento:Voucher:123"
      }
    }
  ]
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/purchase',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/purchase', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/purchase`

*Create a purchase*

Create and return a purchase for the specified business id and branch id. Purchase can be for various items including appointments, products, courses and vouchers. 
            <br/>One thing to note is the rounding strategy employed when applying taxes and discounts. Tax and discounts are always rounded HALF UP up to the cent. This applies to all currencies. For example: 
            <br/>With VAT of 20% on $100 the tax is $16.6666... which is rounded to $16.67. 
            With a sales tax of 10.5% on $1 we get $0.105 which is rounded to $0.11. 10.4% would be rounded to $0.10.
            <br/>For salons where the price of goods / services are inclusive of tax, you should provide the gross amount as price for each purchase item. For example: 
            <br/>A purchase item whose net price is €100 with tax at 20%, should have its gross price of €120 specified as the item price in the request.
            <br/>For salons where the price of goods / services are exclusive of tax, you should provide the net amount as price for each purchase item. For example: 
            <br/>A purchase item whose net price is $100 with tax at 20%, should have its net price of $100 specified as the item price in the request. However, the total payment amount for the sale must be the gross amount. In this example, where a single item with a net price of $100 is purchased at a 20% tax rate, the total payment amount for the sale is $120.
            <br/><h2>Payment</h2>
            <p>
            If the request contains a larger payment amount than is needed to cover the total cost of items being purchased, we return the difference as change. Please note that overpayment is determined based on the tax rates currently assigned in Phorest to the items being purchased, and not on the tax rates specified in the API request.
            <br/>If the request contains a smaller payment amount than is needed to cover the total cost of items being purchased, we reject the purchase and return an error. Please note that underpayment is determined based on the tax rates currently assigned in Phorest to the items being purchased, and not on the tax rates specified in the API request.
            </p>
            <br/><h2>Credit Account Transaction</h2>
            <p>
            A purchase of for clients credit account transaction needs outstandingBalancePayment set to true.  With this request you'll also need a staffId and price.
            </p>
            <br/><h2>Voucher</h2>
            <p>
            System supports creating vouchers sales via <code>purchase</code> operation. If purchase item contains voucher data, it will be treated as a voucher purchase item. <br/>
            In that case, following rules will apply: 
                <ul>
                    <li>
                        <code>serial</code> <br/>
                        If voucher's serial number is not provided, system will generate it
                    </li>
                    <li>
                        <code>expiry date</code> <br/>
                        Expiry date must be in future.
                    </li>
                    <li>
                        <code>quantity</code> <br/>
                        Number of vouchers to be created depends on the <code>quantity</code> field.
                        Example: For <code>quantity=2</code> and <code>price=1.00</code>, System will generate 2 vouchers with balance 1.00.
                    </li>
                    <li>
                        <code>tax-voucher</code> <br/>
                        On the voucher sale, tax won't be calculated so the tax field is not required.
                    </li>
                </ul>
            </p>
            

> Body parameter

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
          "type": "SERVICE"
        }
      ],
      "voucher": {
        "expiryDate": "2019-08-24T14:15:22Z",
        "serialNumber": "123456",
        "voucherRef": "urn:x-memento:Voucher:123"
      }
    }
  ]
}
```

<h3 id="createpurchase-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[CreatePurchaseRequest](#schemacreatepurchaserequest)|true|none|

> Example responses

> 201 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

> 400 Response

<h3 id="createpurchase-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Purchase created successfully|[ErrorResponse](#schemaerrorresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-salefee">SaleFee</h1>

SaleFee Controller

## getSaleFeeList

<a id="opIdgetSaleFeeList"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/salefee`

*List sale fees*

Get a list of sale fees for the specified business id and branch id. There is an option to include archived sale fees in the list

<h3 id="getsalefeelist-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|fetch_archived|query|boolean|false|include archived sale fees in the list|
|size|query|integer|false|number of sale fee records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getsalefeelist-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Sale fees listed|[DataPagedModelSaleFee](#schemadatapagedmodelsalefee)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getSaleFee

<a id="opIdgetSaleFee"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee/{saleFeeId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee/{saleFeeId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee/{saleFeeId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/salefee/{saleFeeId}`

*Retrieve a sale fee*

Get a sale fee for the specified business id, branch id and sale fee id

<h3 id="getsalefee-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|saleFeeId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getsalefee-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified sale fee retrieved|[SaleFee](#schemasalefee)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or sale fee with the specified id don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getSaleFeeBatch

<a id="opIdgetSaleFeeBatch"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee-batch?salefee_id=string \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee-batch?salefee_id=string',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/salefee-batch', params={
  'salefee_id': [
  "string"
]
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/salefee-batch`

*Retrieve a batch of sale fees*

Get a batch of sale fees for the specified sale fee ids

<h3 id="getsalefeebatch-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|salefee_id|query|array[string]|true|list of sale fee ids|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getsalefeebatch-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Batch of sale fees retrieved|[DataPagedModelSaleFee](#schemadatapagedmodelsalefee)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-voucher">Voucher</h1>

Voucher Controller

## getVoucher

<a id="opIdgetVoucher"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/voucher/{voucherId}`

*Retrieve a voucher*

Get a voucher for the specified business id and voucher id

<h3 id="getvoucher-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|voucherId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getvoucher-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified voucher retrieved|[VoucherResponse](#schemavoucherresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or voucher with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## updateVoucherBalance

<a id="opIdupdateVoucherBalance"></a>

> Code samples

```shell
# You can also use wget
curl -X PUT http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId} \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "remainingBalance": 123.45
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId}',
{
  method: 'PUT',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.put('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher/{voucherId}', headers = headers)

print(r.json())

```

`PUT /api/business/{businessId}/voucher/{voucherId}`

*Update a voucher*

Update and return a voucher for the specified business id and voucher id. Currently only voucher's remaining balance is updatable

> Body parameter

```json
{
  "remainingBalance": 123.45
}
```

<h3 id="updatevoucherbalance-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|voucherId|path|string|true|none|
|body|body|[VoucherUpdateRequest](#schemavoucherupdaterequest)|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="updatevoucherbalance-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Voucher updated successfully|[VoucherResponse](#schemavoucherresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or voucher with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getVouchers

<a id="opIdgetVouchers"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/voucher`

*List vouchers*

Get a list of vouchers for the specified business id. List can be filtered by client id, serial number, DateTime of update and possibility to include used vouchers

<h3 id="getvouchers-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientId|query|string|false|client id to filter by|
|serialNumber|query|string|false|serial number to filter by|
|includeUsed|query|boolean|false|include used vouchers in the list|
|updated_from|query|string|false|date-time from which the vouchers has been updated onwards|
|updated_to|query|string|false|date-time to which the vouchers has been updated backwards|
|size|query|integer|false|number of voucher records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getvouchers-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Vouchers listed|[DataPagedModelVoucherResponse](#schemadatapagedmodelvoucherresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## createVoucher

<a id="opIdcreateVoucher"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "serialNumber": "123456",
  "issueDate": "2019-08-24T14:15:22Z",
  "expiryDate": "2019-08-24T14:15:22Z",
  "clientId": "WwEaIb0m4bhJphVtm2VgIw",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "originalBalance": 123.12,
  "notes": "Example note"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/voucher', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/voucher`

*Create a voucher*

Create and return a voucher for the specified business id

> Body parameter

```json
{
  "serialNumber": "123456",
  "issueDate": "2019-08-24T14:15:22Z",
  "expiryDate": "2019-08-24T14:15:22Z",
  "clientId": "WwEaIb0m4bhJphVtm2VgIw",
  "creatingBranchId": "SE-J0emUgQnya14mOGdQS",
  "originalBalance": 123.12,
  "notes": "Example note"
}
```

<h3 id="createvoucher-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|body|body|[VoucherCreateRequest](#schemavouchercreaterequest)|true|none|

> Example responses

> 201 Response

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

> 400 Response

<h3 id="createvoucher-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Voucher created successfully|[VoucherResponse](#schemavoucherresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|412|[Precondition Failed](https://tools.ietf.org/html/rfc7232#section-4.2)|Voucher with the specified serial number already exists|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-service-package">Service Package</h1>

Service Package Controller

## getServicePackages

<a id="opIdgetServicePackages"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/package \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/package',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/package', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/package`

*List service packages*

Get a list of service packages for the specified business id and branch id. List can be filtered by service category id

<h3 id="getservicepackages-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|category_id|query|string|false|service category id to filter by|
|size|query|integer|false|number of service packages records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getservicepackages-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Service packages listed|[DataPagedModelServiceGroupResponse](#schemadatapagedmodelservicegroupresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-booking">Booking</h1>

Booking Controller

## createBooking

<a id="opIdcreateBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
  ]
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking`

*Create a booking*

Create and return a booking with appointments for specified services

> Body parameter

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
  ]
}
```

<h3 id="createbooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|force_selected_time|query|boolean|false|force a booking to be created at the selected time|
|body|body|[BookingCreateRequest](#schemabookingcreaterequest)|true|none|

> Example responses

> 201 Response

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

<h3 id="createbooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Booking created successfully|[BookingResponse](#schemabookingresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking data is invalid, unable to create a booking|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to create a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## cancelBooking

<a id="opIdcancelBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel',
{
  method: 'POST',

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
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel`

*Cancel a booking*

Cancel an activated booking

<h3 id="cancelbooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="cancelbooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking cancelled successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Either the booking is already cancelled, or it is too late to cancel as per cancellation policy|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or booking with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to cancel a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## appendNoteToBooking

<a id="opIdappendNoteToBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "note": "test note"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote`

*Create a note for the booking*

Create a note for the booking

> Body parameter

```json
{
  "note": "test note"
}
```

<h3 id="appendnotetobooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|
|body|body|[AppendNoteRequest](#schemaappendnoterequest)|true|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="appendnotetobooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking note created successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking note data is invalid, unable to create a booking note|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or booking with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to create a note|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## activateBooking

<a id="opIdactivateBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "depositAmount": 1.5
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate`

*Activate a booking*

Activate a reserved booking with optional deposit amount provided

> Body parameter

```json
{
  "depositAmount": 1.5
}
```

<h3 id="activatebooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|
|body|body|[BookingActivateRequest](#schemabookingactivaterequest)|false|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="activatebooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking activated successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking data is invalid, unable to activate a booking|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to activate a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-paymenttype">PaymentType</h1>

PaymentType Controller

## getSupplementalPaymentTypes

<a id="opIdgetSupplementalPaymentTypes"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/paymenttype`

*List payment types*

Get a list of payment types for the specified business id

<h3 id="getsupplementalpaymenttypes-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|size|query|integer|false|number of payment type records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getsupplementalpaymenttypes-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Payment types listed|[DataPagedModelSupplementalPaymentType](#schemadatapagedmodelsupplementalpaymenttype)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getSupplementalPaymentType

<a id="opIdgetSupplementalPaymentType"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype/{paymentTypeId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype/{paymentTypeId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/paymenttype/{paymentTypeId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/paymenttype/{paymentTypeId}`

*Retrieve a payment type*

Get a payment type for the specified business id and payment type id.

<h3 id="getsupplementalpaymenttype-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|paymentTypeId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getsupplementalpaymenttype-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified payment type retrieved|[SupplementalPaymentType](#schemasupplementalpaymenttype)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or payment type with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-loyalty-points">Loyalty Points</h1>

Loyalty Points Controller

## changeLoyaltyPoints

<a id="opIdchangeLoyaltyPoints"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/loyaltypoints \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "pointsChange": 10,
  "operationType": "DEDUCT"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/loyaltypoints',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/loyaltypoints', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/loyaltypoints`

*Update loyalty points balance*

Update loyalty points for the specified business id

> Body parameter

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "pointsChange": 10,
  "operationType": "DEDUCT"
}
```

<h3 id="changeloyaltypoints-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|body|body|[LoyaltyPointsRequest](#schemaloyaltypointsrequest)|true|none|

> Example responses

> 200 Response

```json
{
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "branchId": "SE-J0emUgQnya14mOGdQS",
  "description": "Paid into client account",
  "pointsChange": 10,
  "date": "2025-04-30T17:15:38Z"
}
```

<h3 id="changeloyaltypoints-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Loyalty points updated successfully|[LoyaltyPointsResponse](#schemaloyaltypointsresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Loyalty Points data is invalid, unable to update loyalty points|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while performing the operation|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-branch-worktimetable">Branch WorkTimeTable</h1>

Branch WorkTimeTable Controller

## getBranchWorkTimeTable

<a id="opIdgetBranchWorkTimeTable"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/worktimetable?from_date=2018-01-01&to_date=2018-01-01 \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/worktimetable?from_date=2018-01-01&to_date=2018-01-01',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/worktimetable', params={
  'from_date': '2018-01-01',  'to_date': '2018-01-01'
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/worktimetable`

*Retrieve a branch timetable*

Get a branch timetable for the specified business id and branch id, with a maximum one month date range. Start and end date must be provided

<h3 id="getbranchworktimetable-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|from_date|query|string(date)|true|from date to query from. yyyy-MM-dd|
|to_date|query|string(date)|true|to date (inclusive) to query to. yyyy-MM-dd|
|activity_type|query|string|false|specifies a specific type of work activity to return|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getbranchworktimetable-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified timetable retrieved|[WorkTimeTable](#schemaworktimetable)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-machine">Machine</h1>

Machine Controller

## getMachines

<a id="opIdgetMachines"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/machine`

*Get a list of machines for the specified business id and branch id. List can be filtered by DateTime of update with a possibility to include archived machines*

List machines

<h3 id="getmachines-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|include_archived|query|boolean|false|include archived machines in the list|
|updated_from|query|string|false|date-time from which the machines have been updated onwards|
|updated_to|query|string|false|date-time to which the machines has been updated backwards|
|size|query|integer|false|number of machines to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getmachines-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Machines listed|[DataPagedModelMachine](#schemadatapagedmodelmachine)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getMachine

<a id="opIdgetMachine"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine/{machineId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine/{machineId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/machine/{machineId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/machine/{machineId}`

*Get a machine for the specified business id, branch id and machine id*

Retrieve a machine

<h3 id="getmachine-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|machineId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getmachine-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified machine retrieved|[Machine](#schemamachine)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or machine with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-product">Product</h1>

Product Controller

## getProducts

<a id="opIdgetProducts"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/product \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/product',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/product', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/product`

*List products*

Get a list of products for the specified business id and branch id. List can be filtered by product type, DateTime of update, name and barcode and possibility to include archived products in the list or only to list archived, low in stock or out of stock products

<h3 id="getproducts-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|productType|query|string|false|type of product to filter by|
|searchQuery|query|string|false|query to search for a product by name or barcode|
|archivedOnly|query|boolean|false|list only archived products|
|outOfStock|query|boolean|false|list only out of stock products|
|lowStock|query|boolean|false|list only low in stock products|
|includeArchived|query|boolean|false|include archived products in the list|
|updated_from|query|string|false|date-time from which the products has been updated onwards|
|updated_to|query|string|false|date-time to which the products has been updated backwards|
|size|query|integer|false|number of products records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getproducts-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Products listed|[DataPagedModelProduct](#schemadatapagedmodelproduct)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-staff">Staff</h1>

Staff Controller

## getStaffList

<a id="opIdgetStaffList"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/staff`

*List staffs*

Get a list of staffs for the specified business id and branch id. There is an option to include archived staffs in the list

<h3 id="getstafflist-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|updatedAfter|query|string|false|updatedAfter date to filter staff updated after a set date. yyyy-MM-dd'T'HH:mm:ss.SSZ|
|updatedBefore|query|string|false|updatedBefore date to filter staff updated before a set date. yyyy-MM-dd'T'HH:mm:ss.SSZ|
|fetch_archived|query|boolean|false|include archived staffs in the list|
|size|query|integer|false|number of staff records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getstafflist-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Staffs listed|[DataPagedModelStaff](#schemadatapagedmodelstaff)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getStaff

<a id="opIdgetStaff"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/{staffId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/{staffId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff/{staffId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/staff/{staffId}`

*Retrieve a staff*

Get a staff member for the specified business id, branch id and staff id

<h3 id="getstaff-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|staffId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getstaff-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified staff retrieved|[Staff](#schemastaff)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or staff with the specified id don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getStaffBatch

<a id="opIdgetStaffBatch"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff-batch?staff_id=string \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff-batch?staff_id=string',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/staff-batch', params={
  'staff_id': [
  "string"
]
}, headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/staff-batch`

*Retrieve a batch of staffs*

Get a batch of staff members for the specified staff ids

<h3 id="getstaffbatch-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|staff_id|query|array[string]|true|list of staff ids|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getstaffbatch-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Batch of staffs retrieved|[DataPagedModelStaff](#schemadatapagedmodelstaff)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-appointment">Appointment</h1>

Appointment Controller

## updateAppointment

<a id="opIdupdateAppointment"></a>

> Code samples

```shell
# You can also use wget
curl -X PUT http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId} \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "appointmentId": "ab123",
  "version": 1,
  "appointmentDate": "2018-01-01",
  "startTime": "13:00:00",
  "endTime": "13:00:00",
  "price": 40,
  "staffId": "staffid",
  "roomId": "roomid",
  "machineId": "machineid",
  "confirmed": true
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}',
{
  method: 'PUT',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.put('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}', headers = headers)

print(r.json())

```

`PUT /api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}`

*Update an appointment*

Update and return an appointment for the specified business id, branch id and appointment id

> Body parameter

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
  "confirmed": true
}
```

<h3 id="updateappointment-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|appointmentId|path|string|true|none|
|force_selected_time|query|boolean|false|force an appointment to be moved at selected time|
|body|body|[AppointmentUpdateRequest](#schemaappointmentupdaterequest)|true|none|

> Example responses

> 200 Response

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

> 500 Response

<h3 id="updateappointment-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointment updated successfully|[AppointmentResponse](#schemaappointmentresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Appointment data is invalid, unable to update an appointment|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Appointment with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|409|[Conflict](https://tools.ietf.org/html/rfc7231#section-6.5.8)|Appointment has been updated since it was read|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## notes

<a id="opIdnotes"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/note \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "serviceNote": "note"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/note',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/note', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/note`

*Update an appointment note*

Update and return an appointment note

> Body parameter

```json
{
  "serviceNote": "note"
}
```

<h3 id="notes-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|appointmentId|path|string|true|none|
|body|body|[AppointmentNoteResponse](#schemaappointmentnoteresponse)|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="notes-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointment note updated successfully|[AppointmentNoteResponse](#schemaappointmentnoteresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Appointment with specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## checkIn_1

<a id="opIdcheckIn_1"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/checkin \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/checkin',
{
  method: 'POST',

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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/checkin', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/appointment/{appointmentId}/checkin`

*Check in an appointment*

Check in the selected appointment

<h3 id="checkin_1-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|appointmentId|path|string|true|none|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="checkin_1-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointment checked in successfully|[DataPagedModelAppointmentResponse](#schemadatapagedmodelappointmentresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or appointment with given ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## confirmAppointments

<a id="opIdconfirmAppointments"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/confirm?client_id=client123 \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/confirm?client_id=client123',
{
  method: 'POST',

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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/confirm', params={
  'client_id': 'client123'
}, headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/appointment/confirm`

*Confirm appointments*

Confirm appointments for the specified client id on a specified date

<h3 id="confirmappointments-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|client_id|query|string|true|client id for which appointments should be confirmed|
|date|query|string(date)|false|date of the appointments. yyyy-MM-dd|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="confirmappointments-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointments confirmed successfully|[DataPagedModelAppointmentResponse](#schemadatapagedmodelappointmentresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with given ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## cancelAppointments

<a id="opIdcancelAppointments"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/cancel?appointment_id=appointmentId1%2CappointmentId2 \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/cancel?appointment_id=appointmentId1%2CappointmentId2',
{
  method: 'POST',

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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment/cancel', params={
  'appointment_id': 'appointmentId1,appointmentId2'
}, headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/appointment/cancel`

*Cancel appointments*

Cancel appointments by list of ids

<h3 id="cancelappointments-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|appointment_id|query|array[string]|true|list of appointment ids|

> Example responses

> 400 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="cancelappointments-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointments cancelled successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or appointment with given ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getAppointments

<a id="opIdgetAppointments"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointment', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/appointment`

*List appointments*

Get a list of appointments for the specified business id and branch id, with a maximum one month date range. List can be filtered by date of appointment, DateTime of update, staff id, room id, machine id or client id with possibility to include canceled, deleted or archived appointments and option to fetch online categories and notes of appointments

<h3 id="getappointments-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|from_date|query|string(date)|false|from date to query from. yyyy-MM-dd|
|to_date|query|string(date)|false|to date (inclusive) to query to. yyyy-MM-dd|
|staff_id|query|string|false|staff id to filter by|
|room_id|query|string|false|room id to filter by|
|machine_id|query|string|false|machine id to filter by|
|client_id|query|string|false|client id to filter by|
|fetch_canceled|query|boolean|false|include canceled appointments in the list|
|fetch_deleted|query|boolean|false|include deleted appointments in the list|
|fetch_archived|query|boolean|false|include archived appointments in the list|
|updated_from|query|string|false|date-time from which the appointments has been updated onwards|
|updated_to|query|string|false|date-time to which the appointments has been updated backwards|
|fetch_online_category|query|boolean|false|include online categories of appointments|
|fetch_notes|query|boolean|false|include notes of appointments|
|group_booking_id|query|string|false|group booking id to filter by|
|size|query|integer|false|number of appointments to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getappointments-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointments listed|[DataPagedModelAppointmentResponse](#schemadatapagedmodelappointmentresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-room">Room</h1>

Room Controller

## getRooms

<a id="opIdgetRooms"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/room`

*List rooms*

Get a list of rooms for the specified business id and branch id. List can be filtered by DateTime of update with a possibility to include archived rooms

<h3 id="getrooms-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|include_archived|query|boolean|false|include archived rooms in the list|
|updated_from|query|string|false|date-time from which the rooms have been updated onwards|
|updated_to|query|string|false|date-time to which the rooms has been updated backwards|
|size|query|integer|false|number of rooms to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getrooms-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Rooms listed|[Room](#schemaroom)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getRoom

<a id="opIdgetRoom"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room/{roomId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room/{roomId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/room/{roomId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/branch/{branchId}/room/{roomId}`

*Retrieve a room*

Get a room for the specified business id, branch id and room id

<h3 id="getroom-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|roomId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getroom-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified room retrieved|[Room](#schemaroom)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or room with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-appointment-availability">Appointment Availability</h1>

Appointment Availability Controller

## checkAppointmentAvailability

<a id="opIdcheckAppointmentAvailability"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointments/availability \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointments/availability',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/appointments/availability', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/appointments/availability`

*List appointment availabilities*

Get a list of available appointment times for the specified business id and branch id, within the specified date range for the specified services

> Body parameter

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

<h3 id="checkappointmentavailability-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[AppointmentAvailabilityRequest](#schemaappointmentavailabilityrequest)|true|none|

> Example responses

> 200 Response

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

<h3 id="checkappointmentavailability-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Appointment availabilities listed|[AppointmentAvailabilityResponse](#schemaappointmentavailabilityresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Availability request data is invalid, unable to list appointment availabilities|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to find available appointment times|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-client-course">Client Course</h1>

Client Course Controller

## getClientCourse

<a id="opIdgetClientCourse"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId} \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId}',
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
  'Accept': 'application/json'
}

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId}', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/clientcourse/{clientCourseId}`

*Retrieve a client course*

Get a client course for the specified business id and client course id

<h3 id="getclientcourse-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientCourseId|path|string|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="getclientcourse-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Specified client course retrieved|[ClientCourseResponse](#schemaclientcourseresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client course with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## updateClientCourse

<a id="opIdupdateClientCourse"></a>

> Code samples

```shell
# You can also use wget
curl -X PUT http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId} \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "clientCourseId": "ab123",
  "archived": false,
  "purchaseDate": "2018-01-01",
  "expiryDate": "2018-01-01"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId}',
{
  method: 'PUT',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.put('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse/{clientCourseId}', headers = headers)

print(r.json())

```

`PUT /api/business/{businessId}/clientcourse/{clientCourseId}`

*Update a client course*

Update and return a client course for the specified business id and client course id

> Body parameter

```json
{
  "clientCourseId": "ab123",
  "archived": false,
  "purchaseDate": "2018-01-01",
  "expiryDate": "2018-01-01"
}
```

<h3 id="updateclientcourse-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|clientCourseId|path|string|true|none|
|body|body|[ClientCourseUpdateRequest](#schemaclientcourseupdaterequest)|true|none|

> Example responses

> 200 Response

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

> 400 Response

<h3 id="updateclientcourse-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Client course updated successfully|[ClientCourseResponse](#schemaclientcourseresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or client course with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|409|[Conflict](https://tools.ietf.org/html/rfc7231#section-6.5.8)|Client course has been updated since it was read|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## getClientCourses

<a id="opIdgetClientCourses"></a>

> Code samples

```shell
# You can also use wget
curl -X GET http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse \
  -H 'Accept: */*'

```

```javascript

const headers = {
  'Accept':'*/*'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse',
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

r = requests.get('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/clientcourse', headers = headers)

print(r.json())

```

`GET /api/business/{businessId}/clientcourse`

*List client courses*

Get a list of client courses for the specified business id. List can be filtered by branch id, client id and a possibility to include archived client courses

<h3 id="getclientcourses-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branch_id|query|string|false|branch id to filter by|
|client_id|query|string|false|client id to filter by|
|includeArchived|query|boolean|false|include archived client courses in the list|
|size|query|integer|false|number of client course records to return, max is 100|
|page|query|integer|false|page number, default is 0 and is optional|

> Example responses

> 200 Response

> 404 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="getclientcourses-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Client courses listed|[DataPagedModelClientCourseResponse](#schemadatapagedmodelclientcourseresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Bad Request|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business with the specified id doesn't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-lead">Lead</h1>

## createLead

<a id="opIdcreateLead"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/leads \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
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
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/leads',
{
  method: 'POST',
  body: inputBody,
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
  'Content-Type': 'application/json',
  'Accept': 'application/json'
}

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/leads', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/leads`

*Create a new lead*

Creates a new lead. Either contactableByEmail or contactableByMobile need to be provided.

> Body parameter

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

<h3 id="createlead-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|body|body|[LeadCreateRequest](#schemaleadcreaterequest)|true|none|

> Example responses

> 201 Response

```json
{
  "success": true,
  "message": "Lead created successfully"
}
```

> 500 Response

<h3 id="createlead-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Lead created successfully|[LeadCreateResponse](#schemaleadcreateresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Lead data is invalid, unable to create a lead|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|Internal Server Error|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

<h1 id="third-party-api-till">Till</h1>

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

