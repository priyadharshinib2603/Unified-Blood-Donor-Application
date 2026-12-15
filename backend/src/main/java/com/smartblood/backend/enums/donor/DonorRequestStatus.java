package com.smartblood.backend.enums.donor;

public enum DonorRequestStatus {

    // Request has been created but not yet sent
    PENDING,

    // Request has been sent to donor
    SENT,

    // Donor accepted the request
    ACCEPTED,

    // Donor rejected the request
    REJECTED,

    // Donor did not respond within the allowed time
    NO_RESPONSE,

    // Request expired
    EXPIRED,

    // Request cancelled by the system/hospital
    CANCELLED
}