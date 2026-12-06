package com.enums;

public enum Genre {
    HOMME,
    FEMME,
    TOUS;

    public static Genre fromString(String value) {
        if (value == null || value.isBlank()) {
            return TOUS;
        }
        for (Genre g : values()) {
            if (g.name().equalsIgnoreCase(value.trim())) {
                return g;
            }
        }
        return TOUS;
    }
}
