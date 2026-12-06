package com.configs;

import com.enums.StatutReservation;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class StatutReservationConverter implements AttributeConverter<StatutReservation, String> {

    @Override
    public String convertToDatabaseColumn(StatutReservation attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public StatutReservation convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return StatutReservation.fromString(dbData);
    }
}
