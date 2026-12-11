package com.hms;

/**
 * Appointment class (model class)
 * This class keeps the details of one appointment (channeling).
 * One line in appointments.txt = one Appointment object.
 * patient_id and doctor_id connect this with the patient and the doctor.
 * Status can be: PENDING, COMPLETED or CANCELLED.
 * The order of the values in the text file is:
 * id, patient_id, doctor_id, appointment_date, appointment_time, reason, status
 */
public class Appointment {

    private int    id;              // appointment number (comes automatically)
    private int    patientId;       // number of the patient (from patients.txt)
    private int    doctorId;        // number of the doctor (from doctors.txt)
    private String appointmentDate; // date of the appointment (yyyy-MM-dd)
    private String appointmentTime; // time of the appointment (HH:mm)
    private String reason;          // why the patient comes
    private String status;          // PENDING / COMPLETED / CANCELLED

    /** Empty constructor. JSP needs this one. */
    public Appointment() {
    }

    /** This constructor fills all the values at one time. HmsDAO uses this when it reads the file. */
    public Appointment(int id, int patientId, int doctorId, String appointmentDate,
                       String appointmentTime, String reason, String status) {
        this.id = id;
        this.patientId = patientId;
        this.doctorId = doctorId;
        this.appointmentDate = appointmentDate;
        this.appointmentTime = appointmentTime;
        this.reason = reason;
        this.status = status;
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

    public int getDoctorId() {
        return doctorId;
    }

    public void setDoctorId(int doctorId) {
        this.doctorId = doctorId;
    }

    public String getAppointmentDate() {
        return appointmentDate;
    }

    public void setAppointmentDate(String appointmentDate) {
        this.appointmentDate = appointmentDate;
    }

    public String getAppointmentTime() {
        return appointmentTime;
    }

    public void setAppointmentTime(String appointmentTime) {
        this.appointmentTime = appointmentTime;
    }

    public String getReason() {
        return reason;
    }

    public void setReason(String reason) {
        this.reason = reason;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Appointment{id=" + id + ", patientId=" + patientId
                + ", doctorId=" + doctorId + ", date='" + appointmentDate
                + "', time='" + appointmentTime + "', status='" + status + "'}";
    }
}
