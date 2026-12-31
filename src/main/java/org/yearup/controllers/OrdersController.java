package org.yearup.controllers;

import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.Order;
import org.yearup.models.OrderDetails;
import org.yearup.models.OrderQuote;
import org.yearup.models.User;
import org.yearup.service.OrderService;
import org.yearup.service.UserService;

import java.security.Principal;
import java.util.List;

@RestController
@RequestMapping("orders")
@CrossOrigin
public class OrdersController
{
    private final OrderService orderService;
    private final UserService userService;

    public OrdersController(OrderService orderService, UserService userService)
    {
        this.orderService = orderService;
        this.userService = userService;
    }

    // GET /orders: lists the signed-in user's past orders, newest first
    @GetMapping
    @PreAuthorize("isAuthenticated()")
    public List<OrderDetails> getOrders(Principal principal)
    {
        int userId = getCurrentUserId(principal);
        List<OrderDetails> orders = orderService.getHistory(userId);

        return orders;
    }

    // GET /orders/{orderId}: shows one of the signed-in user's past orders
    @GetMapping("{orderId}")
    @PreAuthorize("isAuthenticated()")
    public OrderDetails getOrder(@PathVariable int orderId, Principal principal)
    {
        int userId = getCurrentUserId(principal);
        OrderDetails order = orderService.getOrder(userId, orderId);

        if (order == null) {
            throw new ResponseStatusException(HttpStatus.NOT_FOUND);
        }

        return order;
    }

    // GET /orders/quote?code=... shows the discount and shipping before checkout
    @GetMapping("quote")
    @PreAuthorize("isAuthenticated()")
    public OrderQuote quote(@RequestParam(required = false) String code, Principal principal)
    {
        return orderService.quote(getCurrentUserId(principal), code);
    }

    @PostMapping
    @PreAuthorize("isAuthenticated()")
    public ResponseEntity<Order> checkout(@RequestParam(required = false) String code, Principal principal)
    {
        int userId = getCurrentUserId(principal);
        Order order;

        try {
            order = orderService.checkout(userId, code);
        } catch (IllegalStateException exception) {
            throw new ResponseStatusException(
                    HttpStatus.BAD_REQUEST, exception.getMessage(), exception);
        }

        return ResponseEntity.status(HttpStatus.CREATED).body(order);
    }

    // HELPER METHODS
    private int getCurrentUserId(Principal principal)
    {
        String userName = principal.getName();
        User user = userService.getByUserName(userName);

        if (user == null) {
            throw new ResponseStatusException(HttpStatus.UNAUTHORIZED);
        }

        return user.getId();
    }
}