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
        assertEquals("Home orbit", byCode.region());
        assertEquals(new BigDecimal("3.99"), byCode.amount());
        assertEquals(byCode, byName);
    }

    @Test
    void findRate_whenStateIsUnknown_shouldShipToUnchartedGalaxy()
    {
        // act
        ShippingRate rate = shippingService.findRate("Ontario").orElseThrow();

        // assert
        assertEquals("Uncharted galaxy", rate.region());
    }

    @Test
    void findRate_whenStateIsBlank_shouldBeEmpty()
    {
        assertTrue(shippingService.findRate("  ").isEmpty());
        assertTrue(shippingService.findRate(null).isEmpty());
    }
}
