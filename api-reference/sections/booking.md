# Booking

Booking Controller

## createBooking

<a id="opIdcreateBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "bookingStatus": "ACTIVE",
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "note": "string",
  "schedules": [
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
  ],
  "clientAppointmentSchedules": [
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
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking',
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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking`

*Create a booking*

Create and return a booking with appointments for specified services

> Body parameter

```json
{
  "bookingStatus": "ACTIVE",
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "note": "string",
  "schedules": [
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
  ],
  "clientAppointmentSchedules": [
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
```

<h3 id="createbooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|force_selected_time|query|boolean|false|force a booking to be created at the selected time|
|body|body|[BookingCreateRequest](#schemabookingcreaterequest)|true|none|

> Example responses

> 201 Response

```json
{
  "bookingStatus": "ACTIVE",
  "clientId": "dbNZRQHDqAn6VlVoL2c-iA",
  "note": "string",
  "schedules": [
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
  ],
  "clientAppointmentSchedules": [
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
  ],
  "bookingId": "ab123",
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

<h3 id="createbooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|201|[Created](https://tools.ietf.org/html/rfc7231#section-6.3.2)|Booking created successfully|[BookingResponse](#schemabookingresponse)|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking data is invalid, unable to create a booking|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to create a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## cancelBooking

<a id="opIdcancelBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel \
  -H 'Accept: application/json'

```

```javascript

const headers = {
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel',
{
  method: 'POST',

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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/cancel`

*Cancel a booking*

Cancel an activated booking

<h3 id="cancelbooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="cancelbooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking cancelled successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Either the booking is already cancelled, or it is too late to cancel as per cancellation policy|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or booking with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to cancel a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## appendNoteToBooking

<a id="opIdappendNoteToBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "note": "test note"
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote',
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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/appendnote`

*Create a note for the booking*

Create a note for the booking

> Body parameter

```json
{
  "note": "test note"
}
```

<h3 id="appendnotetobooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|
|body|body|[AppendNoteRequest](#schemaappendnoterequest)|true|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="appendnotetobooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking note created successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking note data is invalid, unable to create a booking note|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business, branch or booking with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to create a note|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>

## activateBooking

<a id="opIdactivateBooking"></a>

> Code samples

```shell
# You can also use wget
curl -X POST http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate \
  -H 'Content-Type: application/json' \
  -H 'Accept: application/json'

```

```javascript
const inputBody = '{
  "depositAmount": 1.5
}';
const headers = {
  'Content-Type':'application/json',
  'Accept':'application/json'
};

fetch('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate',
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

r = requests.post('http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate', headers = headers)

print(r.json())

```

`POST /api/business/{businessId}/branch/{branchId}/booking/{bookingId}/activate`

*Activate a booking*

Activate a reserved booking with optional deposit amount provided

> Body parameter

```json
{
  "depositAmount": 1.5
}
```

<h3 id="activatebooking-parameters">Parameters</h3>

|Name|In|Type|Required|Description|
|---|---|---|---|---|
|businessId|path|string|true|none|
|branchId|path|string|true|none|
|bookingId|path|string|true|none|
|body|body|[BookingActivateRequest](#schemabookingactivaterequest)|false|none|

> Example responses

> 400 Response

```json
{
  "statusCode": 0,
  "id": "string",
  "detail": "string",
  "errorCode": "string"
}
```

<h3 id="activatebooking-responses">Responses</h3>

|Status|Meaning|Description|Schema|
|---|---|---|---|
|200|[OK](https://tools.ietf.org/html/rfc7231#section-6.3.1)|Booking activated successfully|None|
|400|[Bad Request](https://tools.ietf.org/html/rfc7231#section-6.5.1)|Booking data is invalid, unable to activate a booking|[ErrorResponse](#schemaerrorresponse)|
|404|[Not Found](https://tools.ietf.org/html/rfc7231#section-6.5.4)|Business or branch with the specified ids don't exist|[ErrorResponse](#schemaerrorresponse)|
|429|[Too Many Requests](https://tools.ietf.org/html/rfc6585#section-4)|Request rate limit exceeded. Current limit set to 100 rps.|[ErrorResponse](#schemaerrorresponse)|
|500|[Internal Server Error](https://tools.ietf.org/html/rfc7231#section-6.6.1)|An error occurred while trying to activate a booking|[ErrorResponse](#schemaerrorresponse)|

<aside class="warning">
To perform this operation, you must be authenticated by means of one of the following methods:
basicAuth
</aside>