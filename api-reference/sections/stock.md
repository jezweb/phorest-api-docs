# Stock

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