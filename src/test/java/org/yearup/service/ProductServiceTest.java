package org.yearup.service;

import static org.junit.jupiter.api.Assertions.*;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;
import org.yearup.models.Product;
import org.yearup.repository.ProductRepository;

import java.math.BigDecimal;
import java.util.List;

import static org.mockito.Mockito.when;

@ExtendWith(MockitoExtension.class)
class ProductServiceTest
{
    @Mock
    private ProductRepository productRepository;

    @InjectMocks
    private ProductService productService;

    @Test
    void search_withoutFilters_shouldReturnFeaturedAndNonFeaturedProducts()
    {
        // arrange
        Product featured = createProduct(1, "Demo LP", "30.00", "Rock", true);
        Product nonFeatured = createProduct(2, "Demo LP", "40.00", "Rock", false);
        when(productRepository.findAll()).thenReturn(List.of(featured, nonFeatured));

        // act
        List<Product> actual = productService.search(null, null, null, null);

        // assert
        assertEquals(2, actual.size());
        assertTrue(actual.contains(featured));
        assertTrue(actual.contains(nonFeatured));
    }

    @Test
    void search_withCategory_shouldReturnProductsInThatCategory()
    {
        // arrange
        Product record = createProduct(1, "Rock LP", "30.00", "Rock", false);
        when(productRepository.findByCategoryId(1)).thenReturn(List.of(record));

        // act
        List<Product> actual = productService.search(1, null, null, null);

        // assert
        assertEquals(List.of(record), actual);
    }

    @Test
    void search_withMinimumPrice_shouldIncludeProductsAtTheMinimum()
    {
        // arrange
        Product atMinimum = createProduct(1, "Rock LP", "30.00", "Rock", false);
        Product belowMinimum = createProduct(2, "Budget LP", "29.99", "Rock", true);
        when(productRepository.findAll()).thenReturn(List.of(atMinimum, belowMinimum));

        // act
        List<Product> actual = productService.search(null, new BigDecimal("30.00"), null, null);

        // assert
        assertEquals(List.of(atMinimum), actual);
    }

    @Test
    void search_withMaximumPrice_shouldIncludeProductsAtTheMaximum()
    {
        // arrange
        Product atMaximum = createProduct(1, "Rock LP", "40.00", "Rock", false);
        Product aboveMaximum = createProduct(2, "Deluxe LP", "40.01", "Rock", true);
        when(productRepository.findAll()).thenReturn(List.of(atMaximum, aboveMaximum));

        // act
        List<Product> actual = productService.search(null, null, new BigDecimal("40.00"), null);

        // assert
        assertEquals(List.of(atMaximum), actual);
    }

    @Test
    void search_withSubCategory_shouldIgnoreCase()
    {
        // arrange
        Product rock = createProduct(1, "Rock LP", "30.00", "Rock", false);
        Product jazz = createProduct(2, "Jazz LP", "35.00", "Jazz", true);
        Product sampler = createProduct(3, "Sampler LP", "35.00", null, true);
        when(productRepository.findAll()).thenReturn(List.of(rock, jazz, sampler));

        // act
        List<Product> actual = productService.search(null, null, null, "rock");

        // assert
        assertEquals(List.of(rock), actual);
    }

    @Test
    void search_withAllFilters_shouldReturnProductsMatchingEveryFilter()
    {
        // arrange
        Product atMinimum = createProduct(1, "Rock LP", "30.00", "Rock", true);
        Product atMaximum = createProduct(2, "Deluxe LP", "40.00", "Rock", false);
        Product outsideRange = createProduct(3, "Budget LP", "29.99", "Rock", true);
        Product otherSubCategory = createProduct(4, "Jazz LP", "35.00", "Jazz", true);
        when(productRepository.findByCategoryId(1)).thenReturn(
                List.of(atMinimum, atMaximum, outsideRange, otherSubCategory));

        // act
        List<Product> actual = productService.search(
                1, new BigDecimal("30.00"), new BigDecimal("40.00"), "rock");

        // assert
        assertEquals(2, actual.size());
        assertTrue(actual.contains(atMinimum));
        assertTrue(actual.contains(atMaximum));
    }

    @Test
    void search_whenNothingMatches_shouldReturnAnEmptyList()
    {
        // arrange
        Product rock = createProduct(1, "Rock LP", "30.00", "Rock", true);
        when(productRepository.findAll()).thenReturn(List.of(rock));

        // act
        List<Product> actual = productService.search(null, null, null, "Folk");

        // assert
        assertTrue(actual.isEmpty());
    }

    private Product createProduct(
            int id, String name, String price, String subCategory, boolean featured)
    {
        return new Product(id, name, new BigDecimal(price), 1,
                "", subCategory, 10, featured, "");
    }
}