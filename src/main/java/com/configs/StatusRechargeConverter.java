package com.configs;

import com.enums.StatusRecharge;
import jakarta.persistence.AttributeConverter;
import jakarta.persistence.Converter;

@Converter(autoApply = true)
public class StatusRechargeConverter implements AttributeConverter<StatusRecharge, String> {

    @Override
    public String convertToDatabaseColumn(StatusRecharge attribute) {
        return attribute != null ? attribute.name() : null;
    }

    @Override
    public StatusRecharge convertToEntityAttribute(String dbData) {
        if (dbData == null || dbData.isBlank()) {
            return null;
        }
        return StatusRecharge.fromString(dbData);
    }
}
