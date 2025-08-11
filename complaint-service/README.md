# Complaint Management System - Complaint Service

A complete Spring Boot service for managing citizen complaints in an online complaint management system. Features JWT-based authentication, role-based access control, and a server-rendered JSP UI.

## 🚀 Features

- **JWT Token Authentication**: Secure token-based authentication without traditional login forms
- **Role-Based Access Control**: Different dashboards and capabilities for CITIZEN, STAFF, and ADMIN roles
- **Server-Side Rendering**: Beautiful JSP pages with internal CSS styling
- **Bean Validation**: Comprehensive input validation with user-friendly error messages
- **RESTful API**: Clean MVC architecture with proper separation of concerns
- **MySQL Integration**: Shared database with User Service
- **Responsive Design**: Mobile-friendly UI using modern CSS techniques

## 📋 Requirements

- Java 17+
- Maven 3.6+
- MySQL 8.0+ (shared with User Service)
- Spring Boot 3.2.0

## 🏗️ Project Structure

```
complaint-service/
├── src/
│   ├── main/
│   │   ├── java/com/complaintservice/
│   │   │   ├── ComplaintServiceApplication.java
│   │   │   ├── config/
│   │   │   │   ├── SecurityConfig.java
│   │   │   │   ├── SessionInterceptor.java
│   │   │   │   └── WebConfig.java
│   │   │   ├── controller/
│   │   │   │   └── ComplaintController.java
│   │   │   ├── dto/
│   │   │   │   ├── ComplaintRequest.java
│   │   │   │   ├── ComplaintResponse.java
│   │   │   │   ├── StatusUpdateRequest.java
│   │   │   │   └── DepartmentAssignRequest.java
│   │   │   ├── exception/
│   │   │   │   └── GlobalExceptionHandler.java
│   │   │   ├── model/
│   │   │   │   └── Complaint.java
│   │   │   ├── repository/
│   │   │   │   └── ComplaintRepository.java
│   │   │   ├── service/
│   │   │   │   └── ComplaintService.java
│   │   │   └── util/
│   │   │       └── JwtUtil.java
│   │   ├── resources/
│   │   │   └── application.properties
│   │   └── webapp/WEB-INF/views/
│   │       ├── token-entry.jsp
│   │       ├── dashboard-citizen.jsp
│   │       ├── dashboard-staff.jsp
│   │       ├── dashboard-admin.jsp
│   │       ├── complaint-form.jsp
│   │       ├── complaint-list.jsp
│   │       └── error.jsp
│   └── test/
│       └── java/com/complaintservice/
│           ├── ComplaintServiceApplicationTests.java
│           └── util/JwtUtilTest.java
├── pom.xml
└── README.md
```

## ⚙️ Configuration

### 1. Database Setup

Update `src/main/resources/application.properties`:

```properties
# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/complaint_management_db?createDatabaseIfNotExist=true&useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=your_actual_db_username
spring.datasource.password=your_actual_db_password

# JWT Secret (CHANGE THIS!)
security.jwt.secret=your_secure_secret_key_at_least_256_bits_long_for_production
```

### 2. Environment Variables (Recommended for Production)

```bash
export JWT_SECRET="your_very_secure_jwt_secret_key_for_production"
export DB_USERNAME="your_db_username"
export DB_PASSWORD="your_db_password"
```

Update application.properties to use environment variables:

```properties
spring.datasource.username=${DB_USERNAME:your_db_username}
spring.datasource.password=${DB_PASSWORD:your_db_password}
security.jwt.secret=${JWT_SECRET:change_this_secret_in_production}
```

## 🏃‍♂️ Running the Application

### Option 1: Maven

```bash
cd complaint-service
mvn spring-boot:run
```

### Option 2: IDE

1. Import the project into your IDE
2. Run `ComplaintServiceApplication.java`

### Option 3: JAR Package

```bash
mvn clean package
java -jar target/complaint-service-1.0.0.jar
```

The application will start on `http://localhost:8082`

## 🔐 JWT Token Generation for Testing

The system requires valid JWT tokens for authentication. Here are several ways to generate test tokens:

### Method 1: Online JWT.io

1. Go to [jwt.io](https://jwt.io)
2. Use the debugger section
3. Set algorithm to HS256
4. Use your secret key from application.properties
5. Create payload:

```json
{
  "sub": "citizen@example.com",
  "userId": 1,
  "name": "John Citizen",
  "roles": ["CITIZEN"],
  "iat": 1700000000,
  "exp": 1700086400
}
```

### Method 2: Java Code

Create a simple Java class to generate tokens:

```java
import io.jsonwebtoken.Jwts;
import io.jsonwebtoken.security.Keys;
import java.nio.charset.StandardCharsets;
import java.util.Date;
import java.util.List;

public class TokenGenerator {
    public static void main(String[] args) {
        String secret = "change_this_secret_in_production_use_env_variable_at_least_256_bits_long_for_hmac_sha256";
        
        // Citizen Token
        String citizenToken = Jwts.builder()
            .setSubject("citizen@example.com")
            .claim("userId", 1L)
            .claim("name", "John Citizen")
            .claim("roles", List.of("CITIZEN"))
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + 86400000)) // 24 hours
            .signWith(Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8)))
            .compact();
            
        // Staff Token
        String staffToken = Jwts.builder()
            .setSubject("staff@example.com")
            .claim("userId", 2L)
            .claim("name", "Jane Staff")
            .claim("roles", List.of("STAFF"))
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + 86400000))
            .signWith(Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8)))
            .compact();
            
        // Admin Token
        String adminToken = Jwts.builder()
            .setSubject("admin@example.com")
            .claim("userId", 3L)
            .claim("name", "Bob Admin")
            .claim("roles", List.of("ADMIN"))
            .setIssuedAt(new Date())
            .setExpiration(new Date(System.currentTimeMillis() + 86400000))
            .signWith(Keys.hmacShaKeyFor(secret.getBytes(StandardCharsets.UTF_8)))
            .compact();
            
        System.out.println("Citizen Token: " + citizenToken);
        System.out.println("\nStaff Token: " + staffToken);
        System.out.println("\nAdmin Token: " + adminToken);
    }
}
```

### Method 3: Using curl and jwt CLI

If you have the `jwt` CLI tool installed:

```bash
# Install jwt CLI (if not already installed)
npm install -g jsonwebtoken-cli

# Generate tokens
jwt sign --secret "your_secret_key" --subject "citizen@example.com" userId=1 name="John Citizen" 'roles=["CITIZEN"]'
```

## 🧪 Testing the Application

### Manual Testing Steps

1. **Start the application**
   ```bash
   mvn spring-boot:run
   ```

2. **Generate a test JWT token** (use one of the methods above)

3. **Access the application**
   - Open browser to `http://localhost:8082`
   - Paste your JWT token in the text area
   - Click "Enter System"

4. **Test different roles**:
   - **CITIZEN**: Can file complaints, view own complaints
   - **STAFF**: Can view assigned complaints, update status
   - **ADMIN**: Can assign departments, view system statistics

### Automated Testing

Run the test suite:

```bash
mvn test
```

Tests include:
- Application context loading
- JWT token validation
- Token expiration handling
- Claims extraction
- Role verification

## 📱 User Interface Features

### Token Entry Page
- Secure token input with visibility toggle
- Clear instructions and requirements
- Input validation with helpful error messages

### Role-Based Dashboards

**Citizen Dashboard**:
- Welcome card with user information
- Quick action buttons for filing complaints
- Recent complaints overview with status badges
- Responsive card layout

**Staff Dashboard**:
- Assigned complaints overview
- Status filtering capabilities
- Quick action buttons for status updates
- Performance statistics

**Admin Dashboard**:
- System-wide statistics
- Unassigned complaints management
- Department assignment interface
- Performance metrics and system overview

### Form Features
- Real-time character counting
- Client-side validation
- Server-side validation with error display
- Responsive design for mobile devices

## 🔒 Security Features

- **JWT Signature Validation**: All tokens verified with HMAC SHA-256
- **Token Expiration Checking**: Expired tokens automatically rejected
- **Session Management**: Secure HTTP sessions for authenticated users
- **Role-Based Access Control**: Different capabilities based on user roles
- **Input Validation**: Comprehensive validation at both client and server side
- **CSRF Protection**: Disabled for API endpoints, enabled for forms where needed

## 📊 API Endpoints

### Authentication
- `GET /` - Token entry page
- `POST /session/token` - Validate token and create session

### Dashboard
- `GET /dashboard` - Role-based dashboard redirect

### Complaints
- `GET /complaints/new` - New complaint form (CITIZEN only)
- `POST /complaints` - Create complaint (CITIZEN only)
- `GET /complaints/mine` - View own complaints (CITIZEN only)
- `GET /complaints/assigned` - View assigned complaints (STAFF only)
- `GET /complaints/{id}` - View complaint details
- `POST /complaints/{id}/status` - Update complaint status (STAFF/ADMIN)
- `POST /complaints/{id}/assign` - Assign department (ADMIN only)

### Session Management
- `POST /logout` - Invalidate session and logout

## 🗄️ Database Schema

The service creates the following table:

```sql
CREATE TABLE complaints (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    type VARCHAR(20) NOT NULL,
    description TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    citizen_id BIGINT NOT NULL,
    department_id BIGINT,
    created_at TIMESTAMP NOT NULL,
    updated_at TIMESTAMP NOT NULL
);
```

## 🚨 Error Handling

The application includes comprehensive error handling:

- **JWT Validation Errors**: Clear messages for expired/invalid tokens
- **Validation Errors**: Field-specific error messages on forms
- **Access Control Errors**: Appropriate redirects for unauthorized access
- **404 Errors**: Custom error page with navigation options
- **General Exceptions**: User-friendly error pages with troubleshooting tips

## 🔧 Troubleshooting

### Common Issues

1. **Token Validation Fails**
   - Check that the JWT secret matches between token generation and application
   - Verify token hasn't expired
   - Ensure all required claims are present

2. **Database Connection Issues**
   - Verify MySQL is running
   - Check database credentials in application.properties
   - Ensure database exists or can be created

3. **JSP Pages Not Loading**
   - Verify tomcat-embed-jasper dependency is included
   - Check that JSP files are in `src/main/webapp/WEB-INF/views/`

4. **Session Issues**
   - Clear browser cookies
   - Check session timeout settings
   - Verify interceptor configuration

### Debug Mode

Enable debug logging by adding to application.properties:

```properties
logging.level.com.complaintservice=DEBUG
logging.level.org.springframework.security=DEBUG
```

## 📈 Performance Considerations

- **Database Indexing**: Add indexes on frequently queried fields (citizen_id, department_id, status)
- **Caching**: Consider Redis for session storage in production
- **Connection Pooling**: Configure appropriate database connection pool size
- **JWT Secret**: Use a strong, randomly generated secret key

## 🚀 Deployment

For production deployment:

1. **Environment Variables**: Use environment variables for all sensitive configuration
2. **Database Migrations**: Consider using Flyway or Liquibase for schema versioning
3. **Monitoring**: Add application monitoring and health checks
4. **Security**: Enable HTTPS and set secure cookie flags
5. **Logging**: Configure appropriate log levels and log aggregation

## 📄 License

This project is part of the Online Complaint Management System and follows the same licensing terms as the overall system.

## 🤝 Contributing

When contributing to this service:

1. Follow the existing code style (no Lombok)
2. Add appropriate tests for new functionality
3. Update this README if adding new features
4. Ensure all validations include user-friendly error messages

## 📞 Support

For issues and questions:

1. Check the troubleshooting section above
2. Review application logs for specific error messages
3. Verify JWT token format and claims
4. Test with a freshly generated token