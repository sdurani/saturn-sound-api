package org.yearup.repository;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.yearup.models.Order;
import org.yearup.models.User;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;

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

    @Test
    void findByUserIdOrderByDateDescOrderIdDesc_shouldReturnOnlyThatUsersOrdersNewestFirst()
    {
        // arrange
        int userId = saveUser("history-test-user");
        int otherUserId = saveUser("history-other-user");
        Order older = saveOrder(userId, LocalDateTime.of(2026, 12, 1, 10, 0));
        Order newer = saveOrder(userId, LocalDateTime.of(2026, 12, 20, 10, 0));
        saveOrder(otherUserId, LocalDateTime.of(2026, 12, 25, 10, 0));

        // act
        List<Order> actual = orderRepository.findByUserIdOrderByDateDescOrderIdDesc(userId);

        // assert
        assertEquals(2, actual.size());
        assertEquals(newer.getOrderId(), actual.get(0).getOrderId());
        assertEquals(older.getOrderId(), actual.get(1).getOrderId());
    }

    @Test
    void findByUserIdOrderByDateDescOrderIdDesc_whenDatesMatch_shouldPutTheHigherIdFirst()
    {
        // arrange
        int userId = saveUser("tie-test-user");
        LocalDateTime sameTime = LocalDateTime.of(2026, 12, 20, 10, 0);
        Order first = saveOrder(userId, sameTime);
        Order second = saveOrder(userId, sameTime);

        // act
        List<Order> actual = orderRepository.findByUserIdOrderByDateDescOrderIdDesc(userId);

        // assert
        assertEquals(second.getOrderId(), actual.get(0).getOrderId());
        assertEquals(first.getOrderId(), actual.get(1).getOrderId());
    }

    @Test
    void findByOrderIdAndUserId_shouldNotFindAnotherUsersOrder()
    {
        // arrange
        int userId = saveUser("owner-test-user");
        int otherUserId = saveUser("owner-other-user");
        int orderId = saveOrder(userId, LocalDateTime.of(2026, 12, 1, 10, 0)).getOrderId();

        // act
        Optional<Order> forOwner = orderRepository.findByOrderIdAndUserId(orderId, userId);
        Optional<Order> forOtherUser = orderRepository.findByOrderIdAndUserId(orderId, otherUserId);

        // assert
        assertTrue(forOwner.isPresent());
        assertTrue(forOtherUser.isEmpty());
    }

    private int saveUser(String username)
    {
        User user = userRepository.save(
                new User(0, username, "test-password-hash", "ROLE_USER"));
        return user.getId();
    }

    private Order saveOrder(int userId, LocalDateTime date)
    {
        Order order = new Order(userId, date, "123 Test Street",
                "Dallas", "TX", "75051", new BigDecimal("7.99"));
        return orderRepository.saveAndFlush(order);
    }
}