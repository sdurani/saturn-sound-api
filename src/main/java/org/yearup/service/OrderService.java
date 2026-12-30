package org.yearup.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.yearup.models.*;
import org.yearup.repository.OrderLineItemRepository;
import org.yearup.repository.OrderRepository;

import java.math.BigDecimal;
import java.time.LocalDateTime;

@Service
public class OrderService
{
    private final OrderRepository orderRepository;
    private final OrderLineItemRepository orderLineItemRepository;
    private final ShoppingCartService shoppingCartService;
    private final ProfileService profileService;
    private final ShippingService shippingService;
    private final DiscountService discountService;

    public OrderService(OrderRepository orderRepository,
                        OrderLineItemRepository orderLineItemRepository,
                        ShoppingCartService shoppingCartService,
                        ProfileService profileService,
                        ShippingService shippingService,
                        DiscountService discountService)
    {
        this.orderRepository = orderRepository;
        this.orderLineItemRepository = orderLineItemRepository;
        this.shoppingCartService = shoppingCartService;
        this.profileService = profileService;
        this.shippingService = shippingService;
        this.discountService = discountService;
    }

    @Transactional
    public Order checkout(int userId, String discountCode)
    {
        ShoppingCart cart = shoppingCartService.getForCheckout(userId);

        if (cart.getItems().isEmpty()) {
            throw new IllegalStateException("Cart is empty");
        }

        Profile profile = profileService.getByUserId(userId);

        if (profile == null) {
            throw new IllegalStateException("A profile is required for checkout");
        }

        // No code is fine, but a wrong code should not quietly charge full price
        Discount discount = null;
        if (discountCode != null && !discountCode.isBlank()) {
            discount = discountService.findByCode(discountCode)
                    .orElseThrow(() -> new IllegalStateException("Unknown discount code"));
            applyDiscount(cart, discount);
        }

        ShippingRate shipping = shippingService.findRate(profile.getState())
                .orElseThrow(() -> new IllegalStateException("A shipping state is required for checkout"));

        LocalDateTime orderDate = LocalDateTime.now();
        Order order = new Order(
                userId,
                orderDate,
                profile.getAddress(),
                profile.getCity(),
                profile.getState(),
                profile.getZip(),
                shipping.amount());
        Order savedOrder = orderRepository.save(order);

        for (ShoppingCartItem cartItem : cart.getItems().values())
        {
            Product product = cartItem.getProduct();
            OrderLineItem line = new OrderLineItem(savedOrder.getOrderId(),
                    product.getProductId(), product.getPrice(),
                    cartItem.getQuantity(), cartItem.getDiscountPercent());
            orderLineItemRepository.save(line);
        }

        // Clear the cart only after its items have been saved as order lines
        shoppingCartService.clearCart(userId);

        return savedOrder;
    }

    private void applyDiscount(ShoppingCart cart, Discount discount)
    {
        for (ShoppingCartItem item : cart.getItems().values()) {
            item.setDiscountPercent(discount.rate());
        }
    }
}
