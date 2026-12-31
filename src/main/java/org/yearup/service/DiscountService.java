package org.yearup.service;

import org.springframework.stereotype.Service;
import org.yearup.models.Discount;

import java.math.BigDecimal;
import java.util.Optional;

// There is only one discount code for now, so it is hardcoded here
@Service
public class DiscountService
{
    private static final Discount STUDENT_DISCOUNT =
            new Discount("REMSEYTHAGOAT", "YearUp Student Discount", new BigDecimal("0.15"));

    // Capital letters and extra spaces do not matter
    public Optional<Discount> findByCode(String code)
    {
        if (code == null || !code.trim().equalsIgnoreCase(STUDENT_DISCOUNT.code())) {
            return Optional.empty();
        }

        return Optional.of(STUDENT_DISCOUNT);
    }
}
