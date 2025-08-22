# Branch Service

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