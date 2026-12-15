package com.smartblood.backend.dto.common;

import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class InventoryMatchResponse {

    private boolean available;

    private String message;
}