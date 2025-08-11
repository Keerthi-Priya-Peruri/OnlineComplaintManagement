package com.complaintservice;

import org.junit.jupiter.api.Test;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.test.context.TestPropertySource;

/**
 * Basic integration test to ensure the application context loads correctly
 */
@SpringBootTest
@TestPropertySource(properties = {
    "spring.datasource.url=jdbc:h2:mem:testdb",
    "spring.datasource.driver-class-name=org.h2.Driver",
    "spring.jpa.hibernate.ddl-auto=create-drop",
    "security.jwt.secret=test_secret_key_for_unit_tests_at_least_256_bits_long"
})
class ComplaintServiceApplicationTests {

    /**
     * Test that the Spring application context loads successfully
     */
    @Test
    void contextLoads() {
        // This test will pass if the application context loads without errors
    }
}