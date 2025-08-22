# Branch WorkTimeTable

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