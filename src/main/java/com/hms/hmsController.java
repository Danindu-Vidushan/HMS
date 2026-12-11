package com.hms;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * HMSController class
 * This is the main servlet of our project. It is like the brain.
 * Every request from the browser first comes to this class.
 * It looks at what the user wants to do (login, add a patient,
 * delete a bill, ...), calls HmsDAO to do that work, and then
 * opens the correct JSP page.
 *
 * @WebServlet("/") means this one servlet handles all the URLs.
 * So we do not need to write servlet mappings in web.xml.
 * doPost() also calls doGet(), so both methods work the same way.
 */
@WebServlet("/")
public class HMSController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        doGet(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HmsDAO.initDataFiles(); // first check: all 5 text files must be there

        String action = req.getServletPath();
        if (action == null || action.isEmpty()) {
            action = "/";
        }

        switch (action) {

            /* ---------- Pages that anyone can see (no login needed) ---------- */
            case "/":
                forward(req, resp, "index.jsp");
                break;

            case "/loginDoctor":
                loginDoctor(req, resp);
                break;

            case "/register":
                forward(req, resp, "register.jsp");
                break;

            case "/registerDoctor":
                registerDoctor(req, resp);
                break;

            case "/logout":
                HttpSession kill = req.getSession(false);
                if (kill != null) {
                    kill.invalidate();
                }
                resp.sendRedirect("login.jsp");
                break;

            /* ---------- Dashboard page ---------- */
            case "/dashboard":
                if (!guard(req, resp)) { return; }
                dashboard(req, resp);
                break;

            /* ---------- Patient part ---------- */
            case "/patients":
                if (!guard(req, resp)) { return; }
                req.setAttribute("patients",
                        HmsDAO.searchPatients(req.getParameter("q")));
                req.setAttribute("searchQuery", req.getParameter("q"));
                forward(req, resp, "patients.jsp");
                break;

            case "/patientForm":
                if (!guard(req, resp)) { return; }
                req.setAttribute("bloodGroups", HmsDAO.BLOOD_GROUPS);
                req.setAttribute("today", HmsDAO.today());
                String pid = req.getParameter("id");
                if (pid != null && !pid.isEmpty()) {
                    req.setAttribute("patient", HmsDAO.getPatientById(toInt(pid)));
                }
                forward(req, resp, "patient_form.jsp");
                break;

            case "/insertPatient":
                if (!guard(req, resp)) { return; }
                Patient np = new Patient();
                fillPatient(np, req);
                if (!validPatient(np)) {
                    resp.sendRedirect("patientForm?error=invalid");
                    break;
                }
                HmsDAO.addPatient(np);
                resp.sendRedirect("patients");
                break;

            case "/updatePatient":
                if (!guard(req, resp)) { return; }
                Patient up = new Patient();
                up.setId(toInt(req.getParameter("id")));
                fillPatient(up, req);
                if (!validPatient(up)) {
                    resp.sendRedirect("patientForm?error=invalid&id=" + up.getId());
                    break;
                }
                HmsDAO.updatePatient(up);
                resp.sendRedirect("patients");
                break;

            case "/deletePatient":
                if (!guard(req, resp)) { return; }
                HmsDAO.deletePatient(toInt(req.getParameter("id")));
                resp.sendRedirect("patients");
                break;

            /* ---------- Appointment part ---------- */
            case "/appointments":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                req.setAttribute("appointments", HmsDAO.getAllAppointments());
                forward(req, resp, "appointments.jsp");
                break;

            case "/appointmentForm":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                String aid = req.getParameter("id");
                if (aid != null && !aid.isEmpty()) {
                    req.setAttribute("appointment",
                            HmsDAO.getAppointmentById(toInt(aid)));
                }
                forward(req, resp, "appointment_form.jsp");
                break;

            case "/insertAppointment":
                if (!guard(req, resp)) { return; }
                Appointment na = new Appointment();
                fillAppointment(na, req);
                if (!validAppointment(na)) {
                    resp.sendRedirect("appointmentForm?error=invalid");
                    break;
                }
                HmsDAO.addAppointment(na);
                resp.sendRedirect("appointments");
                break;

            case "/updateAppointment":
                if (!guard(req, resp)) { return; }
                Appointment ua = new Appointment();
                ua.setId(toInt(req.getParameter("id")));
                fillAppointment(ua, req);
                if (!validAppointment(ua)) {
                    resp.sendRedirect("appointmentForm?error=invalid&id=" + ua.getId());
                    break;
                }
                HmsDAO.updateAppointment(ua);
                resp.sendRedirect("appointments");
                break;

            case "/deleteAppointment":
                if (!guard(req, resp)) { return; }
                HmsDAO.deleteAppointment(toInt(req.getParameter("id")));
                resp.sendRedirect("appointments");
                break;

            /* ---------- Admission part ---------- */
            case "/admissions":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                req.setAttribute("admissions", HmsDAO.getAllAdmissions());
                forward(req, resp, "admissions.jsp");
                break;

            case "/admissionForm":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                String mid = req.getParameter("id");
                if (mid != null && !mid.isEmpty()) {
                    req.setAttribute("admission",
                            HmsDAO.getAdmissionById(toInt(mid)));
                }
                forward(req, resp, "admission_form.jsp");
                break;

            case "/insertAdmission":
                if (!guard(req, resp)) { return; }
                Admission nm = new Admission();
                fillAdmission(nm, req);
                if (!validAdmission(nm)) {
                    resp.sendRedirect("admissionForm?error=invalid");
                    break;
                }
                HmsDAO.addAdmission(nm);
                resp.sendRedirect("admissions");
                break;

            case "/updateAdmission":
                if (!guard(req, resp)) { return; }
                Admission um = new Admission();
                um.setId(toInt(req.getParameter("id")));
                fillAdmission(um, req);
                if (!validAdmission(um)) {
                    resp.sendRedirect("admissionForm?error=invalid&id=" + um.getId());
                    break;
                }
                HmsDAO.updateAdmission(um);
                resp.sendRedirect("admissions");
                break;

            case "/dischargePatient":
                if (!guard(req, resp)) { return; }
                HmsDAO.dischargeAdmission(toInt(req.getParameter("id")));
                resp.sendRedirect("admissions");
                break;

            case "/deleteAdmission":
                if (!guard(req, resp)) { return; }
                HmsDAO.deleteAdmission(toInt(req.getParameter("id")));
                resp.sendRedirect("admissions");
                break;

            /* ---------- Billing part ---------- */
            case "/billing":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                req.setAttribute("bills", HmsDAO.getAllBills());
                req.setAttribute("totalPaid", HmsDAO.totalPaid());
                req.setAttribute("totalUnpaid", HmsDAO.totalUnpaid());
                forward(req, resp, "billing.jsp");
                break;

            case "/billForm":
                if (!guard(req, resp)) { return; }
                loadLookups(req);
                String bid = req.getParameter("id");
                if (bid != null && !bid.isEmpty()) {
                    req.setAttribute("bill", HmsDAO.getBillById(toInt(bid)));
                }
                forward(req, resp, "bill_form.jsp");
                break;

            case "/insertBill":
                if (!guard(req, resp)) { return; }
                Bill nb = new Bill();
                fillBill(nb, req);
                if (!validBill(nb)) {
                    resp.sendRedirect("billForm?error=invalid");
                    break;
                }
                HmsDAO.addBill(nb);
                resp.sendRedirect("billing");
                break;

            case "/updateBill":
                if (!guard(req, resp)) { return; }
                Bill ub = new Bill();
                ub.setId(toInt(req.getParameter("id")));
                fillBill(ub, req);
                if (!validBill(ub)) {
                    resp.sendRedirect("billForm?error=invalid&id=" + ub.getId());
                    break;
                }
                HmsDAO.updateBill(ub);
                resp.sendRedirect("billing");
                break;

            case "/markPaid":
                if (!guard(req, resp)) { return; }
                HmsDAO.markBillPaid(toInt(req.getParameter("id")));
                resp.sendRedirect("billing");
                break;

            case "/deleteBill":
                if (!guard(req, resp)) { return; }
                HmsDAO.deleteBill(toInt(req.getParameter("id")));
                resp.sendRedirect("billing");
                break;

            default:
                resp.sendRedirect("");
                break;
        }
    }

    /* ================= Helper methods ================= */

    /** Security check. If the user did not login, send him back to the login page. */
    private boolean guard(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        HttpSession s = req.getSession(false);
        if (s == null || s.getAttribute("doctor") == null) {
            resp.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }

    private void forward(HttpServletRequest req, HttpServletResponse resp, String page)
            throws ServletException, IOException {
        req.getRequestDispatcher(page).forward(req, resp);
    }

    private void loginDoctor(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String un = req.getParameter("un");
        String pw = req.getParameter("pw");
        Doctor doctor = HmsDAO.checkLogin(un == null ? "" : un, pw == null ? "" : pw);
        if (doctor != null) {
            // login is correct. Save the doctor in the session and go to the dashboard.
            HttpSession s = req.getSession(true);
            s.setAttribute("doctor", doctor);
            resp.sendRedirect("dashboard");
        } else {
            // login is wrong. Go back to the login page with an error.
            resp.sendRedirect("login.jsp?error=1");
        }
    }

    /** This saves a new doctor who filled the register form. */
    private void registerDoctor(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {
        String fullName = req.getParameter("fullName");
        String specialization = req.getParameter("specialization");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");
        String username = req.getParameter("username");
        String pass1 = req.getParameter("password");
        String confirm = req.getParameter("confirmPassword");

        // Check 1: main boxes must not be empty.
        if (fullName == null || fullName.trim().isEmpty()
                || username == null || username.trim().isEmpty()
                || pass1 == null || pass1.trim().isEmpty()) {
            resp.sendRedirect("register.jsp?error=empty");
            return;
        }
        // Check 2: the two password boxes must match.
        if (!pass1.equals(confirm)) {
            resp.sendRedirect("register.jsp?error=mismatch");
            return;
        }
        // Check 3: username style, password length, phone and email style.
        if (!username.trim().matches("[A-Za-z0-9_]{3,20}")
                || pass1.trim().length() < 6
                || (!isBlank(phone) && !validPhone(phone))
                || !validEmail(email)) {
            resp.sendRedirect("register.jsp?error=invalid");
            return;
        }
        // Check 4: save the doctor. addDoctor says false if the username is taken.
        Doctor d = new Doctor();
        d.setFullName(fullName.trim());
        d.setSpecialization(specialization == null ? "" : specialization.trim());
        d.setPhone(phone == null ? "" : phone.trim());
        d.setEmail(email == null ? "" : email.trim());
        d.setUsername(username.trim());
        d.setPassword(pass1.trim());
        if (HmsDAO.addDoctor(d)) {
            // Done. Go to the login page with a green success message.
            resp.sendRedirect("login.jsp?registered=1");
        } else {
            resp.sendRedirect("register.jsp?error=taken");
        }
    }

    /** JSP pages must show names, not only id numbers. So we send these lists to the pages. */
    private void loadLookups(HttpServletRequest req) {
        req.setAttribute("patients", HmsDAO.getAllPatients());
        req.setAttribute("doctors", HmsDAO.getAllDoctors());
        req.setAttribute("patientNames", HmsDAO.patientNameMap());
        req.setAttribute("doctorNames", HmsDAO.doctorNameMap());
        req.setAttribute("wards", HmsDAO.WARDS);
        req.setAttribute("paymentMethods", HmsDAO.PAYMENT_METHODS);
        req.setAttribute("appointmentStatuses", HmsDAO.APPOINTMENT_STATUSES);
        req.setAttribute("bloodGroups", HmsDAO.BLOOD_GROUPS);
        req.setAttribute("today", HmsDAO.today());
    }

    /** This counts the numbers for the dashboard page and sends them to dashboard.jsp. */
    private void dashboard(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        List<Patient> patients = HmsDAO.getAllPatients();
        List<Appointment> appointments = HmsDAO.getAllAppointments();
        List<Admission> admissions = HmsDAO.getAllAdmissions();
        List<Bill> bills = HmsDAO.getAllBills();

        String today = HmsDAO.today();
        int todayCount = 0;
        int pendingCount = 0;
        for (Appointment a : appointments) {
            if (today.equals(a.getAppointmentDate())) {
                todayCount++;
            }
            if ("PENDING".equalsIgnoreCase(a.getStatus())) {
                pendingCount++;
            }
        }
        int admittedCount = 0;
        for (Admission m : admissions) {
            if ("ADMITTED".equalsIgnoreCase(m.getStatus())) {
                admittedCount++;
            }
        }

        req.setAttribute("patients", patients);
        req.setAttribute("appointments", appointments);
        req.setAttribute("admissions", admissions);
        req.setAttribute("bills", bills);
        req.setAttribute("patientNames", HmsDAO.patientNameMap());
        req.setAttribute("doctorNames", HmsDAO.doctorNameMap());
        req.setAttribute("todayCount", todayCount);
        req.setAttribute("pendingCount", pendingCount);
        req.setAttribute("admittedCount", admittedCount);
        req.setAttribute("totalPaid", HmsDAO.totalPaid());
        req.setAttribute("totalUnpaid", HmsDAO.totalUnpaid());
        req.setAttribute("today", today);
        forward(req, resp, "dashboard.jsp");
    }

    /* ---------- Take the values from the form and put them into the object ---------- */

    private void fillPatient(Patient p, HttpServletRequest req) {
        p.setFullName(req.getParameter("fullName"));
        p.setNic(req.getParameter("nic"));
        p.setGender(req.getParameter("gender"));
        p.setAge(toInt(req.getParameter("age")));
        p.setPhone(req.getParameter("phone"));
        p.setEmail(req.getParameter("email"));
        p.setAddress(req.getParameter("address"));
        p.setCity(req.getParameter("city"));
        p.setBloodGroup(req.getParameter("bloodGroup"));
        p.setRegisteredDate(req.getParameter("registeredDate"));
    }

    private void fillAppointment(Appointment a, HttpServletRequest req) {
        a.setPatientId(toInt(req.getParameter("patientId")));
        a.setDoctorId(toInt(req.getParameter("doctorId")));
        a.setAppointmentDate(req.getParameter("appointmentDate"));
        a.setAppointmentTime(req.getParameter("appointmentTime"));
        a.setReason(req.getParameter("reason"));
        a.setStatus(req.getParameter("status"));
    }

    private void fillAdmission(Admission m, HttpServletRequest req) {
        m.setPatientId(toInt(req.getParameter("patientId")));
        m.setWard(req.getParameter("ward"));
        m.setRoomNo(req.getParameter("roomNo"));
        m.setAdmissionDate(req.getParameter("admissionDate"));
        m.setDischargeDate(req.getParameter("dischargeDate"));
        m.setStatus(req.getParameter("status"));
        m.setNotes(req.getParameter("notes"));
    }

    private void fillBill(Bill b, HttpServletRequest req) {
        b.setPatientId(toInt(req.getParameter("patientId")));
        b.setDescription(req.getParameter("description"));
        b.setAmount(toDouble(req.getParameter("amount")));
        b.setBillDate(req.getParameter("billDate"));
        b.setPaymentMethod(req.getParameter("paymentMethod"));
        b.setStatus(req.getParameter("status"));
    }

    /* ---------- Input validation (these checks run on the server too) ---------- */

    // True if the text is empty or only spaces.
    private boolean isBlank(String s) {
        return s == null || s.trim().isEmpty();
    }

    // Phone: only numbers, +, - and spaces. 7 to 15 characters long.
    private boolean validPhone(String s) {
        return s != null && s.trim().matches("[0-9+\\- ]{7,15}");
    }

    // Email: simple check. An empty email is also OK where the form allows it.
    private boolean validEmail(String s) {
        return s == null || s.trim().isEmpty()
                || s.trim().matches("^[^@ ]+@[^@ ]+\\.[^@ ]+$");
    }

    private boolean validPatient(Patient p) {
        if (isBlank(p.getFullName()) || isBlank(p.getNic())
                || isBlank(p.getAddress()) || isBlank(p.getCity())) {
            return false;
        }
        // Sri Lanka NIC: old = 9 numbers + V/X, new = 12 numbers.
        if (!p.getNic().trim().matches("([0-9]{9}[vVxX]|[0-9]{12})")) {
            return false;
        }
        if (p.getAge() < 0 || p.getAge() > 130) {
            return false;
        }
        if (!validPhone(p.getPhone()) || !validEmail(p.getEmail())) {
            return false;
        }
        return !isBlank(p.getRegisteredDate());
    }

    private boolean validAppointment(Appointment a) {
        return a.getPatientId() > 0 && a.getDoctorId() > 0
                && !isBlank(a.getAppointmentDate()) && !isBlank(a.getAppointmentTime())
                && !isBlank(a.getReason());
    }

    private boolean validAdmission(Admission m) {
        if (m.getPatientId() <= 0 || isBlank(m.getWard())
                || isBlank(m.getRoomNo()) || isBlank(m.getAdmissionDate())) {
            return false;
        }
        // If a discharge date is typed, it cannot be before the admission date.
        return isBlank(m.getDischargeDate())
                || m.getDischargeDate().compareTo(m.getAdmissionDate()) >= 0;
    }

    private boolean validBill(Bill b) {
        return b.getPatientId() > 0 && !isBlank(b.getDescription())
                && b.getAmount() > 0 && !isBlank(b.getBillDate());
    }

    private int toInt(String s) {
        try {
            return Integer.parseInt(s == null ? "" : s.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }

    private double toDouble(String s) {
        try {
            return Double.parseDouble(s == null ? "" : s.trim());
        } catch (NumberFormatException e) {
            return 0.0;
        }
    }
}
