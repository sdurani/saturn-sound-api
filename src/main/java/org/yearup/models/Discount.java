package org.yearup.models;

import java.math.BigDecimal;

// The rate is a fraction of the item price, so 0.15 means 15% off
public record Discount(String code, String name, BigDecimal rate)
{
}
