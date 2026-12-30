package org.yearup.models;

import java.math.BigDecimal;

// What the current cart would cost. The discount fields are null without a valid code,
// and the shipping fields are null until the profile has a state.
public record OrderQuote(BigDecimal subtotal,
                         String discountCode,
                         String discountName,
                         BigDecimal discountRate,
                         BigDecimal discountAmount,
                         String shippingRegion,
                         BigDecimal shippingAmount,
                         BigDecimal total)
{
}
