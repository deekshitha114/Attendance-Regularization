<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Request Details - Student Attendance Regularization System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container" style="max-width: 850px;">
    <header>
        <div class="logo">
            <h1>Request Details</h1>
            <span>Student Attendance Regularization System</span>
        </div>
        <div>
            <s:url action="list" var="listUrl"/>
            <a href="${listUrl}" class="btn btn-secondary">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"></line><polyline points="12 19 5 12 12 5"></polyline></svg>
                Back to Dashboard
            </a>
        </div>
    </header>

    <div class="card">
        <div class="card-title">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
            Attendance Regularization Request #<s:property value="attendanceRequest.requestId"/>
        </div>

        <div class="detail-grid">
            <!-- Student Name -->
            <div class="detail-item">
                <div class="detail-label">Student Name</div>
                <div class="detail-value"><s:property value="attendanceRequest.studentName"/></div>
            </div>

            <!-- Roll Number -->
            <div class="detail-item">
                <div class="detail-label">Roll Number</div>
                <div class="detail-value"><s:property value="attendanceRequest.rollNumber"/></div>
            </div>

            <!-- Department -->
            <div class="detail-item">
                <div class="detail-label">Department</div>
                <div class="detail-value"><s:property value="attendanceRequest.department"/></div>
            </div>

            <!-- Subject Name -->
            <div class="detail-item">
                <div class="detail-label">Subject Name</div>
                <div class="detail-value"><s:property value="attendanceRequest.subjectName"/></div>
            </div>

            <!-- Absent Date -->
            <div class="detail-item">
                <div class="detail-label">Absent Date</div>
                <div class="detail-value"><s:property value="attendanceRequest.absentDate"/></div>
            </div>

            <!-- Request Date -->
            <div class="detail-item">
                <div class="detail-label">Request Date</div>
                <div class="detail-value"><s:property value="attendanceRequest.requestDate"/></div>
            </div>

            <!-- Reason -->
            <div class="detail-item">
                <div class="detail-label">Reason</div>
                <div class="detail-value"><s:property value="attendanceRequest.reason"/></div>
            </div>

            <!-- Proof Submitted -->
            <div class="detail-item">
                <div class="detail-label">Proof Submitted</div>
                <div class="detail-value"><s:property value="attendanceRequest.proofSubmitted"/></div>
            </div>

            <!-- Approval Status -->
            <div class="detail-item">
                <div class="detail-label">Approval Status</div>
                <div class="detail-value">
                    <s:if test="attendanceRequest.approvalStatus == 'Approved'">
                        <span class="badge badge-approved">Approved</span>
                    </s:if>
                    <s:elseif test="attendanceRequest.approvalStatus == 'Rejected'">
                        <span class="badge badge-rejected">Rejected</span>
                    </s:elseif>
                    <s:else>
                        <span class="badge badge-pending">Pending</span>
                    </s:else>
                </div>
            </div>

            <!-- Attendance Status -->
            <div class="detail-item">
                <div class="detail-label">Attendance Status</div>
                <div class="detail-value">
                    <s:if test="attendanceRequest.attendanceStatus == 'Regularized'">
                        <span class="badge badge-regularized">Regularized</span>
                    </s:if>
                    <s:elseif test="attendanceRequest.attendanceStatus == 'Not Regularized'">
                        <span class="badge badge-not-regularized">Not Regularized</span>
                    </s:elseif>
                    <s:else>
                        <span class="badge badge-under-review">Under Review</span>
                    </s:else>
                </div>
            </div>

            <!-- Remarks -->
            <div class="detail-item remarks">
                <div class="detail-label">Remarks</div>
                <div class="detail-value" style="font-size: 0.95rem; white-space: pre-wrap;"><s:if test="attendanceRequest.remarks != null && !attendanceRequest.remarks.trim().isEmpty()"><s:property value="attendanceRequest.remarks"/></s:if><s:else><span style="color: var(--text-secondary); font-style: italic;">No remarks provided.</span></s:else></div>
            </div>
        </div>

        <div class="btn-group" style="justify-content: flex-end; margin-top: 1.5rem; border-top: 1px solid var(--card-border); padding-top: 1.5rem;">
            <s:url action="delete" var="deleteUrl"><s:param name="id" value="attendanceRequest.requestId"/></s:url>
            <a href="${deleteUrl}" class="btn btn-danger" onclick="return confirm('Are you sure you want to delete this request?')">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="3 6 5 6 21 6"></polyline><path d="M19 6v14a2 2 0 0 1-2-2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path><line x1="10" y1="11" x2="10" y2="17"></line><line x1="14" y1="11" x2="14" y2="17"></line></svg>
                Delete
            </a>
            
            <s:url action="edit" var="editUrl"><s:param name="id" value="attendanceRequest.requestId"/></s:url>
            <a href="${editUrl}" class="btn btn-primary" style="background: linear-gradient(135deg, var(--accent), var(--accent-hover)); border-color: rgba(20, 184, 166, 0.15); box-shadow: 0 4px 15px rgba(13, 148, 136, 0.15);">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4z"></path></svg>
                Edit Details
            </a>
        </div>
    </div>
</div>

</body>
</html>
