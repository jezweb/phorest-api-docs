# Lead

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