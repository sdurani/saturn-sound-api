package org.yearup.service;

import org.springframework.stereotype.Service;
import org.yearup.models.ShippingRate;

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.Optional;

// Flat shipping per order, priced by how far the package travels from California
@Service
public class ShippingService
{
    private static final ShippingRate CALIFORNIA = new ShippingRate("California", new BigDecimal("3.99"));
    private static final ShippingRate WEST = new ShippingRate("West", new BigDecimal("5.99"));
    private static final ShippingRate CENTRAL = new ShippingRate("Central", new BigDecimal("7.99"));
    private static final ShippingRate EAST = new ShippingRate("East", new BigDecimal("9.99"));
    private static final ShippingRate ALASKA_HAWAII = new ShippingRate("Alaska and Hawaii", new BigDecimal("14.99"));
    private static final ShippingRate OTHER = new ShippingRate("Other", new BigDecimal("19.99"));

    // Each state is listed by code and by name, so "tx" and "Texas" both work
    private final Map<String, ShippingRate> ratesByState = new HashMap<>();

    public ShippingService()
    {
        addStates(CALIFORNIA, "CA", "California");

        addStates(WEST,
                "AZ", "Arizona", "CO", "Colorado", "ID", "Idaho", "MT", "Montana", "NV", "Nevada",
                "NM", "New Mexico", "OR", "Oregon", "UT", "Utah", "WA", "Washington", "WY", "Wyoming");

        addStates(CENTRAL,
                "AL", "Alabama", "AR", "Arkansas", "IL", "Illinois", "IN", "Indiana", "IA", "Iowa",
                "KS", "Kansas", "KY", "Kentucky", "LA", "Louisiana", "MI", "Michigan", "MN", "Minnesota",
                "MS", "Mississippi", "MO", "Missouri", "NE", "Nebraska", "ND", "North Dakota", "OH", "Ohio",
                "OK", "Oklahoma", "SD", "South Dakota", "TN", "Tennessee", "TX", "Texas", "WI", "Wisconsin");

        addStates(EAST,
                "CT", "Connecticut", "DE", "Delaware", "DC", "District of Columbia", "FL", "Florida",
                "GA", "Georgia", "ME", "Maine", "MD", "Maryland", "MA", "Massachusetts",
                "NH", "New Hampshire", "NJ", "New Jersey", "NY", "New York", "NC", "North Carolina",
                "PA", "Pennsylvania", "RI", "Rhode Island", "SC", "South Carolina", "VT", "Vermont",
                "VA", "Virginia", "WV", "West Virginia");

        addStates(ALASKA_HAWAII, "AK", "Alaska", "HI", "Hawaii");
    }

    // Empty when there is no state to ship to
    public Optional<ShippingRate> findRate(String state)
    {
        if (state == null || state.isBlank()) {
            return Optional.empty();
        }

        return Optional.of(ratesByState.getOrDefault(toKey(state), OTHER));
    }

    private void addStates(ShippingRate rate, String... states)
    {
        for (String state : states) {
            ratesByState.put(toKey(state), rate);
        }
    }

    private String toKey(String state)
    {
        return state.trim().replace(".", "").toUpperCase(Locale.ROOT);
    }
}
