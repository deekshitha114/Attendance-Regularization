package com.attendance.action;

import com.opensymphony.xwork2.ActionSupport;
import com.attendance.dao.AttendanceRegularizationDAO;
import com.attendance.model.AttendanceRegularization;

import java.util.List;
import java.util.Map;
import java.util.HashMap;
import java.util.stream.Collectors;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.ArrayList;

public class AttendanceAction extends ActionSupport {
    private static final long serialVersionUID = 1L;

    private AttendanceRegularizationDAO dao = new AttendanceRegularizationDAO();
    private List<AttendanceRegularization> requests;
    private AttendanceRegularization attendanceRequest = new AttendanceRegularization();
    private Long id;

    // Dashboard metrics
    private long totalRequests;
    private long approvedRequests;
    private long rejectedRequests;
    private long pendingRequests;
    private long regularizedRequests;
    private long notRegularizedRequests;
    private long underReviewRequests;

    private Map<String, Long> departmentCounts = new HashMap<>();
    private Map<String, Long> subjectCounts = new HashMap<>();
    private Map<String, Long> reasonCounts = new HashMap<>();
    private Map<String, Long> proofCounts = new HashMap<>();
    private List<DeptSummary> deptSummaries = new ArrayList<>();

    // Department Summary class for dashboard table
    public static class DeptSummary {
        private String department;
        private long total;
        private long approved;
        private long rejected;
        private long pending;
        private long regularized;

        public DeptSummary(String department, long total, long approved, long rejected, long pending, long regularized) {
            this.department = department;
            this.total = total;
            this.approved = approved;
            this.rejected = rejected;
            this.pending = pending;
            this.regularized = regularized;
        }

        public String getDepartment() { return department; }
        public long getTotal() { return total; }
        public long getApproved() { return approved; }
        public long getRejected() { return rejected; }
        public long getPending() { return pending; }
        public long getRegularized() { return regularized; }
    }

    @Override
    public String execute() throws Exception {
        return list();
    }

    public String list() {
        requests = dao.getAll();
        if (requests == null) {
            requests = new ArrayList<>();
        }
        calculateAnalytics(requests);
        return SUCCESS;
    }

    public String view() {
        if (id != null) {
            attendanceRequest = dao.getById(id);
            if (attendanceRequest == null) {
                addActionError("Request with ID " + id + " not found.");
                return ERROR;
            }
        } else {
            addActionError("No Request ID specified.");
            return ERROR;
        }
        return SUCCESS;
    }

    public String edit() {
        if (id != null) {
            attendanceRequest = dao.getById(id);
            if (attendanceRequest == null) {
                addActionError("Request with ID " + id + " not found.");
                return ERROR;
            }
        }
        return SUCCESS;
    }

    public String save() {
        if (attendanceRequest != null) {
            // Apply business rules
            computeStatus(attendanceRequest);
            // Set request date to current date if not set
            if (attendanceRequest.getRequestDate() == null || attendanceRequest.getRequestDate().trim().isEmpty()) {
                attendanceRequest.setRequestDate(new SimpleDateFormat("yyyy-MM-dd").format(new Date()));
            }
            dao.save(attendanceRequest);
            return SUCCESS;
        }
        return ERROR;
    }

    public String update() {
        if (attendanceRequest != null && attendanceRequest.getRequestId() != null) {
            // Fetch existing object to preserve fields if necessary, or merge directly after computing status
            computeStatus(attendanceRequest);
            dao.update(attendanceRequest);
            return SUCCESS;
        }
        return ERROR;
    }

    public String delete() {
        if (id != null) {
            dao.delete(id);
            return SUCCESS;
        }
        return ERROR;
    }

    private void computeStatus(AttendanceRegularization r) {
        String proof = r.getProofSubmitted();
        String reason = r.getReason();

        if ("Yes".equalsIgnoreCase(proof) && 
            ("Medical".equalsIgnoreCase(reason) || 
             "College Event".equalsIgnoreCase(reason) || 
             "Technical Event".equalsIgnoreCase(reason))) {
            r.setApprovalStatus("Approved");
        } else if ("No".equalsIgnoreCase(proof)) {
            r.setApprovalStatus("Rejected");
        } else {
            r.setApprovalStatus("Pending");
        }

        if ("Approved".equalsIgnoreCase(r.getApprovalStatus())) {
            r.setAttendanceStatus("Regularized");
        } else if ("Rejected".equalsIgnoreCase(r.getApprovalStatus())) {
            r.setAttendanceStatus("Not Regularized");
        } else {
            r.setAttendanceStatus("Under Review");
        }
    }

    private void calculateAnalytics(List<AttendanceRegularization> list) {
        totalRequests = list.size();
        approvedRequests = list.stream().filter(r -> "Approved".equalsIgnoreCase(r.getApprovalStatus())).count();
        rejectedRequests = list.stream().filter(r -> "Rejected".equalsIgnoreCase(r.getApprovalStatus())).count();
        pendingRequests = list.stream().filter(r -> "Pending".equalsIgnoreCase(r.getApprovalStatus())).count();
        
        regularizedRequests = list.stream().filter(r -> "Regularized".equalsIgnoreCase(r.getAttendanceStatus())).count();
        notRegularizedRequests = list.stream().filter(r -> "Not Regularized".equalsIgnoreCase(r.getAttendanceStatus())).count();
        underReviewRequests = list.stream().filter(r -> "Under Review".equalsIgnoreCase(r.getAttendanceStatus())).count();

        // Department-wise counts
        departmentCounts = list.stream()
            .filter(r -> r.getDepartment() != null && !r.getDepartment().trim().isEmpty())
            .collect(Collectors.groupingBy(AttendanceRegularization::getDepartment, Collectors.counting()));

        // Subject-wise counts
        subjectCounts = list.stream()
            .filter(r -> r.getSubjectName() != null && !r.getSubjectName().trim().isEmpty())
            .collect(Collectors.groupingBy(AttendanceRegularization::getSubjectName, Collectors.counting()));

        // Reason-wise counts
        reasonCounts = list.stream()
            .filter(r -> r.getReason() != null && !r.getReason().trim().isEmpty())
            .collect(Collectors.groupingBy(AttendanceRegularization::getReason, Collectors.counting()));

        // Proof-submission-wise counts
        proofCounts = list.stream()
            .filter(r -> r.getProofSubmitted() != null && !r.getProofSubmitted().trim().isEmpty())
            .collect(Collectors.groupingBy(AttendanceRegularization::getProofSubmitted, Collectors.counting()));

        // Department summary table data
        Map<String, List<AttendanceRegularization>> byDept = list.stream()
            .filter(r -> r.getDepartment() != null && !r.getDepartment().trim().isEmpty())
            .collect(Collectors.groupingBy(AttendanceRegularization::getDepartment));

        deptSummaries = byDept.entrySet().stream().map(entry -> {
            String dept = entry.getKey();
            List<AttendanceRegularization> deptList = entry.getValue();
            long tot = deptList.size();
            long app = deptList.stream().filter(r -> "Approved".equalsIgnoreCase(r.getApprovalStatus())).count();
            long rej = deptList.stream().filter(r -> "Rejected".equalsIgnoreCase(r.getApprovalStatus())).count();
            long pen = deptList.stream().filter(r -> "Pending".equalsIgnoreCase(r.getApprovalStatus())).count();
            long reg = deptList.stream().filter(r -> "Regularized".equalsIgnoreCase(r.getAttendanceStatus())).count();
            return new DeptSummary(dept, tot, app, rej, pen, reg);
        }).collect(Collectors.toList());
    }

    // Getters and setters

    public List<AttendanceRegularization> getRequests() {
        return requests;
    }

    public AttendanceRegularization getAttendanceRequest() {
        return attendanceRequest;
    }

    public void setAttendanceRequest(AttendanceRegularization attendanceRequest) {
        this.attendanceRequest = attendanceRequest;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public long getTotalRequests() { return totalRequests; }
    public long getApprovedRequests() { return approvedRequests; }
    public long getRejectedRequests() { return rejectedRequests; }
    public long getPendingRequests() { return pendingRequests; }
    public long getRegularizedRequests() { return regularizedRequests; }
    public long getNotRegularizedRequests() { return notRegularizedRequests; }
    public long getUnderReviewRequests() { return underReviewRequests; }

    public Map<String, Long> getDepartmentCounts() { return departmentCounts; }
    public Map<String, Long> getSubjectCounts() { return subjectCounts; }
    public Map<String, Long> getReasonCounts() { return reasonCounts; }
    public Map<String, Long> getProofCounts() { return proofCounts; }
    public List<DeptSummary> getDeptSummaries() { return deptSummaries; }
}
