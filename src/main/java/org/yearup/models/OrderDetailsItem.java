package org.yearup.models;

import java.math.BigDecimal;

// Models one product inside a past order. The sales price is what the customer paid at checkout,
// before any discount, even if the product's price has changed since.
public class OrderDetailsItem
{
    private final int productId;
    private final String name;
    private final String imageUrl;
    private final BigDecimal salesPrice;
    private final int quantity;
    private final BigDecimal lineTotal;

    // Constructor
    public OrderDetailsItem(int productId, String name, String imageUrl,
                            BigDecimal salesPrice, int quantity, BigDecimal lineTotal)
    {
        this.productId = productId;
        this.name = name;
        this.imageUrl = imageUrl;
        this.salesPrice = salesPrice;
        this.quantity = quantity;
        this.lineTotal = lineTotal;
    }

    // Getters
    public int getProductId()
    {
        return productId;
    }

    public String getName()
    {
        return name;
    }

    public String getImageUrl()
    {
        return imageUrl;
    }

    public BigDecimal getSalesPrice()
    {
        return salesPrice;
    }

    public int getQuantity()
    {
        return quantity;
    }

    public BigDecimal getLineTotal()
    {
        return lineTotal;
    }
}