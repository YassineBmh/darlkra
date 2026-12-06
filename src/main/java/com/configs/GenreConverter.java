package com.configs;

import com.enums.Genre;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

/**
 * Convertisseur JPA pour Genre : gère de manière transparente les variations
 * de casse (HOMME, Homme, homme, FEMME, Femme, TOUS, Tous) entre la base de données et Java.
 */
@Converter(autoApply = true)
public class GenreConverter implements AttributeConverter<Genre, String> {

    @Override
    public String convertToDatabaseColumn(Genre attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public Genre convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return Genre.fromString(dbData);
    }
}
