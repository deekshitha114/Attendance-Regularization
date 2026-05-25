<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="s" uri="/struts-tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard - Student Attendance Regularization System</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="container">
    <header>
        <div class="logo">
            <h1>Attendance Regularization</h1>
            <span>Student Management Portal</span>
        </div>
        <div class="btn-group">
            <s:url action="edit" var="newUrl"/>
            <s:a href="%{newUrl}" class="btn btn-primary">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="12" y1="5" x2="12" y2="19"></line><line x1="5" y1="12" x2="19" y2="12"></line></svg>
                New Request
            </s:a>
        </div>
    </header>

    <!-- Analytics Dashboard Statistics Grid -->
    <div class="stats-grid">
        <div class="stat-card total">
            <div class="stat-label">Total Requests</div>
            <div class="stat-value"><s:property value="totalRequests"/></div>
        </div>
        <div class="stat-card approved">
            <div class="stat-label">Approved</div>
            <div class="stat-value"><s:property value="approvedRequests"/></div>
        </div>
        <div class="stat-card rejected">
            <div class="stat-label">Rejected</div>
            <div class="stat-value"><s:property value="rejectedRequests"/></div>
        </div>
        <div class="stat-card pending">
            <div class="stat-label">Pending</div>
            <div class="stat-value"><s:property value="pendingRequests"/></div>
        </div>
        <div class="stat-card regularized">
            <div class="stat-label">Regularized</div>
            <div class="stat-value"><s:property value="regularizedRequests"/></div>
        </div>
        <div class="stat-card not-regularized">
            <div class="stat-label">Not Regularized</div>
            <div class="stat-value"><s:property value="notRegularizedRequests"/></div>
        </div>
        <div class="stat-card under-review">
            <div class="stat-label">Under Review</div>
            <div class="stat-value"><s:property value="underReviewRequests"/></div>
        </div>
    </div>

    <!-- Analytics Breakdown Charts -->
    <div class="analytics-grid">
        <!-- Department-wise counts -->
        <div class="card">
            <div class="card-title">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
                Department-wise Request Count
            </div>
            <s:if test="totalRequests > 0">
                <s:iterator value="departmentCounts">
                    <div class="chart-bar-container">
                        <div class="chart-bar-label">
                            <span class="chart-bar-name"><s:property value="key"/></span>
                            <span><s:property value="value"/> Request(s)</span>
                        </div>
                        <div class="chart-bar-wrapper">
                            <div class="chart-bar-fill" style="width: <s:property value="(value * 100.0) / totalRequests"/>%;"></div>
                        </div>
                    </div>
                </s:iterator>
            </s:if>
            <s:else>
                <p style="color: var(--text-secondary); text-align: center; padding: 1rem 0;">No data available</p>
            </s:else>
        </div>

        <!-- Subject-wise counts -->
        <div class="card">
            <div class="card-title">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path></svg>
                Subject-wise Request Count
            </div>
            <s:if test="totalRequests > 0">
                <s:iterator value="subjectCounts">
                    <div class="chart-bar-container">
                        <div class="chart-bar-label">
                            <span class="chart-bar-name"><s:property value="key"/></span>
                            <span><s:property value="value"/> Request(s)</span>
                        </div>
                        <div class="chart-bar-wrapper">
                            <div class="chart-bar-fill" style="width: <s:property value="(value * 100.0) / totalRequests"/>%;"></div>
                        </div>
                    </div>
                </s:iterator>
            </s:if>
            <s:else>
                <p style="color: var(--text-secondary); text-align: center; padding: 1rem 0;">No data available</p>
            </s:else>
        </div>

        <!-- Reason-wise & Proof-wise counts -->
        <div class="card">
            <div class="card-title">
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"></circle><line x1="12" y1="16" x2="12" y2="12"></line><line x1="12" y1="8" x2="12.01" y2="8"></line></svg>
                Reason & Proof Breakdown
            </div>
            <s:if test="totalRequests > 0">
                <h4 style="margin: 0.5rem 0; font-size: 0.9rem; color: var(--text-primary); text-transform: uppercase;">Reasons</h4>
                <s:iterator value="reasonCounts">
                    <div class="chart-bar-container">
                        <div class="chart-bar-label">
                            <span class="chart-bar-name"><s:property value="key"/></span>
                            <span><s:property value="value"/> Request(s)</span>
                        </div>
                        <div class="chart-bar-wrapper">
                            <div class="chart-bar-fill" style="width: <s:property value="(value * 100.0) / totalRequests"/>%; background: linear-gradient(90deg, #8b5cf6, var(--primary));"></div>
                        </div>
                    </div>
                </s:iterator>

                <h4 style="margin: 1.5rem 0 0.5rem 0; font-size: 0.9rem; color: var(--text-primary); text-transform: uppercase;">Proof Submitted</h4>
                <s:iterator value="proofCounts">
                    <div class="chart-bar-container">
                        <div class="chart-bar-label">
                            <span class="chart-bar-name">Submitted: <s:property value="key"/></span>
                            <span><s:property value="value"/> Request(s)</span>
                        </div>
                        <div class="chart-bar-wrapper">
                            <div class="chart-bar-fill" style="width: <s:property value="(value * 100.0) / totalRequests"/>%; background: linear-gradient(90deg, #ec4899, #f43f5e);"></div>
                        </div>
                    </div>
                </s:iterator>
            </s:if>
            <s:else>
                <p style="color: var(--text-secondary); text-align: center; padding: 1rem 0;">No data available</p>
            </s:else>
        </div>
    </div>

    <!-- Department Summary Table -->
    <div class="card">
        <div class="card-title">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path><polyline points="14 2 14 8 20 8"></polyline><line x1="16" y1="13" x2="8" y2="13"></line><line x1="16" y1="17" x2="8" y2="17"></line><polyline points="10 9 9 9 8 9"></polyline></svg>
            Department-wise Summary Table
        </div>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Department</th>
                        <th>Total Requests</th>
                        <th>Approved</th>
                        <th>Rejected</th>
                        <th>Pending</th>
                        <th>Regularized</th>
                    </tr>
                </thead>
                <tbody>
                    <s:if test="deptSummaries.isEmpty()">
                        <tr>
                            <td colspan="6" style="text-align: center; color: var(--text-secondary); padding: 1.5rem;">No department summary data available.</td>
                        </tr>
                    </s:if>
                    <s:else>
                        <s:iterator value="deptSummaries">
                            <tr>
                                <td><strong><s:property value="department"/></strong></td>
                                <td><s:property value="total"/></td>
                                <td><span class="badge badge-approved"><s:property value="approved"/></span></td>
                                <td><span class="badge badge-rejected"><s:property value="rejected"/></span></td>
                                <td><span class="badge badge-pending"><s:property value="pending"/></span></td>
                                <td><span class="badge badge-regularized"><s:property value="regularized"/></span></td>
                            </tr>
                        </s:iterator>
                    </s:else>
                </tbody>
            </table>
        </div>
    </div>

    <!-- Main Requests CRUD Table -->
    <div class="card">
        <div class="card-title">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"></rect><line x1="16" y1="2" x2="16" y2="6"></line><line x1="8" y1="2" x2="8" y2="6"></line><line x1="3" y1="10" x2="21" y2="10"></line></svg>
            Attendance Regularization Requests
        </div>
        <div class="table-wrapper">
            <table>
                <thead>
                    <tr>
                        <th>Req ID</th>
                        <th>Student Name</th>
                        <th>Roll Number</th>
                        <th>Department</th>
                        <th>Absent Date</th>
                        <th>Approval Status</th>
                        <th>Attendance Status</th>
                        <th style="width: 220px; text-align: center;">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <s:if test="requests.isEmpty()">
                        <tr>
                            <td colspan="8">
                                <div class="empty-state">
                                    <div class="empty-state-icon">📝</div>
                                    <h3>No Regularization Requests Found</h3>
                                    <p>Submit a new regularization request to populate the list and update the dashboard statistics.</p>
                                </div>
                            </td>
                        </tr>
                    </s:if>
                    <s:else>
                        <s:iterator value="requests">
                            <tr>
                                <td>#<s:property value="requestId"/></td>
                                <td><strong><s:property value="studentName"/></strong></td>
                                <td><s:property value="rollNumber"/></td>
                                <td><s:property value="department"/></td>
                                <td><s:property value="absentDate"/></td>
                                <td>
                                    <s:if test="approvalStatus == 'Approved'">
                                        <span class="badge badge-approved">Approved</span>
                                    </s:if>
                                    <s:elseif test="approvalStatus == 'Rejected'">
                                        <span class="badge badge-rejected">Rejected</span>
                                    </s:elseif>
                                    <s:else>
                                        <span class="badge badge-pending">Pending</span>
                                    </s:else>
                                </td>
                                <td>
                                    <s:if test="attendanceStatus == 'Regularized'">
                                        <span class="badge badge-regularized">Regularized</span>
                                    </s:if>
                                    <s:elseif test="attendanceStatus == 'Not Regularized'">
                                        <span class="badge badge-not-regularized">Not Regularized</span>
                                    </s:elseif>
                                    <s:else>
                                        <span class="badge badge-under-review">Under Review</span>
                                    </s:else>
                                </td>
                                <td style="text-align: center;">
                                    <div class="btn-group" style="justify-content: center;">
                                        <s:url action="view" var="viewUrl"><s:param name="id" value="requestId"/></s:url>
                                        <a href="${viewUrl}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">View</a>
                                        
                                        <s:url action="edit" var="editUrl"><s:param name="id" value="requestId"/></s:url>
                                        <a href="${editUrl}" class="btn btn-secondary" style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Edit</a>
                                        
                                        <s:url action="delete" var="deleteUrl"><s:param name="id" value="requestId"/></s:url>
                                        <a href="${deleteUrl}" class="btn btn-danger" style="padding: 0.4rem 0.8rem; font-size: 0.8rem;" onclick="return confirm('Are you sure you want to delete this request?')">Delete</a>
                                    </div>
                                </td>
                            </tr>
                        </s:iterator>
                    </s:else>
                </tbody>
            </table>
        </div>
    </div>
</div>

</body>
</html>
