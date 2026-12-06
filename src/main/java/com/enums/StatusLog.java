package com.enums;

public enum StatusLog {
    BROUILLON,
    ACTIVE,
    LOUE,
    SUSPENDU,
    EXPIRE;

    public static StatusLog fromString(String value) {
        if (value == null || value.isBlank()) {
            return ACTIVE;
        }
        String clean = value.trim();
        for (StatusLog s : values()) {
            if (s.name().equalsIgnoreCase(clean)) {
                return s;
            }
        }
        return ACTIVE;
    }
}
