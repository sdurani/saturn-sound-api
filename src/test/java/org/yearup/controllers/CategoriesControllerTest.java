package org.yearup.controllers;

import static org.junit.jupiter.api.Assertions.*;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.http.HttpStatus;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.Category;
import org.yearup.models.Product;
import org.yearup.service.CategoryService;
import org.yearup.service.ProductService;

import java.util.List;

import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class CategoriesControllerTest
{
    @Mock
    private CategoryService categoryService;

    @Mock
    private ProductService productService;

    @InjectMocks
    private CategoriesController controller;

    @Test
    void getProductsById_whenCategoryIsEmpty_shouldReturnAnEmptyList()
    {
        // arrange
        Category category = new Category(4, "Used Vinyl", "Secondhand records");
        when(categoryService.getById(4)).thenReturn(category);
        when(productService.listByCategoryId(4)).thenReturn(List.of());

        // act
        List<Product> actual = controller.getProductsById(4);

        // assert
        assertEquals(List.of(), actual);
    }

    @Test
    void getProductsById_whenCategoryIsMissing_shouldReturnNotFound()
    {
        // arrange
        when(categoryService.getById(99)).thenReturn(null);

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.getProductsById(99));

        // assert
        assertEquals(HttpStatus.NOT_FOUND, exception.getStatusCode());
    }
}