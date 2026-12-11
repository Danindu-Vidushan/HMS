package com.hms;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/**
 * HmsDAO class
 * This is the database class of our project.
 * But we do not use MySQL here. We save all the data in 5 text files:
 *
 *   doctors.txt, patients.txt, appointments.txt, admissions.txt, bills.txt
 *
 * Simple rules of these files:
 *   - 1 line = 1 record.
 *   - Values in a line are separated by a comma (,).
 *   - The first value is always the id number. It comes automatically.
 *     New id = biggest id in the file + 1.
 *
 * All the methods here are static, so we can call them like this:
 * HmsDAO.getAllPatients()
 * The word synchronized is used so that two users cannot write
 * to the same file at the same time.
 */
public class HmsDAO {

    /* ---------- 0. Where are the data files? ---------- */

    private static final Path DATA_DIR = resolveDataDir();

    public static final String[] WARDS = {
        "General Ward", "ICU", "Cardiology", "Orthopedic",
        "Maternity", "Pediatric", "Emergency"
    };

    public static final String[] PAYMENT_METHODS = {
        "Cash", "Card", "Insurance", "e-Wallet"
    };

    public static final String[] APPOINTMENT_STATUSES = {
        "PENDING", "COMPLETED", "CANCELLED"
    };

    public static final String[] BLOOD_GROUPS = {
        "A+", "A-", "B+", "B-", "AB+", "AB-", "O+", "O-"
    };

    private static Path resolveDataDir() {
        // We always use ONE fixed place for the data files:
        // a folder called "hms_data" inside the user's home folder.
        // So the files are always in the same place, no matter how
        // Tomcat was started. Open this folder to see doctors.txt:
        //   Windows : C:\\Users\\YourName\\hms_data
        //   Linux   : /home/YourName/hms_data
        Path home = Paths.get(System.getProperty("user.home"), "hms_data");
        try {
            Files.createDirectories(home);
        } catch (IOException ignored) {
            // we cannot do anything more
        }
        return home;
    }

    /**
     * Older versions of this project saved the files in a "data" folder
     * next to the place Tomcat was started. If we find those old files,
     * we copy them once to the new hms_data folder, so no data is lost.
     */
    private static void copyOldDataFiles() {
        Path oldFolder = Paths.get("data").toAbsolutePath().normalize();
        if (oldFolder.equals(DATA_DIR)) {
            return;
        }
        String[] names = {
            "doctors.txt", "patients.txt", "appointments.txt",
            "admissions.txt", "bills.txt"
        };
        for (String name : names) {
            Path oldFile = oldFolder.resolve(name);
            Path newFile = file(name);
            try {
                if (Files.exists(oldFile) && !Files.exists(newFile)) {
                    Files.copy(oldFile, newFile);
                }
            } catch (IOException ignored) {
                // if copy fails, the seed data will be used
            }
        }
    }

    /** This gives the full path of the data folder. */
    public static String dataDirInfo() {
        return DATA_DIR.toString();
    }

    private static Path file(String name) {
        return DATA_DIR.resolve(name);
    }

    /** If a text file is not there, this makes it and puts some sample data inside. */
    public static synchronized void initDataFiles() {
        copyOldDataFiles();
        seedIfMissing("doctors.txt", new String[] {
            "1,anonymous,123456,Anonymous Doctor,General Medicine,+94 77 123 4567,anonymous@hms.lk",
            "2,admin,admin123,Dr. Anusha Perera,Hospital Administrator,+94 71 234 5678,anusha@hms.lk"
        });
        seedIfMissing("patients.txt", new String[] {
            "1,Dineth Perera,200012345678,Male,25,+94 77 000 1111,dineth.p@gmail.com,45 Galle Road,Kandy,B+,2026-01-15",
            "2,Kamal Silva,198512345678,Male,41,+94 71 111 2222,kamal.s@yahoo.com,12 Temple Road,Galle,O+,2026-02-03",
            "3,Sashini Fernando,199823456789,Female,28,+94 76 222 3333,sashini.f@gmail.com,88 Lake View,Kurunegala,AB+,2026-03-21",
            "4,Dasun Jayasuriya,197509876543,Male,51,+94 70 333 4444,dasun.j@outlook.com,3 Kandy Road,Peradeniya,A-,2026-05-09",
            "5,Nimali Gunawardena,199034567812,Female,36,+94 77 444 5555,nimali.g@gmail.com,21 Flower Road,Colombo,B-,2026-08-17",
            "6,Ruwan Bandara,196845678901,Male,58,+94 78 555 6666,ruwan.b@gmail.com,7 Hill Street,Nuwara Eliya,O-,2026-10-02"
        });
        seedIfMissing("appointments.txt", new String[] {
            "1,3,1,2026-11-26,09:30,Fever and cough review,PENDING",
            "2,5,1,2026-11-26,10:15,Diabetes monthly checkup,PENDING",
            "3,2,2,2026-11-25,14:00,Medical report collection,COMPLETED",
            "4,6,1,2026-11-27,11:45,Chest pain follow-up,PENDING",
            "5,1,2,2026-11-20,16:30,General consultation,COMPLETED",
            "6,4,1,2026-11-24,08:50,Blood pressure monitoring,CANCELLED"
        });
        seedIfMissing("admissions.txt", new String[] {
            "1,6,ICU,101,2026-11-24,,ADMITTED,Chest pain - under observation",
            "2,4,Cardiology,204,2026-11-20,2026-11-23,DISCHARGED,Hypertension treatment completed",
            "3,2,General Ward,305,2026-11-26,,ADMITTED,Dengue fever monitoring"
        });
        seedIfMissing("bills.txt", new String[] {
            "1,6,ICU room charge (2 nights),45000.00,2026-11-26,Insurance,UNPAID",
            "2,4,Cardiology consultation + ECG,8500.00,2026-11-23,Cash,PAID",
            "3,2,Dengue full blood count,3200.00,2026-11-26,Cash,UNPAID",
            "4,3,Channeling fee,2500.00,2026-11-25,e-Wallet,PAID"
        });
        System.out.println("Text File Database Ready: " + DATA_DIR);
    }

    private static void seedIfMissing(String name, String[] seedLines) {
        Path p = file(name);
        if (Files.exists(p)) {
            return;
        }
        try (BufferedWriter bw = Files.newBufferedWriter(p, StandardCharsets.UTF_8)) {
            for (String line : seedLines) {
                bw.write(line);
                bw.newLine();
            }
        } catch (IOException e) {
            System.err.println("HmsDAO: cannot seed " + name + " -> " + e.getMessage());
        }
    }

    /* ---------- 1. Small helper methods for reading and writing files ---------- */

    /** This reads one full file. It gives every line as small pieces (columns). */
    private static List<String[]> readTable(String name) {
        List<String[]> rows = new ArrayList<>();
        Path p = file(name);
        if (!Files.exists(p)) {
            initDataFiles();
        }
        try (BufferedReader br = Files.newBufferedReader(p, StandardCharsets.UTF_8)) {
            String line;
            while ((line = br.readLine()) != null) {
                line = line.trim();
                if (!line.isEmpty()) {
                    rows.add(line.split(",", -1));
                }
            }
        } catch (IOException e) {
            System.err.println("HmsDAO: cannot read " + name + " -> " + e.getMessage());
        }
        return rows;
    }

    /** This writes the full list back to the file. */
    private static void writeTable(String name, List<String[]> rows) {
        try (BufferedWriter bw = Files.newBufferedWriter(file(name), StandardCharsets.UTF_8)) {
            for (String[] r : rows) {
                bw.write(String.join(",", r));
                bw.newLine();
            }
        } catch (IOException e) {
            System.err.println("HmsDAO: cannot write " + name + " -> " + e.getMessage());
        }
    }

    /** This removes commas and new lines from what the user typed. If we do not do this, the columns of the file will break. */
    public static String sanitize(String value) {
        if (value == null) {
            return "";
        }
        return value.replaceAll("[,\\r\\n]+", " ").trim();
    }

    /** This finds the next id number: biggest id + 1. */
    private static int nextId(String name) {
        int max = 0;
        for (String[] r : readTable(name)) {
            max = Math.max(max, parseInt(col(r, 0), 0));
        }
        return max + 1;
    }

    private static String col(String[] row, int i) {
        return (row.length > i && row[i] != null) ? row[i].trim() : "";
    }

    private static int parseInt(String s, int fallback) {
        try {
            return Integer.parseInt(s.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    private static double parseDouble(String s, double fallback) {
        try {
            return Double.parseDouble(s.trim());
        } catch (NumberFormatException e) {
            return fallback;
        }
    }

    /** This gives today's date, like 2026-11-26. */
    public static String today() {
        return LocalDate.now().format(DateTimeFormatter.ISO_LOCAL_DATE);
    }

    /* ---------- 2. Doctors (login and doctor list) ---------- */

    /** This checks the username and password when a doctor logs in.
     * It only reads doctors.txt - no username or password is written inside this code.
     * So if you change doctors.txt, the login also changes. */
    public static synchronized Doctor checkLogin(String username, String password) {
        // Remove extra spaces the user may type by mistake.
        // The username check also ignores capital/small letters.
        String un = (username == null) ? "" : username.trim();
        String pw = (password == null) ? "" : password.trim();
        for (String[] r : readTable("doctors.txt")) {
            if (col(r, 1).equalsIgnoreCase(un) && col(r, 2).equals(pw)) {
                return toDoctor(r);
            }
        }
        return null;
    }

    /**
     * This adds a new doctor (doctor registration).
     * If the username is already used by another doctor, we do not add
     * him and we return false. The id number comes automatically.
     */
    public static synchronized boolean addDoctor(Doctor d) {
        List<String[]> rows = readTable("doctors.txt");
        String newUsername = sanitize(d.getUsername());
        for (String[] r : rows) {
            if (col(r, 1).equalsIgnoreCase(newUsername)) {
                return false; // this username is already taken
            }
        }
        int id = nextId("doctors.txt");
        d.setId(id);
        rows.add(new String[] {
            String.valueOf(id), newUsername, sanitize(d.getPassword()),
            sanitize(d.getFullName()), sanitize(d.getSpecialization()),
            sanitize(d.getPhone()), sanitize(d.getEmail())
        });
        writeTable("doctors.txt", rows);
        return true;
    }

    public static synchronized List<Doctor> getAllDoctors() {
        List<Doctor> list = new ArrayList<>();
        for (String[] r : readTable("doctors.txt")) {
            list.add(toDoctor(r));
        }
        return list;
    }

    public static synchronized Doctor getDoctorById(int id) {
        for (Doctor d : getAllDoctors()) {
            if (d.getId() == id) {
                return d;
            }
        }
        return null;
    }

    private static Doctor toDoctor(String[] r) {
        return new Doctor(parseInt(col(r, 0), 0), col(r, 1), col(r, 2),
                col(r, 3), col(r, 4), col(r, 5), col(r, 6));
    }

    /* ---------- 3. Patients (add, view, edit, delete and search) ---------- */

    /** This gives the list of all patients. */
    public static synchronized List<Patient> getAllPatients() {
        List<Patient> list = new ArrayList<>();
        for (String[] r : readTable("patients.txt")) {
            list.add(toPatient(r));
        }
        return list;
    }

    /** This searches patients by name, NIC, city or phone number. */
    public static synchronized List<Patient> searchPatients(String q) {
        List<Patient> out = new ArrayList<>();
        String needle = (q == null) ? "" : q.trim().toLowerCase();
        for (Patient p : getAllPatients()) {
            if (needle.isEmpty()
                    || p.getFullName().toLowerCase().contains(needle)
                    || p.getNic().toLowerCase().contains(needle)
                    || p.getCity().toLowerCase().contains(needle)
                    || p.getPhone().toLowerCase().contains(needle)) {
                out.add(p);
            }
        }
        return out;
    }

    /** This gives one patient. We find him by his id number. */
    public static synchronized Patient getPatientById(int id) {
        for (Patient p : getAllPatients()) {
            if (p.getId() == id) {
                return p;
            }
        }
        return null;
    }

    /** This adds a new patient to patients.txt. The id comes automatically. */
    public static synchronized boolean addPatient(Patient p) {
        List<String[]> rows = readTable("patients.txt");
        int id = 0;
        for (String[] r : rows) {
            id = Math.max(id, parseInt(col(r, 0), 0));
        }
        id += 1;
        p.setId(id);
        rows.add(new String[] {
            String.valueOf(id), sanitize(p.getFullName()), sanitize(p.getNic()),
            sanitize(p.getGender()), String.valueOf(p.getAge()),
            sanitize(p.getPhone()), sanitize(p.getEmail()),
            sanitize(p.getAddress()), sanitize(p.getCity()),
            sanitize(p.getBloodGroup()), sanitize(p.getRegisteredDate())
        });
        writeTable("patients.txt", rows);
        return true;
    }

    /** This saves the changed details of a patient. */
    public static synchronized boolean updatePatient(Patient p) {
        List<String[]> rows = readTable("patients.txt");
        boolean found = false;
        for (int i = 0; i < rows.size(); i++) {
            if (parseInt(col(rows.get(i), 0), 0) == p.getId()) {
                rows.set(i, new String[] {
                    String.valueOf(p.getId()), sanitize(p.getFullName()),
                    sanitize(p.getNic()), sanitize(p.getGender()),
                    String.valueOf(p.getAge()), sanitize(p.getPhone()),
                    sanitize(p.getEmail()), sanitize(p.getAddress()),
                    sanitize(p.getCity()), sanitize(p.getBloodGroup()),
                    sanitize(p.getRegisteredDate())
                });
                found = true;
                break;
            }
        }
        if (found) {
            writeTable("patients.txt", rows);
        }
        return found;
    }

    /** This deletes a patient. His appointments, admissions and bills are also deleted. */
    public static synchronized boolean deletePatient(int id) {
        List<String[]> rows = readTable("patients.txt");
        boolean found = rows.removeIf(r -> parseInt(col(r, 0), 0) == id);
        if (found) {
            writeTable("patients.txt", rows);
            // also delete the appointments, admissions and bills of this patient
            purgeByPatientId("appointments.txt", id);
            purgeByPatientId("admissions.txt", id);
            purgeByPatientId("bills.txt", id);
        }
        return found;
    }

    private static void purgeByPatientId(String table, int patientId) {
        List<String[]> rows = readTable(table);
        if (rows.removeIf(r -> parseInt(col(r, 1), 0) == patientId)) {
            writeTable(table, rows);
        }
    }

    private static Patient toPatient(String[] r) {
        return new Patient(parseInt(col(r, 0), 0), col(r, 1), col(r, 2),
                col(r, 3), parseInt(col(r, 4), 0), col(r, 5), col(r, 6),
                col(r, 7), col(r, 8), col(r, 9), col(r, 10));
    }

    /* ---------- 4. Appointments (add, view, edit, delete) ---------- */

    public static synchronized List<Appointment> getAllAppointments() {
        List<Appointment> list = new ArrayList<>();
        for (String[] r : readTable("appointments.txt")) {
            list.add(toAppointment(r));
        }
        return list;
    }

    public static synchronized Appointment getAppointmentById(int id) {
        for (Appointment a : getAllAppointments()) {
            if (a.getId() == id) {
                return a;
            }
        }
        return null;
    }

    public static synchronized boolean addAppointment(Appointment a) {
        List<String[]> rows = readTable("appointments.txt");
        int id = nextId("appointments.txt");
        a.setId(id);
        rows.add(new String[] {
            String.valueOf(id), String.valueOf(a.getPatientId()),
            String.valueOf(a.getDoctorId()), sanitize(a.getAppointmentDate()),
            sanitize(a.getAppointmentTime()), sanitize(a.getReason()),
            sanitize(a.getStatus())
        });
        writeTable("appointments.txt", rows);
        return true;
    }

    public static synchronized boolean updateAppointment(Appointment a) {
        List<String[]> rows = readTable("appointments.txt");
        boolean found = false;
        for (int i = 0; i < rows.size(); i++) {
            if (parseInt(col(rows.get(i), 0), 0) == a.getId()) {
                rows.set(i, new String[] {
                    String.valueOf(a.getId()), String.valueOf(a.getPatientId()),
                    String.valueOf(a.getDoctorId()),
                    sanitize(a.getAppointmentDate()),
                    sanitize(a.getAppointmentTime()), sanitize(a.getReason()),
                    sanitize(a.getStatus())
                });
                found = true;
                break;
            }
        }
        if (found) {
            writeTable("appointments.txt", rows);
        }
        return found;
    }

    public static synchronized boolean deleteAppointment(int id) {
        List<String[]> rows = readTable("appointments.txt");
        boolean found = rows.removeIf(r -> parseInt(col(r, 0), 0) == id);
        if (found) {
            writeTable("appointments.txt", rows);
        }
        return found;
    }

    private static Appointment toAppointment(String[] r) {
        return new Appointment(parseInt(col(r, 0), 0), parseInt(col(r, 1), 0),
                parseInt(col(r, 2), 0), col(r, 3), col(r, 4), col(r, 5), col(r, 6));
    }

    /* ---------- 5. Admissions (add, view, edit, delete and discharge) ---------- */

    public static synchronized List<Admission> getAllAdmissions() {
        List<Admission> list = new ArrayList<>();
        for (String[] r : readTable("admissions.txt")) {
            list.add(toAdmission(r));
        }
        return list;
    }

    public static synchronized Admission getAdmissionById(int id) {
        for (Admission a : getAllAdmissions()) {
            if (a.getId() == id) {
                return a;
            }
        }
        return null;
    }

    public static synchronized boolean addAdmission(Admission a) {
        List<String[]> rows = readTable("admissions.txt");
        int id = nextId("admissions.txt");
        a.setId(id);
        rows.add(new String[] {
            String.valueOf(id), String.valueOf(a.getPatientId()),
            sanitize(a.getWard()), sanitize(a.getRoomNo()),
            sanitize(a.getAdmissionDate()), sanitize(a.getDischargeDate()),
            sanitize(a.getStatus()), sanitize(a.getNotes())
        });
        writeTable("admissions.txt", rows);
        return true;
    }

    public static synchronized boolean updateAdmission(Admission a) {
        List<String[]> rows = readTable("admissions.txt");
        boolean found = false;
        for (int i = 0; i < rows.size(); i++) {
            if (parseInt(col(rows.get(i), 0), 0) == a.getId()) {
                rows.set(i, new String[] {
                    String.valueOf(a.getId()), String.valueOf(a.getPatientId()),
                    sanitize(a.getWard()), sanitize(a.getRoomNo()),
                    sanitize(a.getAdmissionDate()), sanitize(a.getDischargeDate()),
                    sanitize(a.getStatus()), sanitize(a.getNotes())
                });
                found = true;
                break;
            }
        }
        if (found) {
            writeTable("admissions.txt", rows);
        }
        return found;
    }

    /** When we click the Discharge button: discharge date becomes today and status becomes DISCHARGED. */
    public static synchronized boolean dischargeAdmission(int id) {
        Admission a = getAdmissionById(id);
        if (a == null) {
            return false;
        }
        a.setDischargeDate(today());
        a.setStatus("DISCHARGED");
        return updateAdmission(a);
    }

    public static synchronized boolean deleteAdmission(int id) {
        List<String[]> rows = readTable("admissions.txt");
        boolean found = rows.removeIf(r -> parseInt(col(r, 0), 0) == id);
        if (found) {
            writeTable("admissions.txt", rows);
        }
        return found;
    }

    private static Admission toAdmission(String[] r) {
        return new Admission(parseInt(col(r, 0), 0), parseInt(col(r, 1), 0),
                col(r, 2), col(r, 3), col(r, 4), col(r, 5), col(r, 6), col(r, 7));
    }

    /* ---------- 6. Bills (add, view, edit, delete, mark paid and totals) ---------- */

    public static synchronized List<Bill> getAllBills() {
        List<Bill> list = new ArrayList<>();
        for (String[] r : readTable("bills.txt")) {
            list.add(toBill(r));
        }
        return list;
    }

    public static synchronized Bill getBillById(int id) {
        for (Bill b : getAllBills()) {
            if (b.getId() == id) {
                return b;
            }
        }
        return null;
    }

    public static synchronized boolean addBill(Bill b) {
        List<String[]> rows = readTable("bills.txt");
        int id = nextId("bills.txt");
        b.setId(id);
        rows.add(new String[] {
            String.valueOf(id), String.valueOf(b.getPatientId()),
            sanitize(b.getDescription()), String.format("%.2f", b.getAmount()),
            sanitize(b.getBillDate()), sanitize(b.getPaymentMethod()),
            sanitize(b.getStatus())
        });
        writeTable("bills.txt", rows);
        return true;
    }

    public static synchronized boolean updateBill(Bill b) {
        List<String[]> rows = readTable("bills.txt");
        boolean found = false;
        for (int i = 0; i < rows.size(); i++) {
            if (parseInt(col(rows.get(i), 0), 0) == b.getId()) {
                rows.set(i, new String[] {
                    String.valueOf(b.getId()), String.valueOf(b.getPatientId()),
                    sanitize(b.getDescription()),
                    String.format("%.2f", b.getAmount()), sanitize(b.getBillDate()),
                    sanitize(b.getPaymentMethod()), sanitize(b.getStatus())
                });
                found = true;
                break;
            }
        }
        if (found) {
            writeTable("bills.txt", rows);
        }
        return found;
    }

    /** When we click the Mark Paid button: status becomes PAID. */
    public static synchronized boolean markBillPaid(int id) {
        Bill b = getBillById(id);
        if (b == null) {
            return false;
        }
        b.setStatus("PAID");
        return updateBill(b);
    }

    public static synchronized boolean deleteBill(int id) {
        List<String[]> rows = readTable("bills.txt");
        boolean found = rows.removeIf(r -> parseInt(col(r, 0), 0) == id);
        if (found) {
            writeTable("bills.txt", rows);
        }
        return found;
    }

    /** This gives the total of all PAID bills. This is the money we already got. */
    public static synchronized double totalPaid() {
        double sum = 0;
        for (Bill b : getAllBills()) {
            if ("PAID".equalsIgnoreCase(b.getStatus())) {
                sum += b.getAmount();
            }
        }
        return sum;
    }

    /** This gives the total of all UNPAID bills. This is the money we still have to get. */
    public static synchronized double totalUnpaid() {
        double sum = 0;
        for (Bill b : getAllBills()) {
            if (!"PAID".equalsIgnoreCase(b.getStatus())) {
                sum += b.getAmount();
            }
        }
        return sum;
    }

    private static Bill toBill(String[] r) {
        return new Bill(parseInt(col(r, 0), 0), parseInt(col(r, 1), 0),
                col(r, 2), parseDouble(col(r, 3), 0.0), col(r, 4), col(r, 5),
                col(r, 6));
    }

    /* ---------- 7. Name lists (id -> name). JSP pages use these to show names, not numbers. ---------- */

    public static Map<Integer, String> patientNameMap() {
        Map<Integer, String> map = new LinkedHashMap<>();
        for (Patient p : getAllPatients()) {
            map.put(p.getId(), p.getFullName());
        }
        return map;
    }

    public static Map<Integer, String> doctorNameMap() {
        Map<Integer, String> map = new LinkedHashMap<>();
        for (Doctor d : getAllDoctors()) {
            map.put(d.getId(), d.getFullName());
        }
        return map;
    }
}
