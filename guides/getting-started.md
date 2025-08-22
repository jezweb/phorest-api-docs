# Getting Started with Phorest API

This guide will help you get started with the Phorest Third Party API v1.18.0.

## Overview

The Phorest API is a REST-based API that allows third parties to integrate with Phorest's internal core services such as client management, appointment scheduling, online booking, and more.

## Authentication

### Basic Authentication

All API requests require Basic HTTP authentication using your Phorest account credentials.

**Username Format**: `global/[your-email-address]`
**Password**: Your Phorest account password

```bash
# Example with cURL
curl -X GET "http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/client" \
  -u "global/your-email@example.com:your-password"
```

### Encoding Credentials

Most HTTP clients will handle Basic authentication automatically, but you can also manually encode your credentials:

```bash
# Base64 encode username:password
echo -n "global/your-email@example.com:your-password" | base64
```

## Server Endpoints

Choose the appropriate endpoint based on your location:

- **Europe**: `http://api-gateway-eu.phorest.com/third-party-api-server`
- **US/Canada/Australia**: `http://api-gateway-us.phorest.com/third-party-api-server`

## Rate Limiting

The API has a rate limit of **100 requests per second**. Ensure your integration respects this limit to avoid being throttled.

## Getting API Access

To request API access:
1. Email [[email protected]](mailto:[email protected])
2. Provide details about your integration use case
3. Wait for approval and credentials

## Key Concepts

### Business and Branch IDs

Most API endpoints require both `businessId` and `branchId` parameters:
- `businessId`: Your unique business identifier in Phorest
- `branchId`: The specific branch/location identifier

### Pagination

List endpoints support pagination with standard parameters:
- `page`: Page number (starting from 0)
- `size`: Number of items per page
- `sort`: Sort field and direction

## Common Use Cases

### 1. Client Management

Retrieve and manage customer information:

```bash
# Get all clients
GET /api/business/{businessId}/branch/{branchId}/client

# Get specific client
GET /api/business/{businessId}/branch/{branchId}/client/{clientId}

# Create new client
POST /api/business/{businessId}/branch/{branchId}/client
```

### 2. Appointment Scheduling

Manage appointments and bookings:

```bash
# Get appointments
GET /api/business/{businessId}/branch/{branchId}/appointment

# Check availability
GET /api/business/{businessId}/branch/{branchId}/appointment/availability

# Create appointment
POST /api/business/{businessId}/branch/{branchId}/appointment
```

### 3. Product and Service Management

Access product catalogs and services:

```bash
# Get services
GET /api/business/{businessId}/branch/{branchId}/service

# Get products
GET /api/business/{businessId}/branch/{branchId}/product

# Get stock levels
GET /api/business/{businessId}/branch/{branchId}/stock
```

## Error Handling

The API uses standard HTTP status codes:

- `200` - Success
- `400` - Bad Request (invalid parameters)
- `401` - Unauthorized (authentication failed)
- `404` - Not Found (resource doesn't exist)
- `429` - Too Many Requests (rate limit exceeded)
- `500` - Internal Server Error

Error responses include detailed error messages in JSON format.

## Data Export

For bulk data operations, use the CSV Export functionality:

```bash
# Start export job
POST /api/business/{businessId}/branch/{branchId}/csv-export-job

# Check export status
GET /api/business/{businessId}/branch/{branchId}/csv-export-job/{jobId}
```

## Important Limitations

- **No webhook support**: You must poll for updates
- **No payment data**: Card payments and Phorest Pay are not exposed
- **Live data**: API calls directly modify real salon data

## Support

For API support and questions:
- Email: [[email protected]](mailto:[email protected])
- Join the API updates mailing list for version notifications
- Partner integrations available for complex requirements

## Next Steps

1. Get API credentials from Phorest support
2. Choose your server endpoint (EU or US)
3. Test authentication with a simple client list request
4. Build your integration using the resource-specific documentation
5. Implement proper error handling and rate limiting

For detailed endpoint documentation, see the [API Reference](../api-reference/README.md).