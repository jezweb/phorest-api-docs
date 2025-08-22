# Product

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