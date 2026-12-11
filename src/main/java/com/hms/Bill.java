package com.hms;

/**
 * Bill class (model class)
 * This class keeps the details of one bill.
 * One line in bills.txt = one Bill object.
 * Status can be: PAID or UNPAID.
 * Amount is a double, so values like Rs. 8500.50 also work.
 * The order of the values in the text file is:
 * id, patient_id, description, amount, bill_date, payment_method, status
 */
public class Bill {

    private int    id;            // bill number (comes automatically)
    private int    patientId;     // number of the patient (from patients.txt)
    private String description;   // what this bill is for
    private double amount;        // bill amount in Rupees (Rs.)
    private String billDate;      // date of the bill (yyyy-MM-dd)
    private String paymentMethod; // Cash / Card / Insurance / e-Wallet
    private String status;        // PAID / UNPAID

    /** Empty constructor. JSP needs this one. */
    public Bill() {
    }

    /** This constructor fills all the values at one time. HmsDAO uses this when it reads the file. */
    public Bill(int id, int patientId, String description, double amount,
                String billDate, String paymentMethod, String status) {
        this.id = id;
        this.patientId = patientId;
        this.description = description;
        this.amount = amount;
        this.billDate = billDate;
        this.paymentMethod = paymentMethod;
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

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public String getBillDate() {
        return billDate;
    }

    public void setBillDate(String billDate) {
        this.billDate = billDate;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    @Override
    public String toString() {
        return "Bill{id=" + id + ", patientId=" + patientId + ", amount="
                + amount + ", method='" + paymentMethod + "', status='"
                + status + "'}";
    }
}
