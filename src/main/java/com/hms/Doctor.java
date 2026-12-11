package com.hms;

/**
 * Doctor class (model class)
 * This class keeps the details of one doctor.
 * One line in doctors.txt = one Doctor object.
 * The doctor also uses this to login to the system.
 * The order of the values in the text file is:
 * id, username, password, full_name, specialization, phone, email
 */
public class Doctor {

    private int    id;             // doctor number (comes automatically)
    private String username;       // login username
    private String password;       // login password
    private String fullName;       // full name of the doctor
    private String specialization; // example: General Medicine, Cardiology
    private String phone;          // phone number
    private String email;          // email address

    /** Empty constructor. JSP needs this one. */
    public Doctor() {
    }

    /** This constructor fills all the values at one time. HmsDAO uses this when it reads the file. */
    public Doctor(int id, String username, String password, String fullName,
                  String specialization, String phone, String email) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.fullName = fullName;
        this.specialization = specialization;
        this.phone = phone;
        this.email = email;
    }

    /* ----- Getters and setters ----- */

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getSpecialization() {
        return specialization;
    }

    public void setSpecialization(String specialization) {
        this.specialization = specialization;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    @Override
    public String toString() {
        return "Doctor{id=" + id + ", username='" + username + "', fullName='"
                + fullName + "', specialization='" + specialization + "'}";
    }
}
