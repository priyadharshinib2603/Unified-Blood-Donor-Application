package com.smartblood.backend.mapper.hospital;

import com.smartblood.backend.dto.hospital.request.HospitalRegisterRequest;
import com.smartblood.backend.dto.hospital.request.UpdateHospitalRequest;
import com.smartblood.backend.dto.hospital.response.HospitalDashboardResponse;
import com.smartblood.backend.dto.hospital.response.HospitalProfileResponse;
import com.smartblood.backend.dto.hospital.response.HospitalRegisterResponse;
import com.smartblood.backend.entity.hospital.Hospital;
import org.springframework.stereotype.Component;

@Component
public class HospitalMapper {

    // ==========================================
    // Register Request -> Hospital Entity
    // ==========================================

    public Hospital toHospital(
            HospitalRegisterRequest request) {

        Hospital hospital = new Hospital();

        // ==========================================
        // Basic Hospital Information
        // ==========================================

        hospital.setHospitalName(
                request.getHospitalName()
        );

        hospital.setHospitalType(
                request.getHospitalType()
        );

        hospital.setLicenseNumber(
                request.getLicenseNumber()
        );


        // ==========================================
        // Contact Information
        // ==========================================

        hospital.setEmail(
                request.getEmail()
        );

        hospital.setPhoneNumber(
                request.getPhoneNumber()
        );

        hospital.setEmergencyContact(
                request.getEmergencyContact()
        );


        // ==========================================
        // Address Information
        // ==========================================

        hospital.setAddress(
                request.getAddress()
        );

        hospital.setDistrict(
                request.getDistrict()
        );

        hospital.setCity(
                request.getCity()
        );

        hospital.setState(
                request.getState()
        );

        hospital.setPincode(
                request.getPincode()
        );


        // ==========================================
        // GPS Location
        // ==========================================

        hospital.setLatitude(
                request.getLatitude()
        );

        hospital.setLongitude(
                request.getLongitude()
        );


        // ==========================================
        // Hospital Facilities
        // ==========================================

        hospital.setTraumaCenter(
                request.getTraumaCenter()
        );

        hospital.setIcuAvailable(
                request.getIcuAvailable()
        );

        hospital.setOrganDonationCenter(
                request.getOrganDonationCenter()
        );

        hospital.setAcceptsEmergencyRequests(
                request.getAcceptsEmergencyRequests()
        );

        hospital.setIs24x7Available(
                request.getIs24x7Available()
        );


        // ==========================================
        // Capacity Information
        // ==========================================

        hospital.setTotalBeds(
                request.getTotalBeds()
        );

        hospital.setIcuBeds(
                request.getIcuBeds()
        );


        return hospital;
    }


    // ==========================================
    // Update Request -> Existing Hospital
    // ==========================================

    public void updateHospitalFromRequest(
            UpdateHospitalRequest request,
            Hospital hospital) {

        // ==========================================
        // Basic Hospital Information
        // ==========================================

        hospital.setHospitalName(
                request.getHospitalName()
        );

        hospital.setHospitalType(
                request.getHospitalType()
        );

        hospital.setLicenseNumber(
                request.getLicenseNumber()
        );


        // ==========================================
        // Contact Information
        // ==========================================

        hospital.setEmail(
                request.getEmail()
        );

        hospital.setPhoneNumber(
                request.getPhoneNumber()
        );

        hospital.setEmergencyContact(
                request.getEmergencyContact()
        );


        // ==========================================
        // Address Information
        // ==========================================

        hospital.setAddress(
                request.getAddress()
        );

        hospital.setDistrict(
                request.getDistrict()
        );

        hospital.setCity(
                request.getCity()
        );

        hospital.setState(
                request.getState()
        );

        hospital.setPincode(
                request.getPincode()
        );


        // ==========================================
        // GPS Location
        // ==========================================

        hospital.setLatitude(
                request.getLatitude()
        );

        hospital.setLongitude(
                request.getLongitude()
        );


        // ==========================================
        // Hospital Facilities
        // ==========================================

        hospital.setTraumaCenter(
                request.getTraumaCenter()
        );

        hospital.setIcuAvailable(
                request.getIcuAvailable()
        );

        hospital.setOrganDonationCenter(
                request.getOrganDonationCenter()
        );

        hospital.setAcceptsEmergencyRequests(
                request.getAcceptsEmergencyRequests()
        );

        hospital.setIs24x7Available(
                request.getIs24x7Available()
        );


        // ==========================================
        // Capacity Information
        // ==========================================

        hospital.setTotalBeds(
                request.getTotalBeds()
        );

        hospital.setIcuBeds(
                request.getIcuBeds()
        );
    }


    // ==========================================
    // Hospital -> Register Response
    // ==========================================

    public HospitalRegisterResponse toRegisterResponse(
            Hospital hospital) {

        HospitalRegisterResponse response =
                new HospitalRegisterResponse();

        response.setId(
                hospital.getId()
        );

        response.setHospitalName(
                hospital.getHospitalName()
        );

        response.setHospitalType(
                hospital.getHospitalType()
        );

        response.setEmail(
                hospital.getEmail()
        );

        response.setPhoneNumber(
                hospital.getPhoneNumber()
        );

        response.setCity(
                hospital.getCity()
        );

        response.setDistrict(
                hospital.getDistrict()
        );

        response.setState(
                hospital.getState()
        );

        response.setHospitalStatus(
                hospital.getHospitalStatus()
        );

        response.setVerificationStatus(
                hospital.getVerificationStatus()
        );

        response.setMessage(
                "Hospital registered successfully. "
                        + "Awaiting administrator verification."
        );

        return response;
    }


    // ==========================================
    // Hospital -> Profile Response
    // ==========================================

    public HospitalProfileResponse toProfileResponse(
            Hospital hospital) {

        HospitalProfileResponse response =
                new HospitalProfileResponse();


        // ==========================================
        // Primary Information
        // ==========================================

        response.setId(
                hospital.getId()
        );


        // ==========================================
        // Basic Hospital Information
        // ==========================================

        response.setHospitalName(
                hospital.getHospitalName()
        );

        response.setHospitalType(
                hospital.getHospitalType()
        );

        response.setLicenseNumber(
                hospital.getLicenseNumber()
        );


        // ==========================================
        // Contact Information
        // ==========================================

        response.setEmail(
                hospital.getEmail()
        );

        response.setPhoneNumber(
                hospital.getPhoneNumber()
        );

        response.setEmergencyContact(
                hospital.getEmergencyContact()
        );


        // ==========================================
        // Address Information
        // ==========================================

        response.setAddress(
                hospital.getAddress()
        );

        response.setDistrict(
                hospital.getDistrict()
        );

        response.setCity(
                hospital.getCity()
        );

        response.setState(
                hospital.getState()
        );

        response.setPincode(
                hospital.getPincode()
        );


        // ==========================================
        // GPS Location Information
        // ==========================================

        response.setLatitude(
                hospital.getLatitude()
        );

        response.setLongitude(
                hospital.getLongitude()
        );


        // ==========================================
        // Hospital Facilities
        // ==========================================

        response.setTraumaCenter(
                hospital.getTraumaCenter()
        );

        response.setIcuAvailable(
                hospital.getIcuAvailable()
        );

        response.setOrganDonationCenter(
                hospital.getOrganDonationCenter()
        );

        response.setAcceptsEmergencyRequests(
                hospital.getAcceptsEmergencyRequests()
        );

        response.setIs24x7Available(
                hospital.getIs24x7Available()
        );


        // ==========================================
        // Capacity Information
        // ==========================================

        response.setTotalBeds(
                hospital.getTotalBeds()
        );

        response.setIcuBeds(
                hospital.getIcuBeds()
        );


        // ==========================================
        // Status Information
        // ==========================================

        response.setHospitalStatus(
                hospital.getHospitalStatus()
        );

        response.setVerificationStatus(
                hospital.getVerificationStatus()
        );

        response.setActive(
                hospital.getActive()
        );


        return response;
    }


    // ==========================================
    // Hospital -> Dashboard Response
    // ==========================================

    public HospitalDashboardResponse toDashboardResponse(
            Hospital hospital) {

        HospitalDashboardResponse response =
                new HospitalDashboardResponse();


        // ==========================================
        // Hospital Information
        // ==========================================

        response.setId(
                hospital.getId()
        );

        response.setHospitalName(
                hospital.getHospitalName()
        );


        // ==========================================
        // Blood Request Statistics
        // ==========================================

        response.setTotalBloodRequests(
                hospital.getTotalBloodRequests()
        );


        // ==========================================
        // Matching Statistics
        // ==========================================

        response.setSuccessfulMatches(
                hospital.getSuccessfulMatches()
        );


        // ==========================================
        // AI Statistics
        // ==========================================

        response.setAverageResponseTimeMinutes(
                hospital.getAverageResponseTimeMinutes()
        );

        response.setAiPriorityScore(
                hospital.getAiPriorityScore()
        );

        response.setHospitalRating(
                hospital.getHospitalRating()
        );


        // ==========================================
        // Hospital Status
        // ==========================================

        response.setHospitalStatus(
                hospital.getHospitalStatus()
        );

        response.setVerificationStatus(
                hospital.getVerificationStatus()
        );


        return response;
    }
}