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
import static org.mockito.Mockito.*;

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

    @Test
    void addProduct_whenProductIsNewToCart_shouldSaveQuantityOne()
    {
        // arrange
        int userId = 3;
        int productId = 8;
        Product product = new Product(productId, "Demo LP", new BigDecimal("12.50"),
                1, "", "Rock", 10, false, "");

        CartItem savedRow = new CartItem();
        savedRow.setUserId(userId);
        savedRow.setProductId(productId);
        savedRow.setQuantity(1);

        when(productService.getById(productId)).thenReturn(product);
        when(shoppingCartRepository.findByUserIdAndProductId(userId, productId))
                .thenReturn(null);
        when(shoppingCartRepository.findByUserId(userId)).thenReturn(List.of(savedRow));

        // act
        ShoppingCart actual = shoppingCartService.addProduct(userId, productId);

        // assert
        verify(shoppingCartRepository).save(argThat(row ->
                row.getUserId() == userId
                        && row.getProductId() == productId
                        && row.getQuantity() == 1));
        assertEquals(1, actual.getItems().size());
        assertEquals(product, actual.get(productId).getProduct());
        assertEquals(1, actual.get(productId).getQuantity());
        assertEquals(new BigDecimal("12.50"), actual.getTotal());
    }

    @Test
    void addProduct_whenProductIsAlreadyInCart_shouldIncreaseItsQuantity()
    {
        // arrange
        int userId = 3;
        int productId = 8;
        Product product = new Product(productId, "Demo LP", new BigDecimal("12.50"),
                1, "", "Rock", 10, false, "");

        CartItem existingRow = new CartItem();
        existingRow.setUserId(userId);
        existingRow.setProductId(productId);
        existingRow.setQuantity(2);

        when(productService.getById(productId)).thenReturn(product);
        when(shoppingCartRepository.findByUserIdAndProductId(userId, productId))
                .thenReturn(existingRow);
        when(shoppingCartRepository.findByUserId(userId)).thenReturn(List.of(existingRow));

        // act
        ShoppingCart actual = shoppingCartService.addProduct(userId, productId);

        // assert
        verify(shoppingCartRepository).save(existingRow);
        assertEquals(3, existingRow.getQuantity());
        assertEquals(1, actual.getItems().size());
        assertEquals(3, actual.get(productId).getQuantity());
        assertEquals(new BigDecimal("37.50"), actual.getTotal());
    }

    @Test
    void addProduct_whenProductIsMissing_shouldLeaveCartUntouched()
    {
        // arrange
        when(productService.getById(9999)).thenReturn(null);

        // act
        ShoppingCart actual = shoppingCartService.addProduct(3, 9999);

        // assert
        assertNull(actual);
        verifyNoInteractions(shoppingCartRepository);
    }

    @Test
    void removeProduct_whenProductIsInCart_shouldDeleteItAndReturnTheRemainingItems()
    {
        // arrange
        int userId = 3;
        CartItem removedRow = new CartItem();
        removedRow.setUserId(userId);
        removedRow.setProductId(8);
        removedRow.setQuantity(2);

        CartItem remainingRow = new CartItem();
        remainingRow.setUserId(userId);
        remainingRow.setProductId(10);
        remainingRow.setQuantity(1);

        Product cd = new Product(10, "Demo CD", new BigDecimal("8.00"),
                2, "", "Jazz", 10, false, "");

        when(shoppingCartRepository.findByUserIdAndProductId(userId, 8)).thenReturn(removedRow);
        when(shoppingCartRepository.findByUserId(userId)).thenReturn(List.of(remainingRow));
        when(productService.getById(10)).thenReturn(cd);

        // act
        ShoppingCart actual = shoppingCartService.removeProduct(userId, 8);

        // assert
        verify(shoppingCartRepository).delete(removedRow);
        assertEquals(1, actual.getItems().size());
        assertEquals(cd, actual.get(10).getProduct());
        assertEquals(new BigDecimal("8.00"), actual.getTotal());
    }

    @Test
    void removeProduct_whenProductIsNotInCart_shouldLeaveCartUntouched()
    {
        // arrange
        when(shoppingCartRepository.findByUserIdAndProductId(3, 9999)).thenReturn(null);

        // act
        ShoppingCart actual = shoppingCartService.removeProduct(3, 9999);

        // assert
        assertNull(actual);
        verify(shoppingCartRepository, never()).delete(any());
    }

    @Test
    void clearCart_shouldDeleteTheUsersItemsAndReturnAnEmptyCart()
    {
        // arrange
        int userId = 3;

        // act
        ShoppingCart actual = shoppingCartService.clearCart(userId);

        // assert
        verify(shoppingCartRepository).deleteByUserId(userId);
        assertTrue(actual.getItems().isEmpty());
        assertEquals(BigDecimal.ZERO, actual.getTotal());
    }

    @Test
    void updateQuantity_whenItemExists_shouldReplaceQuantityAndRecalculateTotal()
    {
        // arrange
        int userId = 3;
        int productId = 8;
        CartItem row = new CartItem();
        row.setUserId(userId);
        row.setProductId(productId);
        row.setQuantity(2);

        Product product = new Product(productId, "Demo LP", new BigDecimal("12.50"),
                1, "", "Rock", 10, false, "");

        when(shoppingCartRepository.findByUserIdAndProductId(userId, productId))
                .thenReturn(row);
        when(shoppingCartRepository.findByUserId(userId)).thenReturn(List.of(row));
        when(productService.getById(productId)).thenReturn(product);

        // act
        ShoppingCart actual = shoppingCartService.updateQuantity(userId, productId, 5);

        // assert
        verify(shoppingCartRepository).save(row);
        assertEquals(5, row.getQuantity());
        assertEquals(5, actual.get(productId).getQuantity());
        assertEquals(new BigDecimal("62.50"), actual.getTotal());
    }

    @Test
    void updateQuantity_whenItemIsMissingFromUsersCart_shouldSkipSave()
    {
        // arrange
        int userId = 3;
        int productId = 8;
        when(shoppingCartRepository.findByUserIdAndProductId(userId, productId))
                .thenReturn(null);

        // act
        ShoppingCart actual = shoppingCartService.updateQuantity(userId, productId, 5);

        // assert
        assertNull(actual);
        verify(shoppingCartRepository, never()).save(any(CartItem.class));
    }
}