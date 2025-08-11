# User Service

Part of the Online Complaint System.

Run infra:

```
docker compose up -d
```

Start order:
- Config Server (port 8888)
- Eureka Server (port 8761)
- User Service (9001)
- Department Service (9002)
- Complaint Service (9003)
- Notification Service (9004)
- API Gateway (8080)