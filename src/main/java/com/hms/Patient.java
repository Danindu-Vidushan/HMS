package com.hms;

/**
 * Patient class (model class)
 * This class keeps the details of one patient.
 * One line in patients.txt = one Patient object.
 * The order of the values in the text file is:
 * id, full_name, nic, gender, age, phone, email, address,
 * city, blood_group, registered_date
 */
public class Patient {

    private int    id;             // patient number (comes automatically)
    private String fullName;       // full name of the patient
    private String nic;            // NIC number
    private String gender;         // Male / Female / Other
    private int    age;            // age of the patient
    private String phone;          // phone number
    private String email;          // email address
    private String address;        // home address
    private String city;           // city
    private String bloodGroup;     // A+ A- B+ B- AB+ AB- O+ O-
    private String registeredDate; // the date the patient first came (yyyy-MM-dd)

    /** Empty constructor. JSP needs this one. */
    public Patient() {
    }

    /** This constructor fills all the values at one time. HmsDAO uses this when it reads the file. */
    public Patient(int id, String fullName, String nic, String gender, int age,
                   String phone, String email, String address, String city,
                   String bloodGroup, String registeredDate) {
        this.id = id;
        this.fullName = fullName;
        this.nic = nic;
        this.gender = gender;
        this.age = age;
        this.phone = phone;
        this.email = email;
        this.address = address;
        this.city = city;
        this.bloodGroup = bloodGroup;
        this.registeredDate = registeredDate;
    }

    /* ----- Getters and setters ----- */

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getNic() {
        return nic;
    }

    public void setNic(String nic) {
        this.nic = nic;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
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

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getCity() {
        return city;
    }

    public void setCity(String city) {
        this.city = city;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public String getRegisteredDate() {
        return registeredDate;
    }

    public void setRegisteredDate(String registeredDate) {
        this.registeredDate = registeredDate;
    }

    @Override
    public String toString() {
        return "Patient{id=" + id + ", fullName='" + fullName + "', nic='" + nic
                + "', gender='" + gender + "', age=" + age + ", phone='" + phone
                + "', city='" + city + "', bloodGroup='" + bloodGroup + "'}";
    }
}
