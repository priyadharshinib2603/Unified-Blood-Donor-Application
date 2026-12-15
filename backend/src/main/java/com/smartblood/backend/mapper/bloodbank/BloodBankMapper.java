package com.smartblood.backend.mapper.bloodbank;

import com.smartblood.backend.dto.bloodbank.request.BloodBankRegisterRequest;
import com.smartblood.backend.dto.bloodbank.request.UpdateBloodBankRequest;

import com.smartblood.backend.dto.bloodbank.response.BloodBankDashboardResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankProfileResponse;
import com.smartblood.backend.dto.bloodbank.response.BloodBankRegisterResponse;

import com.smartblood.backend.entity.bloodbank.BloodBank;

import org.springframework.stereotype.Component;


/**
 * ==========================================================
 * BLOOD BANK MAPPER
 * ==========================================================
 *
 * Handles conversion between:
 *
 * Request DTO  → BloodBank Entity
 * BloodBank Entity → Response DTO
 *
 * Responsibilities:
 *
 * 1. Registration request mapping
 * 2. Profile update mapping
 * 3. Profile response mapping
 * 4. Registration response mapping
 * 5. Dashboard response mapping
 *
 * ==========================================================
 */

@Component
public class BloodBankMapper {


    // ==========================================================
    // REGISTER REQUEST → ENTITY
    // ==========================================================

    public BloodBank toEntity(
            BloodBankRegisterRequest request) {

        if (request == null) {

            throw new IllegalArgumentException(
                    "Blood Bank registration request cannot be null."
            );
        }

        BloodBank bloodBank = new BloodBank();


        // ======================================================
        // BASIC INFORMATION
        // ======================================================

        bloodBank.setBloodBankName(
                request.getBloodBankName()
        );

        bloodBank.setBloodBankType(
                request.getBloodBankType()
        );

        bloodBank.setRegistrationNumber(
                request.getRegistrationNumber()
        );

        bloodBank.setLicenseNumber(
                request.getLicenseNumber()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        bloodBank.setEmail(
                request.getEmail()
        );

        bloodBank.setPhoneNumber(
                request.getPhoneNumber()
        );

        bloodBank.setEmergencyContact(
                request.getEmergencyContact()
        );


        // ======================================================
        // ADDRESS INFORMATION
        // ======================================================

        bloodBank.setAddress(
                request.getAddress()
        );

        bloodBank.setDistrict(
                request.getDistrict()
        );

        bloodBank.setCity(
                request.getCity()
        );

        bloodBank.setState(
                request.getState()
        );

        bloodBank.setPincode(
                request.getPincode()
        );


        // ======================================================
        // GPS LOCATION
        // ======================================================

        bloodBank.setLatitude(
                request.getLatitude()
        );

        bloodBank.setLongitude(
                request.getLongitude()
        );


        // ======================================================
        // FACILITIES
        // ======================================================

        if (request.getComponentSeparationAvailable() != null) {

            bloodBank.setComponentSeparationAvailable(
                    request.getComponentSeparationAvailable()
            );
        }

        if (request.getIs24x7Available() != null) {

            bloodBank.setIs24x7Available(
                    request.getIs24x7Available()
            );
        }


        // ======================================================
        // STORAGE INFORMATION
        // ======================================================

        if (request.getTotalStorageCapacity() != null) {

            bloodBank.setTotalStorageCapacity(
                    request.getTotalStorageCapacity()
            );
        }


        // ======================================================
        // DEFAULT VALUES
        // ======================================================
        //
        // These fields are intentionally not taken from the
        // registration request because they are managed by the
        // system after registration.
        //
        // ======================================================

        bloodBank.setEmergencyServiceAvailable(true);

        bloodBank.setStorageFacilityAvailable(true);

        bloodBank.setEmergencyLevel(1);

        bloodBank.setAvailableStorageCapacity(0);

        bloodBank.setLowStockAlerts(0);

        bloodBank.setTotalBloodRequestsServed(0);

        bloodBank.setSuccessfulFulfillments(0);

        bloodBank.setEmergencyRequestsHandled(0);

        bloodBank.setAverageUnitsSuppliedPerDay(0);

        bloodBank.setAiPriorityScore(0.0);

        bloodBank.setBloodBankRating(0.0);


        return bloodBank;
    }


    // ==========================================================
    // UPDATE REQUEST → EXISTING ENTITY
    // ==========================================================

    public void updateEntity(
            UpdateBloodBankRequest request,
            BloodBank bloodBank) {

        if (request == null) {

            throw new IllegalArgumentException(
                    "Update request cannot be null."
            );
        }

        if (bloodBank == null) {

            throw new IllegalArgumentException(
                    "Blood Bank entity cannot be null."
            );
        }


        // ======================================================
        // BASIC INFORMATION
        // ======================================================

        if (request.getBloodBankName() != null) {

            bloodBank.setBloodBankName(
                    request.getBloodBankName()
            );
        }

        if (request.getBloodBankType() != null) {

            bloodBank.setBloodBankType(
                    request.getBloodBankType()
            );
        }

        if (request.getRegistrationNumber() != null) {

            bloodBank.setRegistrationNumber(
                    request.getRegistrationNumber()
            );
        }

        if (request.getLicenseNumber() != null) {

            bloodBank.setLicenseNumber(
                    request.getLicenseNumber()
            );
        }


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        if (request.getEmail() != null) {

            bloodBank.setEmail(
                    request.getEmail()
            );
        }

        if (request.getPhoneNumber() != null) {

            bloodBank.setPhoneNumber(
                    request.getPhoneNumber()
            );
        }

        if (request.getEmergencyContact() != null) {

            bloodBank.setEmergencyContact(
                    request.getEmergencyContact()
            );
        }


        // ======================================================
        // ADDRESS INFORMATION
        // ======================================================

        if (request.getAddress() != null) {

            bloodBank.setAddress(
                    request.getAddress()
            );
        }

        if (request.getDistrict() != null) {

            bloodBank.setDistrict(
                    request.getDistrict()
            );
        }

        if (request.getCity() != null) {

            bloodBank.setCity(
                    request.getCity()
            );
        }

        if (request.getState() != null) {

            bloodBank.setState(
                    request.getState()
            );
        }

        if (request.getPincode() != null) {

            bloodBank.setPincode(
                    request.getPincode()
            );
        }


        // ======================================================
        // GPS LOCATION
        // ======================================================

        if (request.getLatitude() != null) {

            bloodBank.setLatitude(
                    request.getLatitude()
            );
        }

        if (request.getLongitude() != null) {

            bloodBank.setLongitude(
                    request.getLongitude()
            );
        }


        // ======================================================
        // FACILITIES
        // ======================================================

        if (request.getComponentSeparationAvailable() != null) {

            bloodBank.setComponentSeparationAvailable(
                    request.getComponentSeparationAvailable()
            );
        }

        if (request.getEmergencyServiceAvailable() != null) {

            bloodBank.setEmergencyServiceAvailable(
                    request.getEmergencyServiceAvailable()
            );
        }

        if (request.getStorageFacilityAvailable() != null) {

            bloodBank.setStorageFacilityAvailable(
                    request.getStorageFacilityAvailable()
            );
        }

        if (request.getIs24x7Available() != null) {

            bloodBank.setIs24x7Available(
                    request.getIs24x7Available()
            );
        }


        // ======================================================
        // EMERGENCY LEVEL
        // ======================================================

        if (request.getEmergencyLevel() != null) {

            bloodBank.setEmergencyLevel(
                    request.getEmergencyLevel()
            );
        }


        // ======================================================
        // STORAGE INFORMATION
        // ======================================================

        if (request.getTotalStorageCapacity() != null) {

            bloodBank.setTotalStorageCapacity(
                    request.getTotalStorageCapacity()
            );
        }

        if (request.getAvailableStorageCapacity() != null) {

            bloodBank.setAvailableStorageCapacity(
                    request.getAvailableStorageCapacity()
            );
        }

        if (request.getLowStockAlerts() != null) {

            bloodBank.setLowStockAlerts(
                    request.getLowStockAlerts()
            );
        }


        // ======================================================
        // REQUEST / INVENTORY STATISTICS
        // ======================================================

        if (request.getTotalBloodRequestsServed() != null) {

            bloodBank.setTotalBloodRequestsServed(
                    request.getTotalBloodRequestsServed()
            );
        }

        if (request.getSuccessfulFulfillments() != null) {

            bloodBank.setSuccessfulFulfillments(
                    request.getSuccessfulFulfillments()
            );
        }

        if (request.getEmergencyRequestsHandled() != null) {

            bloodBank.setEmergencyRequestsHandled(
                    request.getEmergencyRequestsHandled()
            );
        }

        if (request.getAverageUnitsSuppliedPerDay() != null) {

            bloodBank.setAverageUnitsSuppliedPerDay(
                    request.getAverageUnitsSuppliedPerDay()
            );
        }


        // ======================================================
        // AI / RATING
        // ======================================================

        if (request.getAiPriorityScore() != null) {

            bloodBank.setAiPriorityScore(
                    request.getAiPriorityScore()
            );
        }

        if (request.getBloodBankRating() != null) {

            bloodBank.setBloodBankRating(
                    request.getBloodBankRating()
            );
        }
    }


    // ==========================================================
    // ENTITY → PROFILE RESPONSE
    // ==========================================================

    public BloodBankProfileResponse toProfileResponse(
            BloodBank bloodBank) {

        if (bloodBank == null) {

            throw new IllegalArgumentException(
                    "Blood Bank cannot be null."
            );
        }

        BloodBankProfileResponse response =
                new BloodBankProfileResponse();

        mapCommonFields(
                bloodBank,
                response
        );

        return response;
    }


    // ==========================================================
    // ENTITY → REGISTER RESPONSE
    // ==========================================================

    public BloodBankRegisterResponse toRegisterResponse(
            BloodBank bloodBank,
            String message) {

        if (bloodBank == null) {

            throw new IllegalArgumentException(
                    "Blood Bank cannot be null."
            );
        }

        BloodBankRegisterResponse response =
                new BloodBankRegisterResponse();


        // ======================================================
        // PRIMARY INFORMATION
        // ======================================================

        response.setId(
                bloodBank.getId()
        );


        // ======================================================
        // BASIC INFORMATION
        // ======================================================

        response.setBloodBankName(
                bloodBank.getBloodBankName()
        );

        response.setBloodBankType(
                bloodBank.getBloodBankType()
        );

        response.setRegistrationNumber(
                bloodBank.getRegistrationNumber()
        );

        response.setLicenseNumber(
                bloodBank.getLicenseNumber()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        response.setEmail(
                bloodBank.getEmail()
        );

        response.setPhoneNumber(
                bloodBank.getPhoneNumber()
        );

        response.setEmergencyContact(
                bloodBank.getEmergencyContact()
        );


        // ======================================================
        // ADDRESS
        // ======================================================

        response.setAddress(
                bloodBank.getAddress()
        );

        response.setDistrict(
                bloodBank.getDistrict()
        );

        response.setCity(
                bloodBank.getCity()
        );

        response.setState(
                bloodBank.getState()
        );

        response.setPincode(
                bloodBank.getPincode()
        );


        // ======================================================
        // GPS
        // ======================================================

        response.setLatitude(
                bloodBank.getLatitude()
        );

        response.setLongitude(
                bloodBank.getLongitude()
        );


        // ======================================================
        // FACILITIES
        // ======================================================

        response.setComponentSeparationAvailable(
                bloodBank.getComponentSeparationAvailable()
        );

        response.setEmergencyServiceAvailable(
                bloodBank.getEmergencyServiceAvailable()
        );

        response.setStorageFacilityAvailable(
                bloodBank.getStorageFacilityAvailable()
        );

        response.setIs24x7Available(
                bloodBank.getIs24x7Available()
        );


        // ======================================================
        // STORAGE
        // ======================================================

        response.setTotalStorageCapacity(
                bloodBank.getTotalStorageCapacity()
        );

        response.setAvailableStorageCapacity(
                bloodBank.getAvailableStorageCapacity()
        );

        response.setLowStockAlerts(
                bloodBank.getLowStockAlerts()
        );


        // ======================================================
        // STATUS
        // ======================================================

        response.setBloodBankStatus(
                bloodBank.getBloodBankStatus()
        );

        response.setVerificationStatus(
                bloodBank.getVerificationStatus()
        );

        response.setActive(
                bloodBank.getActive()
        );


        // ======================================================
        // MESSAGE
        // ======================================================

        response.setMessage(message);


        return response;
    }


    // ==========================================================
    // ENTITY → DASHBOARD RESPONSE
    // ==========================================================

    public BloodBankDashboardResponse toDashboardResponse(
            BloodBank bloodBank) {

        if (bloodBank == null) {

            throw new IllegalArgumentException(
                    "Blood Bank cannot be null."
            );
        }

        BloodBankDashboardResponse response =
                new BloodBankDashboardResponse();


        // ======================================================
        // PRIMARY INFORMATION
        // ======================================================

        response.setId(
                bloodBank.getId()
        );


        // ======================================================
        // BASIC INFORMATION
        // ======================================================

        response.setBloodBankName(
                bloodBank.getBloodBankName()
        );

        response.setBloodBankType(
                bloodBank.getBloodBankType()
        );

        response.setRegistrationNumber(
                bloodBank.getRegistrationNumber()
        );

        response.setLicenseNumber(
                bloodBank.getLicenseNumber()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        response.setEmail(
                bloodBank.getEmail()
        );

        response.setPhoneNumber(
                bloodBank.getPhoneNumber()
        );

        response.setEmergencyContact(
                bloodBank.getEmergencyContact()
        );


        // ======================================================
        // ADDRESS
        // ======================================================

        response.setAddress(
                bloodBank.getAddress()
        );

        response.setDistrict(
                bloodBank.getDistrict()
        );

        response.setCity(
                bloodBank.getCity()
        );

        response.setState(
                bloodBank.getState()
        );

        response.setPincode(
                bloodBank.getPincode()
        );


        // ======================================================
        // GPS LOCATION
        // ======================================================

        response.setLatitude(
                bloodBank.getLatitude()
        );

        response.setLongitude(
                bloodBank.getLongitude()
        );


        // ======================================================
        // ASSOCIATED HOSPITAL
        // ======================================================

        if (bloodBank.getHospital() != null) {

            response.setHospitalId(
                    bloodBank.getHospital().getId()
            );

            response.setHospitalName(
                    bloodBank.getHospital().getHospitalName()
            );
        }


        // ======================================================
        // FACILITIES
        // ======================================================

        response.setComponentSeparationAvailable(
                bloodBank.getComponentSeparationAvailable()
        );

        response.setEmergencyServiceAvailable(
                bloodBank.getEmergencyServiceAvailable()
        );

        response.setStorageFacilityAvailable(
                bloodBank.getStorageFacilityAvailable()
        );

        response.setIs24x7Available(
                bloodBank.getIs24x7Available()
        );

        response.setEmergencyLevel(
                bloodBank.getEmergencyLevel()
        );


        // ======================================================
        // STORAGE
        // ======================================================

        response.setTotalStorageCapacity(
                bloodBank.getTotalStorageCapacity()
        );

        response.setAvailableStorageCapacity(
                bloodBank.getAvailableStorageCapacity()
        );

        response.setLowStockAlerts(
                bloodBank.getLowStockAlerts()
        );


        // ======================================================
        // REQUEST STATISTICS
        // ======================================================

        response.setTotalBloodRequestsServed(
                bloodBank.getTotalBloodRequestsServed()
        );

        response.setSuccessfulFulfillments(
                bloodBank.getSuccessfulFulfillments()
        );

        response.setEmergencyRequestsHandled(
                bloodBank.getEmergencyRequestsHandled()
        );

        response.setAverageUnitsSuppliedPerDay(
                bloodBank.getAverageUnitsSuppliedPerDay()
        );


        // ======================================================
        // AI / RATING
        // ======================================================

        response.setAiPriorityScore(
                bloodBank.getAiPriorityScore()
        );

        response.setBloodBankRating(
                bloodBank.getBloodBankRating()
        );


        // ======================================================
        // STATUS
        // ======================================================

        response.setBloodBankStatus(
                bloodBank.getBloodBankStatus()
        );

        response.setVerificationStatus(
                bloodBank.getVerificationStatus()
        );

        response.setActive(
                bloodBank.getActive()
        );


        return response;
    }


    // ==========================================================
    // COMMON PROFILE FIELD MAPPING
    // ==========================================================

    private void mapCommonFields(
            BloodBank bloodBank,
            BloodBankProfileResponse response) {


        // ======================================================
        // PRIMARY INFORMATION
        // ======================================================

        response.setId(
                bloodBank.getId()
        );


        // ======================================================
        // BASIC INFORMATION
        // ======================================================

        response.setBloodBankName(
                bloodBank.getBloodBankName()
        );

        response.setBloodBankType(
                bloodBank.getBloodBankType()
        );

        response.setRegistrationNumber(
                bloodBank.getRegistrationNumber()
        );

        response.setLicenseNumber(
                bloodBank.getLicenseNumber()
        );


        // ======================================================
        // CONTACT INFORMATION
        // ======================================================

        response.setEmail(
                bloodBank.getEmail()
        );

        response.setPhoneNumber(
                bloodBank.getPhoneNumber()
        );

        response.setEmergencyContact(
                bloodBank.getEmergencyContact()
        );


        // ======================================================
        // ADDRESS
        // ======================================================

        response.setAddress(
                bloodBank.getAddress()
        );

        response.setDistrict(
                bloodBank.getDistrict()
        );

        response.setCity(
                bloodBank.getCity()
        );

        response.setState(
                bloodBank.getState()
        );

        response.setPincode(
                bloodBank.getPincode()
        );


        // ======================================================
        // GPS
        // ======================================================

        response.setLatitude(
                bloodBank.getLatitude()
        );

        response.setLongitude(
                bloodBank.getLongitude()
        );


        // ======================================================
        // FACILITIES
        // ======================================================

        response.setComponentSeparationAvailable(
                bloodBank.getComponentSeparationAvailable()
        );

        response.setEmergencyServiceAvailable(
                bloodBank.getEmergencyServiceAvailable()
        );

        response.setStorageFacilityAvailable(
                bloodBank.getStorageFacilityAvailable()
        );

        response.setIs24x7Available(
                bloodBank.getIs24x7Available()
        );


        // ======================================================
        // STORAGE
        // ======================================================

        response.setTotalStorageCapacity(
                bloodBank.getTotalStorageCapacity()
        );

        response.setAvailableStorageCapacity(
                bloodBank.getAvailableStorageCapacity()
        );

        response.setLowStockAlerts(
                bloodBank.getLowStockAlerts()
        );


        // ======================================================
        // REQUEST STATISTICS
        // ======================================================

        response.setTotalBloodRequestsServed(
                bloodBank.getTotalBloodRequestsServed()
        );

        response.setSuccessfulFulfillments(
                bloodBank.getSuccessfulFulfillments()
        );

        response.setEmergencyRequestsHandled(
                bloodBank.getEmergencyRequestsHandled()
        );

        response.setAverageUnitsSuppliedPerDay(
                bloodBank.getAverageUnitsSuppliedPerDay()
        );


        // ======================================================
        // AI / RATING
        // ======================================================

        response.setAiPriorityScore(
                bloodBank.getAiPriorityScore()
        );

        response.setBloodBankRating(
                bloodBank.getBloodBankRating()
        );


        // ======================================================
        // STATUS
        // ======================================================

        response.setBloodBankStatus(
                bloodBank.getBloodBankStatus()
        );

        response.setVerificationStatus(
                bloodBank.getVerificationStatus()
        );

        response.setActive(
                bloodBank.getActive()
        );
    }
}