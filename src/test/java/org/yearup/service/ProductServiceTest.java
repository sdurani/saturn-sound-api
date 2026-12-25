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
import java.util.Optional;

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

    @Test
    void update_shouldSaveAllEditableFieldsAndKeepTheOriginalId()
    {
        // arrange
        int productId = 1;
        Product existing = new Product(productId, "Original LP", new BigDecimal("29.99"),
                1, "Original pressing", "Rock", 50, true, "original.jpg");
        Product changes = new Product(99, "Updated CD", new BigDecimal("19.99"),
                2, "Remastered edition", "Jazz", 100, false, "updated.jpg");

        when(productRepository.findById(productId)).thenReturn(Optional.of(existing));
        when(productRepository.save(existing)).thenReturn(existing);

        // act
        Product actual = productService.update(productId, changes);

        // assert
        assertEquals(100, actual.getStock());
        assertEquals(productId, actual.getProductId());
        assertEquals(changes.getName(), actual.getName());
        assertEquals(changes.getPrice(), actual.getPrice());
        assertEquals(changes.getCategoryId(), actual.getCategoryId());
        assertEquals(changes.getDescription(), actual.getDescription());
        assertEquals(changes.getSubCategory(), actual.getSubCategory());
        assertEquals(changes.isFeatured(), actual.isFeatured());
        assertEquals(changes.getImageUrl(), actual.getImageUrl());
    }
}