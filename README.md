# Phorest API Documentation

This repository contains the complete Phorest Third Party API documentation converted to Markdown format for use with Context7 and other documentation tools.

## 📖 About

Phorest is a comprehensive salon and spa management software platform. This documentation covers their Third Party API v1.18.0, providing access to clients, appointments, bookings, staff scheduling, and all other Phorest resources.

## 🔗 Context7 Integration

This documentation is optimized for Context7 retrieval:

```bash
# Add to your Context7 configuration
mcp__context7__resolve-library-id --libraryName "phorest-api"
mcp__context7__get-library-docs --context7CompatibleLibraryID "/jezweb/phorest-api-docs"
```

## 📁 Structure

- `api-reference/` - Complete API reference documentation
  - `phorest-api.md` - Complete API reference in single file (348KB, 13k+ lines)
  - `sections/` - Split into 34 smaller files by API resource for better Context7 indexing
- `guides/` - Getting started guides and examples  
- `scripts/` - Update and maintenance scripts
- `openapi.json` - Original OpenAPI 3.0.1 specification (165KB)

## 🔄 Updates

This documentation is generated from Phorest's official OpenAPI specification. To refresh:

```bash
./scripts/update-docs.sh
```

## 🌍 API Endpoints

- **Europe**: `http://api-gateway-eu.phorest.com/third-party-api-server`
- **US/Canada/Australia**: `http://api-gateway-us.phorest.com/third-party-api-server`

## 🔑 Authentication

- **Method**: Basic HTTP Authentication
- **Username Format**: `global/[your-email@example.com]`
- **Password**: Your Phorest account password
- **Rate Limit**: 100 requests per second

## 🚀 Quick Start

1. **Get API Access**: Email [[email protected]](mailto:[email protected]) to request API credentials
2. **Choose Endpoint**: Use EU or US endpoint based on your location
3. **Authenticate**: Use Basic auth with `global/email:password` format
4. **Test Connection**: Try listing clients for your business/branch
5. **Build Integration**: Use the comprehensive API reference documentation

## 📚 Key Resources

### Core Business Operations
- **Clients** - Customer management and profiles
- **Appointments** - Scheduling and appointment management
- **Bookings** - Online booking system integration
- **Staff** - Employee management and scheduling
- **Services** - Treatment and service catalog
- **Products** - Retail product management

### Business Intelligence
- **Reviews** - Customer feedback and ratings
- **Loyalty Points** - Customer loyalty program
- **Purchases** - Transaction history
- **CSV Export** - Bulk data export capabilities

## 📖 Documentation

- [Getting Started Guide](guides/getting-started.md) - Authentication, rate limits, and basic usage
- [API Reference](api-reference/README.md) - Complete endpoint documentation
- [Original Developer Portal](https://developer.phorest.com/) - Official Phorest documentation

## 🏷️ Tags

`phorest` `api` `salon-management` `spa-management` `rest-api` `openapi` `context7` `documentation` `beauty-industry`

---

**Last Updated:** $(date)  
**API Version:** 1.18.0  
**Documentation Size:** ~348KB Markdown + 165KB JSON  
**Sections:** 34 split sections for optimized Context7 indexing
