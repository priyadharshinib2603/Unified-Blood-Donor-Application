package com.smartblood.backend.dto.donor.response;


import com.smartblood.backend.enums.common.UserRole;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

@Data
@AllArgsConstructor
@NoArgsConstructor
public class DonorLoginResponse {

    private String token;

    private Long donorId;

    private String fullName;

    private String email;

    private UserRole role;

    private String message;

}
