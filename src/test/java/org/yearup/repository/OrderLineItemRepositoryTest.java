package org.yearup.repository;

import jakarta.persistence.EntityManager;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.data.jpa.test.autoconfigure.DataJpaTest;
import org.springframework.test.context.jdbc.Sql;
import org.yearup.models.Order;
import org.yearup.models.OrderLineItem;
import org.yearup.models.User;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class OrderLineItemRepositoryTest
{
    @Autowired
    private OrderLineItemRepository orderLineItemRepository;

    @Autowired
    private OrderRepository orderRepository;

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private EntityManager entityManager;

    @Test
    @Sql(statements = {
            "INSERT INTO categories (category_id, name) VALUES (101, 'Vinyl Records')",
            "INSERT INTO products (product_id, name, price, category_id, stock, featured) "
                    + "VALUES (101, 'Demo LP', 29.99, 101, 10, FALSE)"
    })
    void findByOrderId_shouldReturnTheSavedLineItem()
    {
        // arrange
        User user = userRepository.save(
                new User(0, "order-line-test-user", "test-password-hash", "ROLE_USER"));
        Order order = new Order(user.getId(), LocalDateTime.of(2026, 12, 27, 10, 30),
                "123 Test Street", "Dallas", "TX", "75051", new BigDecimal("0.00"));
        Order savedOrder = orderRepository.save(order);
        int orderId = savedOrder.getOrderId();
        int productId = 101;
        BigDecimal salesPrice = new BigDecimal("29.99");
        BigDecimal discount = new BigDecimal("1.50");
        OrderLineItem line = new OrderLineItem(orderId, productId, salesPrice, 2, discount);

        // act
        OrderLineItem saved = orderLineItemRepository.saveAndFlush(line);
        int lineId = saved.getOrderLineItemId();
        entityManager.clear();
        List<OrderLineItem> actualLines = orderLineItemRepository.findByOrderId(orderId);

        // assert
        assertTrue(lineId > 0);
        assertEquals(1, actualLines.size());

        OrderLineItem actual = actualLines.get(0);
        assertEquals(lineId, actual.getOrderLineItemId());
        assertEquals(orderId, actual.getOrderId());
        assertEquals(productId, actual.getProductId());
        assertEquals(salesPrice, actual.getSalesPrice());
        assertEquals(2, actual.getQuantity());
        assertEquals(discount, actual.getDiscount());
    }
}