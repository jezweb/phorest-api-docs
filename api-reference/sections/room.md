# Room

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