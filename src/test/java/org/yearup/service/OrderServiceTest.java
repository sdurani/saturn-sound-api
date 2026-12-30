package org.yearup.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.ArgumentCaptor;
import org.mockito.InOrder;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.Spy;
import org.mockito.junit.jupiter.MockitoExtension;
import org.yearup.models.Order;
import org.yearup.models.OrderLineItem;
import org.yearup.models.OrderQuote;
import org.yearup.models.Product;
import org.yearup.models.Profile;
import org.yearup.models.ShoppingCart;
import org.yearup.models.ShoppingCartItem;
import org.yearup.repository.OrderLineItemRepository;
import org.yearup.repository.OrderRepository;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class OrderServiceTest
{
    @Mock
    private OrderRepository orderRepository;

    @Mock
    private OrderLineItemRepository orderLineItemRepository;

    @Mock
    private ShoppingCartService shoppingCartService;

    @Mock
    private ProfileService profileService;

    @Spy
    private ShippingService shippingService;

    @Spy
    private DiscountService discountService;

    @InjectMocks
    private OrderService orderService;

    @Test
    void checkout_shouldSaveOrderAndLinesBeforeClearingTheUsersCart()
    {
        // arrange
        int userId = 3;
        int orderId = 42;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "12.50", 2));
        cart.add(cartItem(10, "Demo CD", "8.00", 1));

        Profile profile = new Profile();
        profile.setAddress("123 Test Street");
        profile.setCity("Dallas");
        profile.setState("TX");
        profile.setZip("75051");

        Order savedOrder = mock(Order.class);
        when(savedOrder.getOrderId()).thenReturn(orderId);
        when(shoppingCartService.getForCheckout(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(profile);
        when(orderRepository.save(any(Order.class))).thenReturn(savedOrder);

        // act
        Order actual = orderService.checkout(userId, null);

        // assert
        assertEquals(savedOrder, actual);

        ArgumentCaptor<Order> orderCaptor = ArgumentCaptor.forClass(Order.class);
        ArgumentCaptor<OrderLineItem> lineCaptor = ArgumentCaptor.forClass(OrderLineItem.class);

        InOrder writes = inOrder(orderRepository, orderLineItemRepository, shoppingCartService);
        writes.verify(orderRepository).save(orderCaptor.capture());
        writes.verify(orderLineItemRepository, times(2)).save(lineCaptor.capture());
        writes.verify(shoppingCartService).clearCart(userId);

        Order order = orderCaptor.getValue();
        assertEquals(userId, order.getUserId());
        assertEquals("123 Test Street", order.getAddress());
        assertEquals("Dallas", order.getCity());
        assertEquals("TX", order.getState());
        assertEquals("75051", order.getZip());
        assertNotNull(order.getDate());
        assertEquals(new BigDecimal("7.99"), order.getShippingAmount());

        List<OrderLineItem> lines = lineCaptor.getAllValues();
        assertTrue(lines.stream().allMatch(line -> line.getOrderId() == orderId));
        assertTrue(lines.stream().anyMatch(line -> line.getProductId() == 8
                && line.getQuantity() == 2
                && line.getSalesPrice().equals(new BigDecimal("12.50"))));
        assertTrue(lines.stream().anyMatch(line -> line.getProductId() == 10
                && line.getQuantity() == 1
                && line.getSalesPrice().equals(new BigDecimal("8.00"))));
    }

    @Test
    void checkout_whenCartIsEmpty_shouldStopBeforeSaving()
    {
        // arrange
        int userId = 3;
        when(shoppingCartService.getForCheckout(userId)).thenReturn(new ShoppingCart());

        // act
        IllegalStateException exception = assertThrows(
                IllegalStateException.class, () -> orderService.checkout(userId, null));

        // assert
        assertEquals("Cart is empty", exception.getMessage());
        verifyNoInteractions(orderRepository, orderLineItemRepository);
        verify(shoppingCartService, never()).clearCart(userId);
    }

    @Test
    void checkout_whenProfileIsMissing_shouldStopBeforeSaving()
    {
        // arrange
        int userId = 3;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "12.50", 1));

        when(shoppingCartService.getForCheckout(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(null);

        // act
        IllegalStateException exception = assertThrows(
                IllegalStateException.class, () -> orderService.checkout(userId, null));

        // assert
        assertEquals("A profile is required for checkout", exception.getMessage());
        verifyNoInteractions(orderRepository, orderLineItemRepository);
        verify(shoppingCartService, never()).clearCart(userId);
    }

    @Test
    void checkout_whenStateIsMissing_shouldStopBeforeSaving()
    {
        // arrange
        int userId = 3;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "12.50", 1));

        when(shoppingCartService.getForCheckout(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(new Profile());

        // act
        IllegalStateException exception = assertThrows(
                IllegalStateException.class, () -> orderService.checkout(userId, null));

        // assert
        assertEquals("A shipping state is required for checkout", exception.getMessage());
        verifyNoInteractions(orderRepository, orderLineItemRepository);
        verify(shoppingCartService, never()).clearCart(userId);
    }

    @Test
    void checkout_withDiscountCode_shouldSaveTheDiscountOnEachLine()
    {
        // arrange
        int userId = 3;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "12.50", 2));

        Profile profile = new Profile();
        profile.setState("TX");

        Order savedOrder = mock(Order.class);
        when(shoppingCartService.getForCheckout(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(profile);
        when(orderRepository.save(any(Order.class))).thenReturn(savedOrder);

        // act
        orderService.checkout(userId, "REMSEYTHAGOAT");

        // assert
        ArgumentCaptor<OrderLineItem> lineCaptor = ArgumentCaptor.forClass(OrderLineItem.class);
        verify(orderLineItemRepository).save(lineCaptor.capture());
        assertEquals(new BigDecimal("0.15"), lineCaptor.getValue().getDiscount());
    }

    @Test
    void checkout_withUnknownDiscountCode_shouldStopBeforeSaving()
    {
        // arrange
        int userId = 3;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "12.50", 1));

        when(shoppingCartService.getForCheckout(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(new Profile());

        // act
        IllegalStateException exception = assertThrows(
                IllegalStateException.class, () -> orderService.checkout(userId, "FREERECORDS"));

        // assert
        assertEquals("Unknown discount code", exception.getMessage());
        verifyNoInteractions(orderRepository, orderLineItemRepository);
    }

    @Test
    void quote_shouldSubtractTheDiscountAndAddShipping()
    {
        // arrange
        int userId = 3;
        ShoppingCart cart = new ShoppingCart();
        cart.add(cartItem(8, "Demo LP", "20.00", 2));

        Profile profile = new Profile();
        profile.setState("California");

        when(shoppingCartService.getByUserId(userId)).thenReturn(cart);
        when(profileService.getByUserId(userId)).thenReturn(profile);

        // act
        OrderQuote quote = orderService.quote(userId, "REMSEYTHAGOAT");

        // assert
        assertEquals(new BigDecimal("40.00"), quote.subtotal());
        assertEquals(new BigDecimal("6.00"), quote.discountAmount());
        assertEquals("Home orbit", quote.shippingRegion());
        assertEquals(new BigDecimal("37.99"), quote.total());
        verifyNoInteractions(orderRepository, orderLineItemRepository);
    }

    private ShoppingCartItem cartItem(int productId, String name, String price, int quantity)
    {
        Product product = new Product(productId, name, new BigDecimal(price),
                1, "", "Rock", 10, false, "");

        ShoppingCartItem item = new ShoppingCartItem();
        item.setProduct(product);
        item.setQuantity(quantity);
        return item;
    }
}