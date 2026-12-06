package com.enums;

public enum StatusRecharge {
    ENCOURS,
    VALIDE,
    REFUSE;

    public static StatusRecharge fromString(String value) {
        if (value == null || value.isBlank()) {
            return ENCOURS;
        }
        String clean = value.trim();
        for (StatusRecharge s : values()) {
            if (s.name().equalsIgnoreCase(clean)) {
                return s;
            }
        }
        return ENCOURS;
    }
}
