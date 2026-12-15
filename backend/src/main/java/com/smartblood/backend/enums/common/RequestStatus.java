package com.smartblood.backend.enums.common;

public enum RequestStatus {

    // ==========================================================
    // INITIAL REQUEST STATUS
    // ==========================================================
    //
    // Hospital creates a blood request.
    // Blood Bank has not yet accepted or rejected it.
    //
    PENDING,


    // ==========================================================
    // BLOOD BANK APPROVAL
    // ==========================================================
    //
    // Blood Bank has checked availability and accepted
    // the hospital request.
    //
    // This is triggered when Blood Bank clicks ACCEPT.
    //
    APPROVED,


    // ==========================================================
    // DONOR ASSIGNMENT
    // ==========================================================
    //
    // Used when a donor has been assigned to fulfil
    // the blood requirement.
    //
    DONOR_ASSIGNED,


    // ==========================================================
    // REQUEST FULFILLED
    // ==========================================================
    //
    // Blood has been reserved/issued by the Blood Bank
    // for the hospital request.
    //
    FULFILLED,


    // ==========================================================
    // REQUEST COMPLETED
    // ==========================================================
    //
    // Complete end state after the blood requirement
    // has been successfully completed.
    //
    COMPLETED,


    // ==========================================================
    // BLOOD BANK REJECTION
    // ==========================================================
    //
    // Blood Bank rejects the hospital request.
    //
    // This is triggered when Blood Bank clicks REJECT.
    //
    REJECTED,


    // ==========================================================
    // HOSPITAL / SYSTEM CANCELLATION
    // ==========================================================
    //
    // Request was cancelled before completion.
    //
    CANCELLED,


    // ==========================================================
    // REQUEST EXPIRATION
    // ==========================================================
    //
    // Request is no longer valid because the required
    // date/time has passed.
    //
    EXPIRED
}