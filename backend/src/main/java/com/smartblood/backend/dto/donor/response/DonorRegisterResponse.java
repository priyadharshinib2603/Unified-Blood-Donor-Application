package com.smartblood.backend.dto.donor.response;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class DonorRegisterResponse {

    private Long donorId;

    private String fullName;

    private String email;

    private String message;
}