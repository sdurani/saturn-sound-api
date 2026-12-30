package org.yearup.models;

import java.math.BigDecimal;

// A named shipping region and what it costs to ship there
public record ShippingRate(String region, BigDecimal amount)
{
}
