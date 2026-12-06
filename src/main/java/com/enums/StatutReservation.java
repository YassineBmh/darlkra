package com.enums;

public enum StatutReservation {
    EN_ATTENTE,
    ACCEPTEE,
    REFUSEE,
    ANNULEE;

    public static StatutReservation fromString(String value) {
        if (value == null || value.isBlank()) {
            return EN_ATTENTE;
        }
        String clean = value.trim();
        for (StatutReservation s : values()) {
            if (s.name().equalsIgnoreCase(clean)) {
                return s;
            }
        }
        return EN_ATTENTE;
    }
}
