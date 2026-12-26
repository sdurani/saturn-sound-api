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
import org.springframework.http.ResponseEntity;
import org.springframework.web.server.ResponseStatusException;
import org.yearup.models.Category;
import org.yearup.models.Product;
import org.yearup.service.CategoryService;
import org.yearup.service.ProductService;

import java.util.List;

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

    @Test
    void addCategory_shouldReturnCreatedWithTheSavedCategory()
    {
        // arrange
        Category request = new Category(0, "Used Vinyl", "Secondhand records");
        Category saved = new Category(4, "Used Vinyl", "Secondhand records");
        when(categoryService.create(request)).thenReturn(saved);

        // act
        ResponseEntity<Category> response = controller.addCategory(request);

        // assert
        assertEquals(HttpStatus.CREATED, response.getStatusCode());
        assertEquals(saved, response.getBody());
    }

    @Test
    void updateCategory_whenCategoryIsMissing_shouldThrowNotFound()
    {
        // arrange
        Category changes = new Category(0, "Used Vinyl", "Secondhand records");
        when(categoryService.update(99, changes)).thenReturn(null);

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.updateCategory(99, changes));

        // assert
        assertEquals(HttpStatus.NOT_FOUND, exception.getStatusCode());
    }

    @Test
    void deleteCategory_whenCategoryIsMissing_shouldThrowNotFound()
    {
        // arrange
        when(categoryService.getById(99)).thenReturn(null);

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.deleteCategory(99));

        // assert
        assertEquals(HttpStatus.NOT_FOUND, exception.getStatusCode());
        verify(categoryService, never()).delete(99);
    }

    @Test
    void deleteCategory_whenProductsReferenceIt_shouldThrowConflict()
    {
        // arrange
        Category vinyl = new Category(1, "Vinyl Records", "Records on vinyl");
        when(categoryService.getById(1)).thenReturn(vinyl);
        doThrow(new DataIntegrityViolationException("Category still contains products"))
                .when(categoryService).delete(1);

        // act
        ResponseStatusException exception = assertThrows(
                ResponseStatusException.class, () -> controller.deleteCategory(1));

        // assert
        assertEquals(HttpStatus.CONFLICT, exception.getStatusCode());
    }
}