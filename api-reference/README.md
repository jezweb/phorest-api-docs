# Phorest API Reference

This directory contains the complete Phorest Third Party API v1.18.0 reference documentation, split into manageable sections for better Context7 indexing and navigation.

## 📁 Structure

- `phorest-api.md` - Complete API reference in single file (348KB, 13k+ lines)
- `sections/` - Split into 34 smaller files by API resource

## 🗂️ Major API Sections

### Core Resources
- **[Client](sections/client.md)** - Customer management and profiles
- **[Appointment](sections/appointment.md)** - Appointment scheduling and management  
- **[Booking](sections/booking.md)** - Online booking system integration
- **[Staff](sections/staff.md)** - Staff management and scheduling
- **[Branch](sections/branch.md)** - Branch/location management

### Services & Products
- **[Service Category](sections/service_category.md)** - Service categorization
- **[Product](sections/product.md)** - Product catalog management
- **[Purchase](sections/purchase.md)** - Purchase transactions
- **[Stock](sections/stock.md)** - Inventory management

### Business Operations
- **[Review](sections/review.md)** - Customer reviews and ratings
- **[Loyalty Points](sections/loyalty_points.md)** - Loyalty program management
- **[Voucher](sections/voucher.md)** - Gift voucher system
- **[Payment Type](sections/paymenttype.md)** - Payment method configuration

### Scheduling & Resources
- **[Room](sections/room.md)** - Treatment room management
- **[Machine](sections/machine.md)** - Equipment scheduling
- **[Break](sections/break.md)** - Staff break management
- **[Work Timetable](sections/staff_worktimetable.md)** - Staff scheduling

### Analytics & Data
- **[CSV Export Job](sections/csv_export_job.md)** - Data export functionality
- **[Course](sections/course.md)** - Treatment course management
- **[Lead](sections/lead.md)** - Lead tracking and management

## 🔍 Finding What You Need

### By Resource Type
Each major resource (Client, Appointment, Product, etc.) has its own section with:
- CRUD operations (Create, Read, Update, Delete)
- Search and filtering capabilities
- Code examples in Shell, JavaScript, and Python

### By Functionality
- **Authentication**: Basic HTTP authentication with email/password
- **Rate Limiting**: 100 requests per second
- **Multi-region**: EU and US/Canada/Australia endpoints
- **Pagination**: Standard pagination for list endpoints

## 📚 Usage Examples

All endpoints include code samples:

```bash
# Shell/cURL example
curl -X GET "http://api-gateway-eu.phorest.com/third-party-api-server/api/business/{businessId}/branch/{branchId}/client" \
  -H "Authorization: Basic YOUR_ENCODED_CREDENTIALS"
```

```javascript
// JavaScript example
fetch('/api/business/{businessId}/branch/{branchId}/client', {
  headers: { 'Authorization': 'Basic YOUR_ENCODED_CREDENTIALS' }
})
```

```python
# Python example
import requests
response = requests.get('/api/business/{businessId}/branch/{branchId}/client',
  headers={'Authorization': 'Basic YOUR_ENCODED_CREDENTIALS'})
```

## 🏷️ Authentication

All API calls require Basic HTTP authentication using your Phorest account credentials formatted as `global/[email]` for the username.

## 🌍 Endpoints

- **EU**: `http://api-gateway-eu.phorest.com/third-party-api-server`
- **US/CA/AU**: `http://api-gateway-us.phorest.com/third-party-api-server`