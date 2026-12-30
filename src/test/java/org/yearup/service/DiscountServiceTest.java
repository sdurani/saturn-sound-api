package org.yearup.service;

import org.junit.jupiter.api.Test;
import org.yearup.models.Discount;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

class DiscountServiceTest
{
    private final DiscountService discountService = new DiscountService();

    @Test
    void findByCode_shouldIgnoreCapitalsAndSpaces()
    {
        // act
        Discount discount = discountService.findByCode(" remseyTHAgoat ").orElseThrow();

        // assert
        assertEquals("REMSEYTHAGOAT", discount.code());
        assertEquals(new BigDecimal("0.15"), discount.rate());
    }

    @Test
    void findByCode_whenCodeIsUnknown_shouldBeEmpty()
    {
        assertTrue(discountService.findByCode("FREERECORDS").isEmpty());
        assertTrue(discountService.findByCode("").isEmpty());
        assertTrue(discountService.findByCode(null).isEmpty());
    }
}
