package org.yearup.repository;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.yearup.models.Order;
import org.yearup.models.User;

import java.math.BigDecimal;
import java.time.LocalDateTime;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class OrderRepositoryTest
{
    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EntityManager entityManager;

    @Test
    void save_shouldGenerateAnIdAndPersistTheOrderDetails()
    {
        // arrange
        User user = userRepository.save(
                new User(0, "checkout-test-user", "test-password-hash", "ROLE_USER"));
        LocalDateTime orderDate = LocalDateTime.of(2026, 12, 27, 10, 30);
        BigDecimal shippingAmount = new BigDecimal("0.00");
        Order order = new Order(user.getId(), orderDate, "123 Test Street",
                "Dallas", "TX", "75051", shippingAmount);

        // act
        Order saved = orderRepository.saveAndFlush(order);
        int orderId = saved.getOrderId();

        // Clear JPA's cache so findById reads the saved row from the database.
        entityManager.clear();
        Order actual = orderRepository.findById(orderId).orElseThrow();

        // assert
        assertTrue(orderId > 0);
        assertEquals(user.getId(), actual.getUserId());
        assertEquals(orderDate, actual.getDate());
        assertEquals("123 Test Street", actual.getAddress());
        assertEquals("Dallas", actual.getCity());
        assertEquals("TX", actual.getState());
        assertEquals("75051", actual.getZip());
        assertEquals(shippingAmount, actual.getShippingAmount());
    }
}