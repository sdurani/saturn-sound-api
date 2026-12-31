package org.yearup.models;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.List;

// Models a past order with its items and totals
public class OrderDetails
{
    private final Order order;
    private final List<OrderDetailsItem> items;
    private final BigDecimal subtotal;
    private final BigDecimal discountAmount;
    private final BigDecimal total;

    // Constructor
    public OrderDetails(Order order, List<OrderDetailsItem> items, BigDecimal subtotal,
                        BigDecimal discountAmount, BigDecimal total)
    {
        this.order = order;
        this.items = items;
        this.subtotal = subtotal;
        this.discountAmount = discountAmount;
        this.total = total;
    }

    // Getters
    public int getOrderId()
    {
        return order.getOrderId();
    }

    public LocalDateTime getDate()
    {
        return order.getDate();
    }

    public String getAddress()
    {
        return order.getAddress();
    }

    public String getCity()
    {
        return order.getCity();
    }

    public String getState()
    {
        return order.getState();
    }

    public String getZip()
    {
        return order.getZip();
    }

    public List<OrderDetailsItem> getItems()
    {
        return items;
    }

    public BigDecimal getSubtotal()
    {
        return subtotal;
    }

    public BigDecimal getDiscountAmount()
    {
        return discountAmount;
    }

    public BigDecimal getShippingAmount()
    {
        return order.getShippingAmount();
    }

    public BigDecimal getTotal()
    {
        return total;
    }
}
