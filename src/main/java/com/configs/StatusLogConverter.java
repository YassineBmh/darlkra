package com.configs;

import com.enums.StatusLog;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class StatusLogConverter implements AttributeConverter<StatusLog, String> {

    @Override
    public String convertToDatabaseColumn(StatusLog attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public StatusLog convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return StatusLog.fromString(dbData);
    }
}
