package com.municipal.notificationservice.messaging;

import com.municipal.notificationservice.integration.UserClient;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

import java.util.Map;
import java.util.function.Consumer;

@Configuration
public class NotificationListener {

    private static final Logger log = LoggerFactory.getLogger(NotificationListener.class);

    private final UserClient userClient;

    public NotificationListener(UserClient userClient) {
        this.userClient = userClient;
    }

    @Bean
    public Consumer<Map<String, Object>> complaintStatusChanged() {
        return event -> {
            Long citizenId = ((Number) event.get("citizenId")).longValue();
            Map<String, Object> user = userClient.getUserById(citizenId);
            log.info("Notify {} ({}): Complaint {} is now {}", user.get("fullName"), user.get("email"), event.get("complaintId"), event.get("status"));
        };
    }
}