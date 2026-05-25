package com.attendance.dao;

import com.attendance.model.AttendanceRegularization;
import com.attendance.util.MongoUtil;
import com.mongodb.client.MongoCollection;
import com.mongodb.client.model.Filters;
import com.mongodb.client.model.Sorts;
import com.mongodb.client.model.ReplaceOptions;
import java.util.ArrayList;
import java.util.List;

public class AttendanceRegularizationDAO {
    private final MongoCollection<AttendanceRegularization> collection;

    public AttendanceRegularizationDAO() {
        this.collection = MongoUtil.getDatabase().getCollection("regularization_requests", AttendanceRegularization.class);
        seedDataIfNeeded();
    }

    public void save(AttendanceRegularization req) {
        try {
            // Auto-increment logic: find the max requestId
            AttendanceRegularization maxReq = collection.find()
                    .sort(Sorts.descending("requestId"))
                    .first();
            long nextId = (maxReq != null) ? maxReq.getRequestId() + 1 : 1L;
            req.setRequestId(nextId);
            
            collection.insertOne(req);
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void update(AttendanceRegularization req) {
        try {
            collection.replaceOne(
                Filters.eq("requestId", req.getRequestId()), 
                req, 
                new ReplaceOptions().upsert(true)
            );
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public void delete(Long id) {
        try {
            collection.deleteOne(Filters.eq("requestId", id));
        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    public AttendanceRegularization getById(Long id) {
        try {
            return collection.find(Filters.eq("requestId", id)).first();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<AttendanceRegularization> getAll() {
        try {
            return collection.find().into(new ArrayList<>());
        } catch (Exception e) {
            e.printStackTrace();
            return new ArrayList<>();
        }
    }

    private void seedDataIfNeeded() {
        try {
            if (collection.countDocuments() == 0) {
                // Seed some default data to make the dashboard look beautiful
                AttendanceRegularization r1 = new AttendanceRegularization();
                r1.setRequestId(1L);
                r1.setStudentName("Alice Smith");
                r1.setRollNumber("CSE001");
                r1.setDepartment("Computer Science");
                r1.setSubjectName("Database Management Systems");
                r1.setAbsentDate("2026-05-18");
                r1.setReason("Medical");
                r1.setProofSubmitted("Yes");
                r1.setRequestDate("2026-05-19");
                r1.setApprovalStatus("Approved");
                r1.setAttendanceStatus("Regularized");
                r1.setRemarks("Medical certificate submitted.");
                collection.insertOne(r1);

                AttendanceRegularization r2 = new AttendanceRegularization();
                r2.setRequestId(2L);
                r2.setStudentName("Bob Jones");
                r2.setRollNumber("CSE002");
                r2.setDepartment("Computer Science");
                r2.setSubjectName("Computer Networks");
                r2.setAbsentDate("2026-05-20");
                r2.setReason("College Event");
                r2.setProofSubmitted("No");
                r2.setRequestDate("2026-05-21");
                r2.setApprovalStatus("Rejected");
                r2.setAttendanceStatus("Not Regularized");
                r2.setRemarks("No proof submitted for the event.");
                collection.insertOne(r2);

                AttendanceRegularization r3 = new AttendanceRegularization();
                r3.setRequestId(3L);
                r3.setStudentName("Charlie Brown");
                r3.setRollNumber("ECE001");
                r3.setDepartment("Electronics & Communication");
                r3.setSubjectName("Digital Signal Processing");
                r3.setAbsentDate("2026-05-22");
                r3.setReason("Personal Work");
                r3.setProofSubmitted("Yes");
                r3.setRequestDate("2026-05-23");
                r3.setApprovalStatus("Pending");
                r3.setAttendanceStatus("Under Review");
                r3.setRemarks("Under verification.");
                collection.insertOne(r3);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
