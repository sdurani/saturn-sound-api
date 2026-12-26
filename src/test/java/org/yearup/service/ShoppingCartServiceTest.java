package org.yearup.service;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.yearup.models.CartItem;
import org.yearup.models.Product;
import org.yearup.models.ShoppingCart;
import org.yearup.repository.ShoppingCartRepository;

import java.math.BigDecimal;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class ShoppingCartServiceTest
{
    @Mock
    private ShoppingCartRepository shoppingCartRepository;

    @Mock
    private ProductService productService;

    @InjectMocks
    private ShoppingCartService shoppingCartService;

    @Test
    void getByUserId_whenCartHasItems_shouldReturnProductsQuantitiesAndTotals()
    {
        // arrange
        int userId = 3;
        CartItem recordRow = new CartItem();
        recordRow.setUserId(userId);
        recordRow.setProductId(8);
        recordRow.setQuantity(2);

        CartItem cdRow = new CartItem();
        cdRow.setUserId(userId);
        cdRow.setProductId(10);
        cdRow.setQuantity(1);

        Product record = new Product(8, "Demo LP", new BigDecimal("12.50"),
                1, "", "Rock", 10, false, "");
        Product cd = new Product(10, "Demo CD", new BigDecimal("8.00"),
                2, "", "Jazz", 10, false, "");

        when(shoppingCartRepository.findByUserId(userId))
                .thenReturn(List.of(recordRow, cdRow));
        when(productService.getById(8)).thenReturn(record);
        when(productService.getById(10)).thenReturn(cd);

        // act
        ShoppingCart actual = shoppingCartService.getByUserId(userId);

        // assert
        assertEquals(2, actual.getItems().size());
        assertEquals(record, actual.get(8).getProduct());
        assertEquals(2, actual.get(8).getQuantity());
        assertEquals(new BigDecimal("25.00"), actual.get(8).getLineTotal());
        assertEquals(cd, actual.get(10).getProduct());
        assertEquals(1, actual.get(10).getQuantity());
        assertEquals(new BigDecimal("8.00"), actual.get(10).getLineTotal());
        assertEquals(new BigDecimal("33.00"), actual.getTotal());
    }

    @Test
    void getByUserId_whenCartIsEmpty_shouldReturnAnEmptyCart()
    {
        // arrange
        int userId = 2;
        when(shoppingCartRepository.findByUserId(userId)).thenReturn(List.of());

        // act
        ShoppingCart actual = shoppingCartService.getByUserId(userId);

        // assert
        assertTrue(actual.getItems().isEmpty());
        assertEquals(BigDecimal.ZERO, actual.getTotal());
    }
}