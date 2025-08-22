# Staff WorkTimeTable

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