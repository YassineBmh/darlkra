package com.configs;

import com.enums.TypeLog;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

/**
 * Convertisseur JPA pour TypeLog : gère de manière transparente les variations
 * de casse (STUDIO, Studio, CHAMBRE, Chambre, APPARTEMENT, Appartement) entre la base et Java.
 */
@Converter(autoApply = true)
public class TypeLogConverter implements AttributeConverter<TypeLog, String> {

    @Override
    public String convertToDatabaseColumn(TypeLog attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public TypeLog convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return TypeLog.fromString(dbData);
    }
}
