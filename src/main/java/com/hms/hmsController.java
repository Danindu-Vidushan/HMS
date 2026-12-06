package com.hms;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/")
public class hmsController extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final hmsDAO dao = new hmsDAO();

    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        doGet(req, res);
    }

    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String act = req.getServletPath();

        switch (act) {
            case "/loginDoctor":
                checkLogin(req, res);
                break;
            case "/dashboard":
                showDashboard(req, res);
                break;
            case "/insertPatient":
                insertPatient(req, res);
                break;
            case "/update":
                showUpdateForm(req, res);
                break;
            case "/updatePatient":
                updatePatient(req, res);
                break;
            case "/delete":
                deletePatient(req, res);
                break;
            case "/logout":
                logoutDoctor(req, res);
                break;
            default:
                RequestDispatcher rd = req.getRequestDispatcher("index.jsp");
                rd.forward(req, res);
                break;
        }
    }

    // Authenticate doctor using doctors.txt and create session
    private void checkLogin(HttpServletRequest req, HttpServletResponse res)throws IOException, ServletException {
        String un = req.getParameter("uname");
        String up = req.getParameter("upass");

        if (dao.doctorCheck(un, up)) {
            HttpSession session = req.getSession();
            session.setAttribute("doctor", un);
            System.out.println("Doctor login success: " + un);
            res.sendRedirect("dashboard");
        } else {
            System.out.println("Invalid login attempt for username: " + un);
            req.setAttribute("errorMsg", "Invalid username or password! Please try again.");
            RequestDispatcher rd = req.getRequestDispatcher("login.jsp");
            rd.forward(req, res);
        }
    }

    // Load all patients from patients.txt and display dashboard.jsp
    private void showDashboard(HttpServletRequest req, HttpServletResponse res)throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("doctor") == null) {
            res.sendRedirect("login.jsp");
            return;
        }
        List<Patient> ptList = dao.getAllPatients();
        req.setAttribute("pts", ptList);
        RequestDispatcher rd = req.getRequestDispatcher("dashboard.jsp");
        rd.forward(req, res);
    }

    // Add a new patient into patients.txt
    private void insertPatient(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("doctor") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        String name = req.getParameter("uname");
        int age = Integer.parseInt(req.getParameter("uage"));
        String gender = req.getParameter("ugender");
        String address = req.getParameter("uaddress");
        String phoneNumber = req.getParameter("uphone");

        Patient pt = new Patient(name, age, gender, address, phoneNumber);
        dao.addNewPatient(pt);

        res.sendRedirect("dashboard");
    }

    // Fetch existing patient by ID and open pre-filled update.jsp
    private void showUpdateForm(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("doctor") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(req.getParameter("id"));
        Patient oldPatient = dao.selectOldPatient(id);

        req.setAttribute("pt", oldPatient);
        RequestDispatcher rd = req.getRequestDispatcher("update.jsp");
        rd.forward(req, res);
    }

    // Save updated patient details into patients.txt
    private void updatePatient(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("doctor") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(req.getParameter("uid"));
        String name = req.getParameter("uname");
        int age = Integer.parseInt(req.getParameter("uage"));
        String gender = req.getParameter("ugender");
        String address = req.getParameter("uaddress");
        String phoneNumber = req.getParameter("uphone");

        Patient updatedPatient = new Patient(id, name, age, gender, address, phoneNumber);
        dao.updateOldPatient(updatedPatient);

        res.sendRedirect("dashboard");
    }

    // Delete patient by ID from patients.txt
    private void deletePatient(HttpServletRequest req, HttpServletResponse res)throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("doctor") == null) {
            res.sendRedirect("login.jsp");
            return;
        }

        int id = Integer.parseInt(req.getParameter("id"));
        dao.deletePatient(id);

        res.sendRedirect("dashboard");
    }
    // Destroy doctor session and redirect to homepage
    private void logoutDoctor(HttpServletRequest req, HttpServletResponse res)throws IOException {
        HttpSession session = req.getSession(false);
        if (session != null) {
            session.removeAttribute("doctor");
            session.invalidate();
        }
        res.sendRedirect("index.jsp");
    }
}