package com.smartblood.backend.controller.admin;
import com.smartblood.backend.enums.donor.BloodGroup;
import com.smartblood.backend.dto.admin.request.AdminBloodRequestUpdateRequest;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestListResponse;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestResponse;
import com.smartblood.backend.enums.common.RequestStatus;
import com.smartblood.backend.service.admin.AdminBloodRequestService;
import com.smartblood.backend.dto.admin.response.AdminBloodRequestDashboardResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import java.time.LocalDate;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin/blood-requests")
@RequiredArgsConstructor
public class AdminBloodRequestController {

    private final AdminBloodRequestService adminBloodRequestService;
// ==========================================================
// GET ALL BLOOD REQUESTS
// SEARCH + FILTER + PAGINATION
// ==========================================================

    @GetMapping
    public ResponseEntity<AdminBloodRequestListResponse> getBloodRequests(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            BloodGroup bloodGroup,

            @RequestParam(required = false)
            RequestStatus status,

            @RequestParam(required = false)
            Boolean active,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        return ResponseEntity.ok(
                adminBloodRequestService.getBloodRequests(
                        search,
                        bloodGroup,
                        status,
                        active,
                        page,
                        size
                )
        );
    }

// ==========================================================
// GET BLOOD REQUEST DASHBOARD STATISTICS
// ==========================================================

    @GetMapping("/dashboard")
    public ResponseEntity<AdminBloodRequestDashboardResponse> getDashboardStatistics() {

        return ResponseEntity.ok(
                adminBloodRequestService.getDashboardStatistics()
        );
    }

    // ==========================================================
    // GET SINGLE BLOOD REQUEST
    // ==========================================================

    @GetMapping("/{requestId}")
    public ResponseEntity<AdminBloodRequestResponse> getBloodRequest(

            @PathVariable
            Long requestId
    ) {

        return ResponseEntity.ok(
                adminBloodRequestService.getBloodRequest(
                        requestId
                )
        );
    }

// ==========================================================
// GET BLOOD REQUESTS WITH DATE RANGE
// SEARCH + STATUS + DATE + PAGINATION
// ==========================================================
//
// Existing GET /api/admin/blood-requests
// remains unchanged.
//
// ==========================================================

    @GetMapping("/filter")
    public ResponseEntity<AdminBloodRequestListResponse>
    getBloodRequestsByDateRange(

            @RequestParam(required = false)
            String search,

            @RequestParam(required = false)
            BloodGroup bloodGroup,

            @RequestParam(required = false)
            RequestStatus status,

            @RequestParam(required = false)
            Boolean active,

            @RequestParam(required = false)
            LocalDate fromDate,

            @RequestParam(required = false)
            LocalDate toDate,

            @RequestParam(defaultValue = "0")
            int page,

            @RequestParam(defaultValue = "10")
            int size
    ) {

        return ResponseEntity.ok(

                adminBloodRequestService
                        .getBloodRequestsByDateRange(

                                search,

                                bloodGroup,

                                status,

                                active,

                                fromDate,

                                toDate,

                                page,

                                size
                        )
        );
    }

    // ==========================================================
    // UPDATE BLOOD REQUEST STATUS
    // ==========================================================

    @PutMapping("/{requestId}/status")
    public ResponseEntity<AdminBloodRequestResponse> updateRequestStatus(

            @PathVariable
            Long requestId,

            @Valid
            @RequestBody
            AdminBloodRequestUpdateRequest request
    ) {

        return ResponseEntity.ok(
                adminBloodRequestService.updateRequestStatus(
                        requestId,
                        request
                )
        );
    }
    // ==========================================================
// ACTIVATE / DEACTIVATE BLOOD REQUEST
// ==========================================================

    @PatchMapping("/{requestId}/active")
    public ResponseEntity<AdminBloodRequestResponse> updateActiveStatus(

            @PathVariable
            Long requestId,

            @RequestParam
            Boolean active
    ) {

        return ResponseEntity.ok(
                adminBloodRequestService.updateActiveStatus(
                        requestId,
                        active
                )
        );
    }
}