package org.yearup.utils;

import java.math.BigDecimal;
import java.math.RoundingMode;

// Calculates a line total
public class PriceCalculator
{
    private PriceCalculator()
    {
    }

    public static BigDecimal lineTotal(BigDecimal price, int quantity, BigDecimal discountRate)
    {
        BigDecimal subTotal = price.multiply(BigDecimal.valueOf(quantity));
        BigDecimal discountAmount = subTotal.multiply(discountRate);
        BigDecimal total = subTotal.subtract(discountAmount);

        return total.setScale(2, RoundingMode.HALF_UP);
    }
}