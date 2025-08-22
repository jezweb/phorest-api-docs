# Loyalty Points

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