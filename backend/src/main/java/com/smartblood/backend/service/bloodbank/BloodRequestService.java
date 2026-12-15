    package com.smartblood.backend.service.bloodbank;
    
    import com.smartblood.backend.ai.decision.DecisionResult;
    import com.smartblood.backend.dto.bloodbank.response.BloodBankRequestResponse;
    import com.smartblood.backend.entity.bloodbank.BloodBank;
    import com.smartblood.backend.entity.bloodbank.BloodRequest;
    import com.smartblood.backend.enums.common.RequestStatus;
    import com.smartblood.backend.enums.donor.BloodGroup;
    import com.smartblood.backend.exception.BadRequestException;
    import com.smartblood.backend.exception.ResourceNotFoundException;
    import com.smartblood.backend.repository.bloodbank.BloodBankRepository;
    import com.smartblood.backend.repository.bloodbank.BloodRequestRepository;
    import com.smartblood.backend.service.ai.AIRecommendationService;
    import com.smartblood.backend.service.notification.NotificationService;
    
    import org.springframework.stereotype.Service;
    import org.springframework.transaction.annotation.Transactional;
    
    import java.time.LocalDate;
    import java.util.List;
    
    @Service
    public class BloodRequestService {
    
        // ==========================================================
        // DEPENDENCIES
        // ==========================================================
    
        private final BloodRequestRepository bloodRequestRepository;
    
        private final BloodBankRepository bloodBankRepository;
    
        private final BloodInventoryService bloodInventoryService;
    
        private final NotificationService notificationService;
    
        private final AIRecommendationService aiRecommendationService;
    
    
        // ==========================================================
        // CONSTRUCTOR
        // ==========================================================
    
        public BloodRequestService(
                BloodRequestRepository bloodRequestRepository,
                BloodBankRepository bloodBankRepository,
                BloodInventoryService bloodInventoryService,
                NotificationService notificationService,
                AIRecommendationService aiRecommendationService) {
    
            this.bloodRequestRepository =
                    bloodRequestRepository;
    
            this.bloodBankRepository =
                    bloodBankRepository;
    
            this.bloodInventoryService =
                    bloodInventoryService;
    
            this.notificationService =
                    notificationService;
    
            this.aiRecommendationService =
                    aiRecommendationService;
        }
    
    
        // ==========================================================
        // CREATE BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest saveRequest(
                BloodRequest request) {
    
            validateRequest(request);
    
            processRequest(request);
    
            BloodRequest savedRequest =
                    bloodRequestRepository.save(request);
    
            processAIRecommendation(savedRequest);
    
            return bloodRequestRepository.save(
                    savedRequest
            );
        }
    
    
        // ==========================================================
        // GET ALL ACTIVE REQUESTS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getAllRequests() {
    
            return bloodRequestRepository
                    .findByActive(true);
        }
    
    
        // ==========================================================
        // GET REQUEST BY ID
        // ==========================================================
    
        @Transactional(readOnly = true)
        public BloodRequest getRequestById(
                Long id) {
    
            validateId(id);
    
            return bloodRequestRepository
                    .findById(id)
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Blood Request not found with ID : "
                                            + id
                            )
                    );
        }
    
    
        // ==========================================================
        // GET ACTIVE REQUEST BY ID
        // ==========================================================
    
        @Transactional(readOnly = true)
        public BloodRequest getActiveRequestById(
                Long id) {
    
            validateId(id);
    
            return bloodRequestRepository
                    .findByIdAndActive(id, true)
                    .orElseThrow(() ->
                            new ResourceNotFoundException(
                                    "Active Blood Request not found with ID : "
                                            + id
                            )
                    );
        }
    
    
        // ==========================================================
        // UPDATE BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest updateRequest(
                Long id,
                BloodRequest updatedRequest) {
    
            validateId(id);
    
            if (updatedRequest == null) {
    
                throw new BadRequestException(
                        "Updated Blood Request cannot be null."
                );
            }
    
            BloodRequest existingRequest =
                    getActiveRequestById(id);
    
            if (existingRequest.getStatus()
                    != RequestStatus.PENDING) {
    
                throw new BadRequestException(
                        "Only PENDING blood requests can be edited."
                );
            }
    
            validateRequest(updatedRequest);
    
            updatedRequest.setId(
                    existingRequest.getId()
            );
    
            updatedRequest.setHospital(
                    existingRequest.getHospital()
            );
    
            updatedRequest.setCreatedAt(
                    existingRequest.getCreatedAt()
            );
    
            updatedRequest.setUpdatedAt(
                    existingRequest.getUpdatedAt()
            );
    
            updatedRequest.setActive(true);
    
            updatedRequest.setStatus(
                    RequestStatus.PENDING
            );
    
            updatedRequest.setReservedUnits(
                    existingRequest.getReservedUnits()
            );
    
            updatedRequest.setFulfilledByBloodBank(
                    existingRequest.getFulfilledByBloodBank()
            );
    
            updatedRequest.setSearchRadiusKm(
                    existingRequest.getSearchRadiusKm()
            );
    
            // ------------------------------------------------------
            // RESET AI
            // ------------------------------------------------------
    
            updatedRequest.setAiProcessed(false);
    
            updatedRequest.setAiPriorityScore(0.0);
    
            updatedRequest.setRecommendedDonors(0);
    
            updatedRequest.setAiDecision(null);
    
            BloodRequest savedRequest =
                    bloodRequestRepository.save(
                            updatedRequest
                    );
    
            processAIRecommendation(
                    savedRequest
            );
    
            return bloodRequestRepository.save(
                    savedRequest
            );
        }
    
    
        // ==========================================================
        // DELETE REQUEST
        // ==========================================================
    
        @Transactional
        public void deleteRequest(
                Long id) {
    
            BloodRequest request =
                    getActiveRequestById(id);
    
            if (request.getStatus()
                    == RequestStatus.COMPLETED) {
    
                throw new BadRequestException(
                        "Completed request cannot be deleted."
                );
            }
    
            request.setActive(false);
    
            bloodRequestRepository.save(
                    request
            );
        }
    
    
        // ==========================================================
        // GET PENDING REQUESTS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getPendingRequests() {
    
            return bloodRequestRepository
                    .findByActiveAndStatus(
                            true,
                            RequestStatus.PENDING
                    );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY STATUS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getRequestsByStatus(
                RequestStatus status) {
    
            if (status == null) {
    
                throw new BadRequestException(
                        "Request status cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByActiveAndStatus(
                            true,
                            status
                    );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY BLOOD GROUP
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getRequestsByBloodGroup(
                BloodGroup bloodGroup) {
    
            if (bloodGroup == null) {
    
                throw new BadRequestException(
                        "Blood Group cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByBloodGroupAndActive(
                            bloodGroup,
                            true
                    );
        }
    
    
        // ==========================================================
        // GET MY BLOOD BANK REQUEST BY ID
        // ==========================================================
    
        @Transactional(readOnly = true)
        public BloodBankRequestResponse
        getMyBloodBankRequestById(
                String email,
                Long requestId) {
    
            if (email == null ||
                    email.trim().isEmpty()) {
    
                throw new BadRequestException(
                        "Authenticated Blood Bank email is required."
                );
            }
    
            validateId(requestId);
    
            BloodBank bloodBank =
                    bloodBankRepository
                            .findByEmailAndActive(
                                    email,
                                    true
                            )
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Active Blood Bank not found for email: "
                                                    + email
                                    )
                            );
    
            return getBloodBankRequestById(
                    requestId,
                    bloodBank.getId()
            );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY HOSPITAL
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getRequestsByHospital(
                Long hospitalId) {
    
            validateId(hospitalId);
    
            return bloodRequestRepository
                    .findByHospital_IdAndActive(
                            hospitalId,
                            true
                    );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY REQUIRED DATE
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getRequestsByRequiredDate(
                LocalDate requiredDate) {
    
            if (requiredDate == null) {
    
                throw new BadRequestException(
                        "Required Date cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByRequiredDateAndActive(
                            requiredDate,
                            true
                    );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY BLOOD GROUP + STATUS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest>
        getRequestsByBloodGroupAndStatus(
                BloodGroup bloodGroup,
                RequestStatus status) {
    
            if (bloodGroup == null) {
    
                throw new BadRequestException(
                        "Blood Group cannot be null."
                );
            }
    
            if (status == null) {
    
                throw new BadRequestException(
                        "Request status cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByBloodGroupAndActiveAndStatus(
                            bloodGroup,
                            true,
                            status
                    );
        }
    
    
        // ==========================================================
        // GET REQUESTS BY HOSPITAL + STATUS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest>
        getRequestsByHospitalAndStatus(
                Long hospitalId,
                RequestStatus status) {
    
            validateId(hospitalId);
    
            if (status == null) {
    
                throw new BadRequestException(
                        "Request status cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByHospital_IdAndActiveAndStatus(
                            hospitalId,
                            true,
                            status
                    );
        }
    
    
        // ==========================================================
        // GET ACTIVE REQUESTS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest> getActiveRequests() {
    
            return bloodRequestRepository
                    .findByActive(true);
        }
    
    
        // ==========================================================
        // DASHBOARD STATISTICS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public long getPendingRequestCount() {
    
            return bloodRequestRepository
                    .countByStatusAndActive(
                            RequestStatus.PENDING,
                            true
                    );
        }
    
    
        @Transactional(readOnly = true)
        public long getFulfilledRequestCount() {
    
            return bloodRequestRepository
                    .countByStatusAndActive(
                            RequestStatus.FULFILLED,
                            true
                    );
        }
    
    
        @Transactional(readOnly = true)
        public long getCompletedRequestCount() {
    
            return bloodRequestRepository
                    .countByStatusAndActive(
                            RequestStatus.COMPLETED,
                            true
                    );
        }
    
    
        // ==========================================================
        // HOSPITAL REQUEST STATISTICS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public long getHospitalRequestCount(
                Long hospitalId) {
    
            validateId(hospitalId);
    
            return bloodRequestRepository
                    .countByHospital_IdAndActive(
                            hospitalId,
                            true
                    );
        }
    
    
        @Transactional(readOnly = true)
        public long getHospitalPendingRequestCount(
                Long hospitalId) {
    
            validateId(hospitalId);
    
            return bloodRequestRepository
                    .countByHospital_IdAndActiveAndStatus(
                            hospitalId,
                            true,
                            RequestStatus.PENDING
                    );
        }
    
    
        @Transactional(readOnly = true)
        public long getHospitalFulfilledRequestCount(
                Long hospitalId) {
    
            validateId(hospitalId);
    
            return bloodRequestRepository
                    .countByHospital_IdAndActiveAndStatus(
                            hospitalId,
                            true,
                            RequestStatus.FULFILLED
                    );
        }
    
    
        @Transactional(readOnly = true)
        public long getHospitalCompletedRequestCount(
                Long hospitalId) {
    
            validateId(hospitalId);
    
            return bloodRequestRepository
                    .countByHospital_IdAndActiveAndStatus(
                            hospitalId,
                            true,
                            RequestStatus.COMPLETED
                    );
        }
    
    
        // ==========================================================
        // BLOOD BANK - APPROVE REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest approveRequest(
                Long requestId,
                Long bloodBankId) {
    
            validateId(requestId);
    
            validateBloodBankId(
                    bloodBankId
            );
    
            BloodRequest request =
                    getActiveRequestById(
                            requestId
                    );
    
            if (request.getStatus()
                    != RequestStatus.PENDING) {
    
                throw new BadRequestException(
                        "Only PENDING requests can be APPROVED."
                );
            }
    
            BloodBank bloodBank =
                    bloodBankRepository
                            .findByIdAndActive(
                                    bloodBankId,
                                    true
                            )
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Active Blood Bank not found with ID : "
                                                    + bloodBankId
                                    )
                            );
    
            if (request.getFulfilledByBloodBank()
                    != null) {
    
                throw new BadRequestException(
                        "This blood request has already been assigned to a Blood Bank."
                );
            }
    
            int requiredUnits =
                    safeInt(
                            request.getUnitsRequired()
                    );
    
            if (requiredUnits <= 0) {
    
                throw new BadRequestException(
                        "Invalid required blood units."
                );
            }
    
            int availableUnits =
                    bloodInventoryService
                            .getAvailableUnitsByBloodBankAndBloodGroup(
                                    bloodBankId,
                                    request.getBloodGroup()
                            );
    
            if (availableUnits < requiredUnits) {
    
                throw new BadRequestException(
                        "Insufficient "
                                + request.getBloodGroup()
                                + " blood units. "
                                + "Required: "
                                + requiredUnits
                                + ", Available: "
                                + availableUnits
                );
            }
    
            var inventories =
                    bloodInventoryService
                            .getBloodBankInventory(
                                    bloodBankId
                            );
    
            var inventory =
                    inventories.stream()
                            .filter(item ->
                                    Boolean.TRUE.equals(
                                            item.getActive()
                                    )
                                            &&
                                            item.getBloodGroup()
                                                    == request.getBloodGroup()
                                            &&
                                            safeInt(
                                                    item.getAvailableUnits()
                                            ) >= requiredUnits
                            )
                            .findFirst()
                            .orElseThrow(() ->
                                    new BadRequestException(
                                            "No inventory record with sufficient "
                                                    + request.getBloodGroup()
                                                    + " blood units was found."
                                    )
                            );
    
            bloodInventoryService.reserveUnits(
                    inventory.getId(),
                    requiredUnits
            );
    
            request.setFulfilledByBloodBank(
                    bloodBank
            );
    
            request.setReservedUnits(
                    requiredUnits
            );
    
            request.setStatus(
                    RequestStatus.APPROVED
            );
    
            BloodRequest savedRequest =
                    bloodRequestRepository.save(
                            request
                    );
    
            if (request.getHospital() != null &&
                    request.getHospital().getId() != null) {
    
                notificationService
                        .notifyHospitalRequestAccepted(
                                request.getHospital().getId(),
                                request.getId(),
                                request.getBloodGroup().name(),
                                requiredUnits,
                                bloodBank.getBloodBankName()
                        );
            }
    
            return savedRequest;
        }
    
    
        // ==========================================================
        // BLOOD BANK - REJECT REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest rejectRequest(
                Long requestId,
                Long bloodBankId) {
    
            validateId(requestId);
    
            validateBloodBankId(
                    bloodBankId
            );
    
            BloodRequest request =
                    getActiveRequestById(
                            requestId
                    );
    
            if (request.getStatus()
                    != RequestStatus.PENDING) {
    
                throw new BadRequestException(
                        "Only PENDING requests can be REJECTED."
                );
            }
    
            BloodBank bloodBank =
                    bloodBankRepository
                            .findByIdAndActive(
                                    bloodBankId,
                                    true
                            )
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Active Blood Bank not found with ID : "
                                                    + bloodBankId
                                    )
                            );
    
            request.setStatus(
                    RequestStatus.REJECTED
            );
    
            BloodRequest savedRequest =
                    bloodRequestRepository.save(
                            request
                    );
    
            if (request.getHospital() != null &&
                    request.getHospital().getId() != null) {
    
                notificationService
                        .notifyHospitalRequestRejected(
                                request.getHospital().getId(),
                                request.getId(),
                                request.getBloodGroup().name(),
                                safeInt(
                                        request.getUnitsRequired()
                                ),
                                bloodBank.getBloodBankName()
                        );
            }
    
            return savedRequest;
        }
    
    
        // ==========================================================
        // FULFILL BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest fulfillRequest(
                Long id) {
    
            BloodRequest request =
                    getActiveRequestById(id);
    
            if (request.getStatus()
                    != RequestStatus.APPROVED) {
    
                throw new BadRequestException(
                        "Only APPROVED requests can be marked as FULFILLED."
                );
            }
    
            request.setStatus(
                    RequestStatus.FULFILLED
            );
    
            return bloodRequestRepository.save(
                    request
            );
        }
    
    
        // ==========================================================
        // COMPLETE BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest completeRequest(
                Long id) {
    
            BloodRequest request =
                    getActiveRequestById(id);
    
            if (request.getStatus()
                    != RequestStatus.FULFILLED) {
    
                throw new BadRequestException(
                        "Only FULFILLED requests can be marked as COMPLETED."
                );
            }
    
            request.setStatus(
                    RequestStatus.COMPLETED
            );
    
            return bloodRequestRepository.save(
                    request
            );
        }
    
    
        // ==========================================================
        // CANCEL BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest cancelRequest(
                Long id) {
    
            BloodRequest request =
                    getActiveRequestById(id);
    
            if (request.getStatus()
                    == RequestStatus.COMPLETED) {
    
                throw new BadRequestException(
                        "Completed request cannot be cancelled."
                );
            }
    
            if (request.getStatus()
                    == RequestStatus.REJECTED) {
    
                throw new BadRequestException(
                        "Rejected request cannot be cancelled."
                );
            }
    
            if (request.getStatus()
                    == RequestStatus.EXPIRED) {
    
                throw new BadRequestException(
                        "Expired request cannot be cancelled."
                );
            }
    
            request.setStatus(
                    RequestStatus.CANCELLED
            );
    
            return bloodRequestRepository.save(
                    request
            );
        }
    
    
        // ==========================================================
        // EXPIRE BLOOD REQUEST
        // ==========================================================
    
        @Transactional
        public BloodRequest expireRequest(
                Long id) {
    
            BloodRequest request =
                    getActiveRequestById(id);
    
            if (request.getStatus()
                    == RequestStatus.COMPLETED) {
    
                throw new BadRequestException(
                        "Completed request cannot be expired."
                );
            }
    
            if (request.getStatus()
                    == RequestStatus.REJECTED) {
    
                throw new BadRequestException(
                        "Rejected request cannot be expired."
                );
            }
    
            request.setStatus(
                    RequestStatus.EXPIRED
            );
    
            return bloodRequestRepository.save(
                    request
            );
        }
    
    
        // ==========================================================
        // BLOOD BANK REQUEST MANAGEMENT
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodBankRequestResponse>
        getBloodBankRequests(
                Long bloodBankId) {
    
            validateBloodBankId(
                    bloodBankId
            );
    
            return bloodRequestRepository
                    .findByActive(true)
                    .stream()
                    .map(request ->
                            convertToBloodBankResponse(
                                    request,
                                    bloodBankId
                            )
                    )
                    .toList();
        }
    
    
        @Transactional(readOnly = true)
        public List<BloodBankRequestResponse>
        getPendingBloodBankRequests(
                Long bloodBankId) {
    
            validateBloodBankId(
                    bloodBankId
            );
    
            return bloodRequestRepository
                    .findByActiveAndStatus(
                            true,
                            RequestStatus.PENDING
                    )
                    .stream()
                    .map(request ->
                            convertToBloodBankResponse(
                                    request,
                                    bloodBankId
                            )
                    )
                    .toList();
        }
    
    
        @Transactional(readOnly = true)
        public List<BloodBankRequestResponse>
        getBloodBankRequestsByStatus(
                RequestStatus status,
                Long bloodBankId) {
    
            if (status == null) {
    
                throw new BadRequestException(
                        "Request status cannot be null."
                );
            }
    
            validateBloodBankId(
                    bloodBankId
            );
    
            return bloodRequestRepository
                    .findByActiveAndStatus(
                            true,
                            status
                    )
                    .stream()
                    .map(request ->
                            convertToBloodBankResponse(
                                    request,
                                    bloodBankId
                            )
                    )
                    .toList();
        }
    
    
        @Transactional(readOnly = true)
        public BloodBankRequestResponse
        getBloodBankRequestById(
                Long requestId,
                Long bloodBankId) {
    
            validateId(requestId);
    
            validateBloodBankId(
                    bloodBankId
            );
    
            BloodRequest request =
                    getActiveRequestById(
                            requestId
                    );
    
            return convertToBloodBankResponse(
                    request,
                    bloodBankId
            );
        }
    
    
        // ==========================================================
        // GET MY BLOOD BANK REQUESTS
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodBankRequestResponse>
        getMyBloodBankRequests(
                String email) {
    
            if (email == null ||
                    email.trim().isEmpty()) {
    
                throw new BadRequestException(
                        "Authenticated Blood Bank email is required."
                );
            }
    
            BloodBank bloodBank =
                    bloodBankRepository
                            .findByEmailAndActive(
                                    email,
                                    true
                            )
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Active Blood Bank not found for email: "
                                                    + email
                                    )
                            );
    
            return getBloodBankRequests(
                    bloodBank.getId()
            );
        }
    
    
        // ==========================================================
        // GET MY BLOOD BANK REQUEST BY ID
        // ==========================================================
    
        @Transactional(readOnly = true)
        public BloodBankRequestResponse
        getMyBloodBankRequestByIdUsingEmail(
                String email,
                Long requestId) {
    
            return getMyBloodBankRequestById(
                    email,
                    requestId
            );
        }
    
    
        // ==========================================================
        // CONVERT REQUEST TO BLOOD BANK RESPONSE
        // ==========================================================
    
        private BloodBankRequestResponse
        convertToBloodBankResponse(
                BloodRequest request,
                Long bloodBankId) {
    
            if (request == null) {
    
                throw new BadRequestException(
                        "Blood Request cannot be null."
                );
            }
    
            BloodBankRequestResponse response =
                    new BloodBankRequestResponse();
    
            response.setRequestId(
                    request.getId()
            );
    
            response.setStatus(
                    request.getStatus()
            );
    
            response.setActive(
                    request.getActive()
            );
    
            response.setPatientName(
                    request.getPatientName()
            );
    
            response.setPatientAge(
                    request.getPatientAge()
            );
    
            response.setPatientContactMobile(
                    request.getPatientContactMobile()
            );
    
            response.setBloodGroup(
                    request.getBloodGroup()
            );
    
            response.setUnitsRequired(
                    request.getUnitsRequired()
            );
    
            response.setReason(
                    request.getReason()
            );
    
            response.setRequiredDate(
                    request.getRequiredDate()
            );
    
            response.setPatientCondition(
                    request.getPatientCondition()
            );
    
            response.setUrgencyLevel(
                    request.getUrgencyLevel()
            );
    
            response.setRequiredBefore(
                    request.getRequiredBefore()
            );
    
            response.setContactPersonName(
                    request.getContactPersonName()
            );
    
            response.setContactPersonMobile(
                    request.getContactPersonMobile()
            );
    
            if (request.getHospital() != null) {
    
                response.setHospitalId(
                        request.getHospital().getId()
                );
    
                response.setHospitalName(
                        request.getHospital().getHospitalName()
                );
    
                response.setHospitalPhoneNumber(
                        request.getHospital().getPhoneNumber()
                );
    
                response.setHospitalCity(
                        request.getHospital().getCity()
                );
    
                response.setHospitalDistrict(
                        request.getHospital().getDistrict()
                );
    
                response.setHospitalAddress(
                        request.getHospital().getAddress()
                );
            }
    
            response.setAiPriorityScore(
                    request.getAiPriorityScore()
            );
    
            response.setAiProcessed(
                    request.getAiProcessed()
            );
    
            response.setAiDecision(
                    request.getAiDecision()
            );
    
            response.setRecommendedDonors(
                    request.getRecommendedDonors()
            );
    
            response.setSearchRadiusKm(
                    request.getSearchRadiusKm()
            );
    
            response.setReservedUnits(
                    request.getReservedUnits()
            );
    
            int availableUnits = 0;
    
            try {
    
                availableUnits =
                        bloodInventoryService
                                .getAvailableUnitsByBloodBankAndBloodGroup(
                                        bloodBankId,
                                        request.getBloodGroup()
                                );
    
            } catch (Exception ignored) {
    
                availableUnits = 0;
            }
    
            response.setAvailableUnits(
                    availableUnits
            );
    
            response.setBloodAvailable(
                    availableUnits > 0
            );
    
            int requiredUnits =
                    safeInt(
                            request.getUnitsRequired()
                    );
    
            response.setSufficientUnits(
                    availableUnits >= requiredUnits
            );
    
            if (availableUnits >= requiredUnits) {
    
                response.setAvailabilityStatus(
                        "AVAILABLE"
                );
    
            } else if (availableUnits > 0) {
    
                response.setAvailabilityStatus(
                        "INSUFFICIENT"
                );
    
            } else {
    
                response.setAvailabilityStatus(
                        "OUT_OF_STOCK"
                );
            }
    
            response.setCreatedAt(
                    request.getCreatedAt()
            );
    
            response.setUpdatedAt(
                    request.getUpdatedAt()
            );
    
            return response;
        }
    
    
        // ==========================================================
        // PROCESS REQUEST
        // ==========================================================
    
        private BloodRequest processRequest(
                BloodRequest request) {
    
            request.setStatus(
                    RequestStatus.PENDING
            );
    
            request.setActive(true);
    
            request.setReservedUnits(0);
    
            request.setAiProcessed(false);
    
            request.setAiPriorityScore(0.0);
    
            request.setRecommendedDonors(0);
    
            request.setAiDecision(null);
    
            if (request.getSearchRadiusKm() == null) {
    
                request.setSearchRadiusKm(25.0);
            }
    
            request.setFulfilledByBloodBank(
                    null
            );
    
            return request;
        }
    
    
        // ==========================================================
        // AI RECOMMENDATION PROCESSING
        // ==========================================================
    
        private void processAIRecommendation(
                BloodRequest request) {
    
            if (request == null) {
                return;
            }
    
            try {
    
                DecisionResult decision =
                        aiRecommendationService
                                .recommendDonors(request);
    
                if (decision == null) {
    
                    request.setAiProcessed(false);
    
                    request.setAiDecision(
                            "AI recommendation unavailable."
                    );
    
                    return;
                }
    
                if (decision.getPriority() != null) {
    
                    request.setAiPriorityScore(
                            decision
                                    .getPriority()
                                    .getPriorityScore()
                    );
                }
    
                if (decision.getFinalDecision() != null) {
    
                    request.setAiDecision(
                            decision.getFinalDecision()
                    );
                }
    
                if (decision.getRecommendedDonors() != null) {
    
                    request.setRecommendedDonors(
                            decision
                                    .getRecommendedDonors()
                                    .size()
                    );
                }
    
                request.setAiProcessed(true);
    
            } catch (Exception e) {
    
                request.setAiProcessed(false);
    
                request.setAiDecision(
                        "AI recommendation unavailable."
                );
            }
        }
    
    
        // ==========================================================
        // DONOR EMERGENCY REQUESTS
        // ==========================================================
        //
        // This method is intentionally based on the existing
        // BloodRequest entity and repository.
        //
        // Existing /requests APIs are not changed.
        //
        // Emergency requests currently mean:
        //
        // ACTIVE + PENDING
        //
        // The urgency level and patient condition are already
        // available inside BloodRequest.
        //
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest>
        getEmergencyRequests() {
    
            return bloodRequestRepository
                    .findByActiveTrueAndStatus(
                            RequestStatus.PENDING
                    );
        }
    
    
        // ==========================================================
        // DONOR EMERGENCY REQUEST BY ID
        // ==========================================================
    
        @Transactional(readOnly = true)
        public BloodRequest
        getEmergencyRequestById(
                Long requestId) {
    
            validateId(requestId);
    
            BloodRequest request =
                    bloodRequestRepository
                            .findByIdAndActive(
                                    requestId,
                                    true
                            )
                            .orElseThrow(() ->
                                    new ResourceNotFoundException(
                                            "Active Blood Request not found with ID : "
                                                    + requestId
                                    )
                            );
    
            if (request.getStatus()
                    != RequestStatus.PENDING) {
    
                throw new ResourceNotFoundException(
                        "Emergency Blood Request not found with ID : "
                                + requestId
                );
            }
    
            return request;
        }
    
    
        // ==========================================================
        // EMERGENCY REQUESTS BY BLOOD GROUP
        // ==========================================================
    
        @Transactional(readOnly = true)
        public List<BloodRequest>
        getEmergencyRequestsByBloodGroup(
                BloodGroup bloodGroup) {
    
            if (bloodGroup == null) {
    
                throw new BadRequestException(
                        "Blood Group cannot be null."
                );
            }
    
            return bloodRequestRepository
                    .findByActiveTrueAndStatusAndBloodGroup(
                            RequestStatus.PENDING,
                            bloodGroup
                    );
        }
    
    
        // ==========================================================
        // VALIDATE REQUEST
        // ==========================================================
    
        private void validateRequest(
                BloodRequest request) {
    
            if (request == null) {
    
                throw new BadRequestException(
                        "Blood Request cannot be null."
                );
            }
    
            if (request.getHospital() == null) {
    
                throw new BadRequestException(
                        "Hospital is required for a blood request."
                );
            }
    
            if (request.getPatientName() == null ||
                    request.getPatientName().trim().isEmpty()) {
    
                throw new BadRequestException(
                        "Patient Name is required."
                );
            }
    
            if (request.getPatientAge() == null ||
                    request.getPatientAge() < 1 ||
                    request.getPatientAge() > 120) {
    
                throw new BadRequestException(
                        "Patient Age must be between 1 and 120."
                );
            }
    
            validateMobileNumber(
                    request.getPatientContactMobile(),
                    "Patient Contact Mobile"
            );
    
            if (request.getBloodGroup() == null) {
    
                throw new BadRequestException(
                        "Blood Group is required."
                );
            }
    
            if (request.getUnitsRequired() == null ||
                    request.getUnitsRequired() <= 0) {
    
                throw new BadRequestException(
                        "Units Required must be greater than zero."
                );
            }
    
            if (request.getReason() == null ||
                    request.getReason().trim().isEmpty()) {
    
                throw new BadRequestException(
                        "Reason is required."
                );
            }
    
            if (request.getRequiredDate() == null) {
    
                throw new BadRequestException(
                        "Required Date is required."
                );
            }
    
            if (request.getRequiredDate()
                    .isBefore(LocalDate.now())) {
    
                throw new BadRequestException(
                        "Required Date cannot be in the past."
                );
            }
    
            if (request.getPatientCondition() == null) {
    
                throw new BadRequestException(
                        "Patient Condition is required."
                );
            }
    
            if (request.getUrgencyLevel() == null) {
    
                throw new BadRequestException(
                        "Urgency Level is required."
                );
            }
    
            if (request.getContactPersonName() == null ||
                    request.getContactPersonName()
                            .trim()
                            .isEmpty()) {
    
                throw new BadRequestException(
                        "Contact Person Name is required."
                );
            }
    
            validateMobileNumber(
                    request.getContactPersonMobile(),
                    "Contact Person Mobile"
            );
        }
    
    
        // ==========================================================
        // VALIDATE MOBILE
        // ==========================================================
    
        private void validateMobileNumber(
                String mobile,
                String fieldName) {
    
            if (mobile == null ||
                    !mobile.matches("^[6-9]\\d{9}$")) {
    
                throw new BadRequestException(
                        "Enter a valid 10-digit "
                                + fieldName
                                + " number."
                );
            }
        }
    
    
        // ==========================================================
        // VALIDATE ID
        // ==========================================================
    
        private void validateId(
                Long id) {
    
            if (id == null || id <= 0) {
    
                throw new BadRequestException(
                        "Invalid Blood Request ID."
                );
            }
        }
    
    
        // ==========================================================
        // VALIDATE BLOOD BANK ID
        // ==========================================================
    
        private void validateBloodBankId(
                Long bloodBankId) {
    
            if (bloodBankId == null ||
                    bloodBankId <= 0) {
    
                throw new BadRequestException(
                        "Invalid Blood Bank ID."
                );
            }
        }
    
    
        // ==========================================================
        // SAFE INTEGER
        // ==========================================================
    
        private int safeInt(
                Integer value) {
    
            return value == null
                    ? 0
                    : value;
        }
    }