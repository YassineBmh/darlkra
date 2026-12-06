package com.configs;

import com.enums.Role;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

/**
 * Convertisseur JPA pour Role : gère de manière transparente les variations
 * de casse (ETUDIANT, Etudiant, ADMIN, Admin, LOCATAIRE, Locataire) entre la base et Java.
 */
@Converter(autoApply = true)
public class RoleConverter implements AttributeConverter<Role, String> {

    @Override
    public String convertToDatabaseColumn(Role attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public Role convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return Role.fromString(dbData);
    }
}
