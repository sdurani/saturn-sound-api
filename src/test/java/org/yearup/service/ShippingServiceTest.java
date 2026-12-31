package org.yearup.service;

import org.junit.jupiter.api.Test;
import org.yearup.models.ShippingRate;

import java.math.BigDecimal;

import static org.junit.jupiter.api.Assertions.*;

class ShippingServiceTest
{
    private final ShippingService shippingService = new ShippingService();

    @Test
    void findRate_shouldAcceptStateCodesAndNames()
    {
        // act
        ShippingRate byCode = shippingService.findRate(" ca ").orElseThrow();
        ShippingRate byName = shippingService.findRate("California").orElseThrow();

        // assert
        assertEquals("California", byCode.region());
        assertEquals(new BigDecimal("3.99"), byCode.amount());
        assertEquals(byCode, byName);
    }

    @Test
    void findRate_whenStateIsUnknown_shouldUseTheOtherRegion()
    {
        // act
        ShippingRate rate = shippingService.findRate("Ontario").orElseThrow();

        // assert
        assertEquals("Other", rate.region());
    }

    @Test
    void findRate_whenStateIsBlank_shouldBeEmpty()
    {
        assertTrue(shippingService.findRate("  ").isEmpty());
        assertTrue(shippingService.findRate(null).isEmpty());
    }
}
