package com.smartblood.backend.dto.admin.request;

import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class AdminBloodBankActiveRequest {

    @NotNull
    private Boolean active;
}
