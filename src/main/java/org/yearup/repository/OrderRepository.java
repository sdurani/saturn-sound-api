package org.yearup.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import org.yearup.models.Order;

import java.util.List;
import java.util.Optional;

@Repository
public interface OrderRepository extends JpaRepository<Order, Integer>
{
    // All of one user's orders, newest first. The higher order id goes first if the dates match.
    List<Order> findByUserIdOrderByDateDescOrderIdDesc(int userId);

    // One order, but only if it belongs to this user
    Optional<Order> findByOrderIdAndUserId(int orderId, int userId);
}
