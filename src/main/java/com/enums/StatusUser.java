package com.enums;

public enum StatusUser {
    ACTIVE,
    INACTIVE;

    public static StatusUser fromString(String value) {
        if (value == null || value.isBlank()) {
            return ACTIVE;
        }
        String clean = value.trim();
        for (StatusUser s : values()) {
            if (s.name().equalsIgnoreCase(clean)) {
                return s;
            }
        }
        return ACTIVE;
    }
}
