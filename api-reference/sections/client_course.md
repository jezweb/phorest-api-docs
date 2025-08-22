# Client Course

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