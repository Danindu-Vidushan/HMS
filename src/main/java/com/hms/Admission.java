package com.hms;

/**
 * Admission class (model class)
 * This class keeps the details of one ward admission.
 * One line in admissions.txt = one Admission object.
 * Status can be: ADMITTED or DISCHARGED.
 * discharge_date is empty until the patient goes home.
 * The order of the values in the text file is:
 * id, patient_id, ward, room_no, admission_date, discharge_date, status, notes
 */
public class Admission {

    private int    id;             // admission number (comes automatically)
    private int    patientId;      // number of the patient (from patients.txt)
    private String ward;           // ward name. Example: General Ward, ICU
    private String roomNo;         // room number. Example: 101
    private String admissionDate;  // the date the patient came to the ward (yyyy-MM-dd)
    private String dischargeDate;  // the date the patient went home. Empty if he is still in the ward.
    private String status;         // ADMITTED / DISCHARGED
    private String notes;          // a small note about the patient

    /** Empty constructor. JSP needs this one. */
    public Admission() {
    }

    /** This constructor fills all the values at one time. HmsDAO uses this when it reads the file. */
    public Admission(int id, int patientId, String ward, String roomNo,
                     String admissionDate, String dischargeDate, String status,
                     String notes) {
        this.id = id;
        this.patientId = patientId;
        this.ward = ward;
        this.roomNo = roomNo;
        this.admissionDate = admissionDate;
        this.dischargeDate = dischargeDate;
        this.status = status;
        this.notes = notes;
    }

    /* ----- Getters and setters ----- */

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getPatientId() {
        return patientId;
    }

    public void setPatientId(int patientId) {
        this.patientId = patientId;
    }

    public String getWard() {
        return ward;
    }

    public void setWard(String ward) {
        this.ward = ward;
    }

    public String getRoomNo() {
        return roomNo;
    }

    public void setRoomNo(String roomNo) {
        this.roomNo = roomNo;
    }

    public String getAdmissionDate() {
        return admissionDate;
    }

    public void setAdmissionDate(String admissionDate) {
        this.admissionDate = admissionDate;
    }

    public String getDischargeDate() {
        return dischargeDate;
    }

    public void setDischargeDate(String dischargeDate) {
        this.dischargeDate = dischargeDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getNotes() {
        return notes;
    }

    public void setNotes(String notes) {
        this.notes = notes;
    }

    @Override
    public String toString() {
        return "Admission{id=" + id + ", patientId=" + patientId + ", ward='"
                + ward + "', roomNo='" + roomNo + "', status='" + status + "'}";
    }
}
