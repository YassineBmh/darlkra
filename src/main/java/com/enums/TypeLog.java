package com.enums;

public enum TypeLog {
    STUDIO,
    CHAMBRE,
    APPARTEMENT;

    public static TypeLog fromString(String value) {
        if (value == null || value.isBlank()) {
            return null;
        }
        for (TypeLog t : values()) {
            if (t.name().equalsIgnoreCase(value.trim())) {
                return t;
            }
        }
        return null;
    }
}
