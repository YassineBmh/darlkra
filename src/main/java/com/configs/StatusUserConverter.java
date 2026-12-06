package com.configs;

import com.enums.StatusUser;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class StatusUserConverter implements AttributeConverter<StatusUser, String> {

    @Override
    public String convertToDatabaseColumn(StatusUser attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public StatusUser convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return StatusUser.fromString(dbData);
    }
}
