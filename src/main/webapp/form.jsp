<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>
        <s:if test="attendanceRequest.requestId != null">Edit Request - Student Attendance Regularization System</s:if>
        <s:else>New Request - Student Attendance Regularization System</s:else>
    </title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container" style="max-width: 800px;">
    <header>
        <div class="logo">
            <h1>
                <s:if test="attendanceRequest.requestId != null">Edit Request #<s:property value="attendanceRequest.requestId"/></s:if>
                <s:else>Create Request</s:else>
            </h1>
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
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M11 4H4a2 2 0 0 0-2 2v14a2 2 0 0 0 2 2h14a2 2 0 0 0 2-2v-7"></path><path d="M18.5 2.5a2.121 2.121 0 1 1 3 3L12 15l-4 1 1-4z"></path></svg>
            Request Information
        </div>

        <form action="<s:if test='attendanceRequest.requestId != null'>update</s:if><s:else>save</s:else>" method="post">
            <s:if test="attendanceRequest.requestId != null">
                <input type="hidden" name="attendanceRequest.requestId" value="<s:property value='attendanceRequest.requestId'/>">
                <input type="hidden" name="attendanceRequest.requestDate" value="<s:property value='attendanceRequest.requestDate'/>">
            </s:if>

            <div class="form-grid">
                <!-- Student Name -->
                <div class="form-group">
                    <label for="studentName">Student Name *</label>
                    <input type="text" name="attendanceRequest.studentName" id="studentName" 
                           value="<s:property value='attendanceRequest.studentName'/>" 
                           placeholder="Enter student's full name" required>
                </div>

                <!-- Roll Number -->
                <div class="form-group">
                    <label for="rollNumber">Roll Number *</label>
                    <input type="text" name="attendanceRequest.rollNumber" id="rollNumber" 
                           value="<s:property value='attendanceRequest.rollNumber'/>" 
                           placeholder="e.g. 21CS045" required>
                </div>

                <!-- Department -->
                <div class="form-group">
                    <label for="department">Department *</label>
                    <select name="attendanceRequest.department" id="department" required>
                        <option value="">Select Department</option>
                        <option value="Computer Science" <s:if test="attendanceRequest.department == 'Computer Science'">selected</s:if>>Computer Science</option>
                        <option value="Information Technology" <s:if test="attendanceRequest.department == 'Information Technology'">selected</s:if>>Information Technology</option>
                        <option value="Electronics & Communication" <s:if test="attendanceRequest.department == 'Electronics & Communication'">selected</s:if>>Electronics & Communication</option>
                        <option value="Mechanical Engineering" <s:if test="attendanceRequest.department == 'Mechanical Engineering'">selected</s:if>>Mechanical Engineering</option>
                        <option value="Civil Engineering" <s:if test="attendanceRequest.department == 'Civil Engineering'">selected</s:if>>Civil Engineering</option>
                    </select>
                </div>

                <!-- Subject Name -->
                <div class="form-group">
                    <label for="subjectName">Subject Name *</label>
                    <input type="text" name="attendanceRequest.subjectName" id="subjectName" 
                           value="<s:property value='attendanceRequest.subjectName'/>" 
                           placeholder="e.g. Database Management Systems" required>
                </div>

                <!-- Absent Date -->
                <div class="form-group">
                    <label for="absentDate">Absent Date *</label>
                    <input type="date" name="attendanceRequest.absentDate" id="absentDate" 
                           value="<s:property value='attendanceRequest.absentDate'/>" required>
                </div>

                <!-- Proof Submitted -->
                <div class="form-group">
                    <label for="proofSubmitted">Proof Submitted *</label>
                    <select name="attendanceRequest.proofSubmitted" id="proofSubmitted" required>
                        <option value="Yes" <s:if test="attendanceRequest.proofSubmitted == 'Yes'">selected</s:if>>Yes</option>
                        <option value="No" <s:if test="attendanceRequest.proofSubmitted != 'Yes'">selected</s:if>>No</option>
                    </select>
                </div>

                <!-- Reason -->
                <div class="form-group">
                    <label for="reason">Reason *</label>
                    <select name="attendanceRequest.reason" id="reason" required>
                        <option value="">Select Reason</option>
                        <option value="Medical" <s:if test="attendanceRequest.reason == 'Medical'">selected</s:if>>Medical</option>
                        <option value="College Event" <s:if test="attendanceRequest.reason == 'College Event'">selected</s:if>>College Event</option>
                        <option value="Technical Event" <s:if test="attendanceRequest.reason == 'Technical Event'">selected</s:if>>Technical Event</option>
                        <option value="Personal Work" <s:if test="attendanceRequest.reason == 'Personal Work'">selected</s:if>>Personal Work</option>
                        <option value="Other" <s:if test="attendanceRequest.reason == 'Other'">selected</s:if>>Other</option>
                    </select>
                </div>

                <!-- Remarks -->
                <div class="form-group full-width">
                    <label for="remarks">Remarks / Description</label>
                    <textarea name="attendanceRequest.remarks" id="remarks" rows="4" 
                              placeholder="Provide any additional details or context..."><s:property value='attendanceRequest.remarks'/></textarea>
                </div>
            </div>

            <!-- Hint for automatic status computation -->
            <div class="alert alert-info" style="margin-top: 1.5rem; margin-bottom: 1.5rem;">
                <strong>Auto-Approval Rules:</strong> Approval and Attendance statuses will be calculated automatically.
                <ul>
                    <li>If <strong>Proof</strong> is "Yes" and <strong>Reason</strong> is "Medical", "College Event", or "Technical Event", request will be <strong>Approved</strong> & <strong>Regularized</strong>.</li>
                    <li>If <strong>Proof</strong> is "No", request will be <strong>Rejected</strong> & <strong>Not Regularized</strong>.</li>
                    <li>Otherwise, request will remain <strong>Pending</strong> & <strong>Under Review</strong>.</li>
                </ul>
            </div>

            <div class="btn-group" style="justify-content: flex-end; margin-top: 1rem;">
                <a href="${listUrl}" class="btn btn-secondary">Cancel</a>
                <button type="submit" class="btn btn-primary">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"></path><polyline points="17 21 17 13 7 13 7 21"></polyline><polyline points="7 3 7 8 15 8"></polyline></svg>
                    Save Request
                </button>
            </div>
        </form>
    </div>
</div>

</body>
</html>
