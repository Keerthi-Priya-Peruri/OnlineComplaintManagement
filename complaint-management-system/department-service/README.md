# Department Service

The Department Service is a microservice component of the Municipality Complaint Management System that handles department and staff management operations.

## Overview

This service provides:
- **Department Management**: CRUD operations for municipal departments
- **Staff Management**: CRUD operations for department staff members
- **Role-based Access Control**: Secure endpoints with JWT authentication
- **REST API**: Comprehensive REST endpoints for integration
- **Web Interface**: JSP-based web pages for administrative tasks
- **Service Discovery**: Integration with Eureka for microservice communication

## Features

### Core Functionality
- Create, read, update, and delete departments
- Manage staff members and their department assignments
- Search and filter departments and staff
- Category-based organization (Water, Sanitation, Roads, etc.)
- Statistics and reporting capabilities

### Security Features
- JWT-based authentication
- Role-based authorization (ADMIN, STAFF)
- Secure endpoints with proper access control
- Input validation and sanitization

### Technical Features
- Spring Boot 3.2.0 with Java 17
- JPA/Hibernate for data persistence
- MySQL database support
- Eureka client for service discovery
- Spring Cloud Config integration
- Comprehensive logging and monitoring

## Architecture

```
┌─────────────────┐    ┌──────────────────┐    ┌─────────────────┐
│   Web Client   │    │  REST API        │    │  JSP Pages     │
└─────────────────┘    └──────────────────┘    └─────────────────┘
         │                       │                       │
         └───────────────────────┼───────────────────────┘
                                 │
                    ┌──────────────────┐
                    │  Service Layer   │
                    └──────────────────┘
                                 │
                    ┌──────────────────┐
                    │ Repository Layer │
                    └──────────────────┘
                                 │
                    ┌──────────────────┐
                    │   MySQL Database │
                    └──────────────────┘
```

## Prerequisites

- Java 17 or higher
- Maven 3.6+
- MySQL 8.0+
- Spring Cloud Config Server (optional)
- Eureka Server (optional)

## Quick Start

### 1. Database Setup

```sql
-- Create database
CREATE DATABASE municipality_departments;

-- Run schema.sql to create tables and sample data
mysql -u root -p municipality_departments < src/main/resources/schema.sql
```

### 2. Configuration

Update `application.yml` with your database credentials:

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/municipality_departments
    username: your_username
    password: your_password
```

### 3. Build and Run

```bash
# Build the project
mvn clean package

# Run the service
java -jar target/department-service-1.0.0.jar
```

The service will start on port 8082.

## API Documentation

### Base URL
```
http://localhost:8082/api
```

### Authentication
All protected endpoints require a JWT token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

### Department Endpoints

#### Public Endpoints (No Authentication Required)
```
GET /api/departments/public/categories          # Get all department categories
GET /api/departments/public/{id}                # Get department by ID
GET /api/departments/public/category/{category} # Get department by category
```

#### Authenticated Endpoints (STAFF/ADMIN)
```
GET /api/departments                            # Get all departments
GET /api/departments/search?query={query}       # Search departments
GET /api/departments/category/{category}        # Get departments by category
GET /api/departments/{id}/staff                 # Get staff by department
```

#### Admin Endpoints (ADMIN Only)
```
POST   /api/departments                         # Create department
PUT    /api/departments/{id}                    # Update department
DELETE /api/departments/{id}                    # Delete department
POST   /api/departments/{id}/staff              # Add staff to department
```

### Staff Endpoints

#### Authenticated Endpoints (STAFF/ADMIN)
```
GET /api/staff                                  # Get all staff
GET /api/staff/{id}                            # Get staff by ID
GET /api/staff/username/{username}             # Get staff by username
GET /api/staff/search?query={query}            # Search staff
GET /api/staff/department/{departmentId}       # Get staff by department
GET /api/staff/category/{category}             # Get staff by category
```

#### Admin Endpoints (ADMIN Only)
```
POST   /api/staff                              # Create staff member
PUT    /api/staff/{id}                         # Update staff member
DELETE /api/staff/{id}                         # Delete staff member
```

### Statistics Endpoints

#### Authenticated Endpoints (STAFF/ADMIN)
```
GET /api/departments/stats/count               # Get active department count
GET /api/departments/stats/by-category         # Get department count by category
GET /api/staff/stats/department/{id}/count     # Get staff count by department
GET /api/staff/stats/by-category               # Get staff count by category
```

## Data Models

### Department
```json
{
  "id": 1,
  "name": "Water Works Department",
  "description": "Manages water supply and distribution",
  "category": "WATER",
  "contactNumber": "+1-555-0101",
  "email": "water@municipality.gov",
  "isActive": true,
  "createdAt": "2024-01-01T00:00:00",
  "updatedAt": "2024-01-01T00:00:00",
  "staffMembers": [...]
}
```

### Staff
```json
{
  "id": 1,
  "username": "john.smith",
  "fullName": "John Smith",
  "email": "john.smith@municipality.gov",
  "phoneNumber": "+1-555-0201",
  "address": "123 Main St, City",
  "isActive": true,
  "createdAt": "2024-01-01T00:00:00",
  "department": {...}
}
```

## Web Interface

The service includes JSP-based web pages for administrative tasks:

- **Departments**: `/departments` - List, create, edit, and delete departments
- **Staff**: `/staff` - List, create, edit, and delete staff members
- **Admin Dashboard**: `/admin/dashboard` - Overview and statistics

## Configuration

### Environment Variables
```bash
# Database
DB_HOST=localhost
DB_PORT=3306
DB_NAME=municipality_departments
DB_USERNAME=root
DB_PASSWORD=root

# JWT
JWT_SECRET=your-secret-key
JWT_EXPIRATION=86400000

# Service Discovery
EUREKA_URL=http://localhost:8761/eureka/
```

### Application Properties
```yaml
# Server Configuration
server:
  port: 8082

# Database Configuration
spring:
  datasource:
    url: jdbc:mysql://${DB_HOST}:${DB_PORT}/${DB_NAME}
    username: ${DB_USERNAME}
    password: ${DB_PASSWORD}

# JWT Configuration
jwt:
  secret: ${JWT_SECRET}
  expiration: ${JWT_EXPIRATION}

# Eureka Configuration
eureka:
  client:
    service-url:
      defaultZone: ${EUREKA_URL}
```

## Security

### JWT Token Structure
```json
{
  "sub": "username",
  "userId": 123,
  "roles": ["ADMIN"],
  "iat": 1640995200,
  "exp": 1641081600
}
```

### Role-based Access Control
- **ADMIN**: Full access to all endpoints
- **STAFF**: Read access to departments and staff, limited write access
- **CITIZEN**: No access (handled by other services)

### Security Headers
- CSRF protection disabled (stateless API)
- JWT token validation
- Role-based endpoint protection

## Monitoring and Health

### Health Check
```
GET /actuator/health
```

### Metrics
```
GET /actuator/metrics
```

### Info
```
GET /actuator/info
```

## Error Handling

The service provides comprehensive error handling:

- **400 Bad Request**: Validation errors, invalid input
- **401 Unauthorized**: Missing or invalid JWT token
- **403 Forbidden**: Insufficient permissions
- **404 Not Found**: Resource not found
- **500 Internal Server Error**: Unexpected server errors

### Error Response Format
```json
{
  "timestamp": "2024-01-01T00:00:00",
  "status": 400,
  "error": "Bad Request",
  "message": "Validation failed",
  "path": "/api/departments"
}
```

## Testing

### Unit Tests
```bash
mvn test
```

### Integration Tests
```bash
mvn test -Dtest=*IntegrationTest
```

### API Testing
Use tools like Postman or curl:

```bash
# Get all departments
curl -H "Authorization: Bearer <token>" \
     http://localhost:8082/api/departments

# Create department
curl -X POST -H "Authorization: Bearer <token>" \
     -H "Content-Type: application/json" \
     -d '{"name":"Test Dept","category":"OTHER"}' \
     http://localhost:8082/api/departments
```

## Deployment

### Docker
```dockerfile
FROM openjdk:17-jre-slim
COPY target/department-service-1.0.0.jar app.jar
EXPOSE 8082
ENTRYPOINT ["java", "-jar", "/app.jar"]
```

### Kubernetes
```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: department-service
spec:
  replicas: 3
  selector:
    matchLabels:
      app: department-service
  template:
    metadata:
      labels:
        app: department-service
    spec:
      containers:
      - name: department-service
        image: department-service:1.0.0
        ports:
        - containerPort: 8082
```

## Troubleshooting

### Common Issues

1. **Database Connection Failed**
   - Verify MySQL is running
   - Check database credentials
   - Ensure database exists

2. **JWT Token Invalid**
   - Check token expiration
   - Verify JWT secret configuration
   - Ensure proper token format

3. **Service Discovery Issues**
   - Verify Eureka server is running
   - Check network connectivity
   - Review Eureka configuration

### Logs
Check application logs for detailed error information:
```bash
tail -f logs/department-service.log
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions:
- Create an issue in the repository
- Contact the development team
- Check the documentation wiki