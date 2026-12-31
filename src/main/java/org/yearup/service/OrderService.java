package org.yearup.service;

import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.yearup.models.*;
import org.yearup.repository.OrderLineItemRepository;
import org.yearup.repository.OrderRepository;
import org.yearup.utils.PriceCalculator;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;
import java.util.stream.Stream;

@Service
public class OrderService
{
    private final OrderRepository orderRepository;
    private final OrderLineItemRepository orderLineItemRepository;
    private final ShoppingCartService shoppingCartService;
    private final ProfileService profileService;
    private final ShippingService shippingService;
    private final DiscountService discountService;
    private final ProductService productService;

    public OrderService(OrderRepository orderRepository,
                        OrderLineItemRepository orderLineItemRepository,
                        ShoppingCartService shoppingCartService,
                        ProfileService profileService,
                        ShippingService shippingService,
                        DiscountService discountService,
                        ProductService productService)
    {
        this.orderRepository = orderRepository;
        this.orderLineItemRepository = orderLineItemRepository;
        this.shoppingCartService = shoppingCartService;
        this.profileService = profileService;
        this.shippingService = shippingService;
        this.discountService = discountService;
        this.productService = productService;
    }

    // Prices the current cart without placing the order
    public OrderQuote quote(int userId, String discountCode)
    {
        ShoppingCart cart = shoppingCartService.getByUserId(userId);
        BigDecimal subtotal = cart.getTotal();

        Discount discount = discountService.findByCode(discountCode).orElse(null);
        if (discount != null) {
            applyDiscount(cart, discount);
        }
        BigDecimal itemsTotal = cart.getTotal();

        Profile profile = profileService.getByUserId(userId);
        ShippingRate shipping = profile == null ? null
                : shippingService.findRate(profile.getState()).orElse(null);

        return new OrderQuote(
                subtotal,
                discount == null ? null : discount.code(),
                discount == null ? null : discount.name(),
                discount == null ? null : discount.rate(),
                subtotal.subtract(itemsTotal),
                shipping == null ? null : shipping.region(),
                shipping == null ? null : shipping.amount(),
                shipping == null ? itemsTotal : itemsTotal.add(shipping.amount()));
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

        if (!hasFullAddress(profile)) {
            throw new IllegalStateException("A full shipping address is required for checkout");
        }

        ShippingRate shipping = shippingService.findRate(profile.getState()).orElseThrow();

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

    // Lists every order the user has placed, newest first
    public List<OrderDetails> getHistory(int userId)
    {
        List<OrderDetails> history = new ArrayList<>();

        for (Order order : orderRepository.findByUserIdOrderByDateDescOrderIdDesc(userId)) {
            OrderDetails details = buildDetails(order);
            history.add(details);
        }

        return history;
    }

    // Returns one order, or null when it does not exist or belongs to another user
    public OrderDetails getOrder(int userId, int orderId)
    {
        Order order = orderRepository.findByOrderIdAndUserId(orderId, userId).orElse(null);

        if (order == null) {
            return null;
        }

        return buildDetails(order);
    }

    private void applyDiscount(ShoppingCart cart, Discount discount)
    {
        for (ShoppingCartItem item : cart.getItems().values()) {
            item.setDiscountPercent(discount.rate());
        }
    }

    // HELPER METHODS

    // An order can only ship to an address with a street, city, state and zip
    private boolean hasFullAddress(Profile profile)
    {
        return Stream.of(profile.getAddress(), profile.getCity(), profile.getState(), profile.getZip())
                .noneMatch(part -> part == null || part.isBlank());
    }

    // Adds the items and totals to a saved order
    private OrderDetails buildDetails(Order order)
    {
        List<OrderDetailsItem> items = new ArrayList<>();
        BigDecimal subtotal = BigDecimal.ZERO;
        BigDecimal itemsTotal = BigDecimal.ZERO;

        for (OrderLineItem line : orderLineItemRepository.findByOrderId(order.getOrderId())) {
            OrderDetailsItem item = buildItem(line);
            items.add(item);

            BigDecimal fullPrice = PriceCalculator.lineTotal(
                    line.getSalesPrice(), line.getQuantity(), BigDecimal.ZERO);
            subtotal = subtotal.add(fullPrice);
            itemsTotal = itemsTotal.add(item.getLineTotal());
        }

        BigDecimal discountAmount = subtotal.subtract(itemsTotal);
        BigDecimal total = itemsTotal.add(order.getShippingAmount());

        return new OrderDetails(order, items, subtotal, discountAmount, total);
    }

    // Uses the price saved at checkout, not the product's CURRENT price
    private OrderDetailsItem buildItem(OrderLineItem line)
    {
        Product product = productService.getById(line.getProductId());
        BigDecimal lineTotal = PriceCalculator.lineTotal(
                line.getSalesPrice(), line.getQuantity(), line.getDiscount());

        return new OrderDetailsItem(line.getProductId(), product.getName(), product.getImageUrl(),
                line.getSalesPrice(), line.getQuantity(), lineTotal);
    }
}
