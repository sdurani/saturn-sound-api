package org.yearup.controllers;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.Mockito.*;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.Product;
import org.yearup.service.AlbumTrackService;
import org.yearup.service.ProductService;

@ExtendWith(MockitoExtension.class)
class ProductsControllerTest
{
    @Mock
    private ProductService productService;

    @Mock
    private AlbumTrackService albumTrackService;

    @InjectMocks
    private ProductsController controller;

    @Test
    void deleteProduct_whenCartsOrOrdersUseIt_shouldThrowConflict()
    {
        // arrange
        when(productService.getById(8)).thenReturn(new Product());
        doThrow(new DataIntegrityViolationException("Product is still referenced"))
                .when(productService).delete(8);

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.deleteProduct(8));

        // assert
        assertEquals(HttpStatus.CONFLICT, exception.getStatusCode());
    }
}
