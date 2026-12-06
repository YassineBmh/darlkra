package com.enums;

public enum Role {
    ETUDIANT,
    ADMIN,
    LOCATAIRE;

    public static Role fromString(String value) {
        if (value == null || value.isBlank()) {
            return ETUDIANT;
        }
        for (Role r : values()) {
            if (r.name().equalsIgnoreCase(value.trim())) {
                return r;
            }
        }
        return ETUDIANT;
    }
}
