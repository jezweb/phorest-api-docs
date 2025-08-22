# Appointment Availability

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