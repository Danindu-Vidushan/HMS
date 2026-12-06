package com.hms;

import java.io.BufferedReader;
import java.io.BufferedWriter;
import java.io.File;
import java.io.FileReader;
import java.io.FileWriter;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;

public class hmsDAO {
    private final File doctorFile;
    private final File patientFile;

    public hmsDAO() {
        File dataDir = resolveDataDirectory();
        this.doctorFile = new File(dataDir, "doctors.txt");
        this.patientFile = new File(dataDir, "patient.txt");
        initDataFiles();
    }

    private File resolveDataDirectory() {
        File projectDataDir = new File("data");

        try {
            if (projectDataDir.exists() && projectDataDir.isDirectory() && projectDataDir.canWrite()) {
                return projectDataDir;
            }
            if (projectDataDir.mkdirs()) {
                return projectDataDir;
            }
        } catch (Exception ignored) {
        }

        File homeDataDir = new File(System.getProperty("user.home"), "hms_data");
        if(!homeDataDir.exists()){
            homeDataDir.mkdir();
        }
        return homeDataDir;
    }

    private synchronized void initDataFiles() {
        try {
            if (!doctorFile.exists()) {
                try (BufferedWriter bw = new BufferedWriter(new FileWriter(doctorFile, StandardCharsets.UTF_8, false))) {
                    bw.write("1,anony,12345");
                    bw.newLine();
                    
                }
            }
            if (!patientFile.exists()) {
                try (BufferedWriter bw = new BufferedWriter(new FileWriter(patientFile, StandardCharsets.UTF_8, false))) {
                    bw.write("1,Saman,20,male,123 street,1234567890");
                    bw.newLine();
                    bw.write("2,Kamal,25,male,456 street,0987654321");
                    bw.newLine();
                    bw.write("3,Nuwan,20,male,123 street,1234575670");
                    bw.newLine();
                    bw.write("4,Kamala,20,female,34 street,1234567348");
                    bw.newLine();
                }
            }
            System.out.println("Text File Database Ready: " + patientFile.getAbsolutePath());
        } catch (IOException e) {
            e.printStackTrace();
            }
        }

        private String clean(String input) {
            if (input == null) {
                return "";
            }
            return input.replace(",", " ").replace("\r", "").replace("\n", "").trim();
        }

        private String formatPatientLine(Patient pt){
            return pt.getId() + ","
            + clean(pt.getName()) + ","
            + pt.getAge() + ","
            + clean(pt.getGender()) + ","
            + clean(pt.getAddress()) + ","
            + clean(pt.getPhoneNumber());
        }

        public boolean doctorCheck(String un, String up) {
            if (un == null || up == null) {
                return false;
            }
            try(BufferedReader  br = new BufferedReader(new FileReader(doctorFile, StandardCharsets.UTF_8))) {
                String line;
                while ((line = br.readLine()) != null) {
                    if (line.trim().isEmpty()) {
                        continue;
                    }
                    String[] parts = line.split(",");
                    if (parts.length >= 3) {
                        String fileUsername = parts[1].trim();
                        String filePassword = parts[2].trim();
                        if (fileUsername.equals(un.trim()) && filePassword.equals(up.trim())) {
                            return true;
                        }
                    }
                }
            } catch (IOException e) {
                e.printStackTrace();
            }
            return false;
        }

        // 2. Read All Patients (Replaces: SELECT * FROM patient)
    public synchronized List<Patient> getAllPatients() {
        List<Patient> ptList = new ArrayList<>();

        if (!patientFile.exists()) {
            return ptList;
        }

        try (BufferedReader br = new BufferedReader(
                new FileReader(patientFile, StandardCharsets.UTF_8))) {
            String line;
            while ((line = br.readLine()) != null) {
                if (line.trim().isEmpty()) {
                    continue;
                }
                String[] parts = line.split(",");
                if (parts.length >= 6) {
                    int id = Integer.parseInt(parts[0].trim());
                    String name = parts[1].trim();
                    int age = Integer.parseInt(parts[2].trim());
                    String gender = parts[3].trim();
                    String address = parts[4].trim();
                    String phoneNumber = parts[5].trim();

                    ptList.add(new Patient(id, name, age, gender, address, phoneNumber));
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return ptList;
    }

    // 3. Insert New Patient (Replaces: INSERT INTO patient(...) VALUES(...))
    public synchronized void addNewPatient(Patient pt) {
        List<Patient> currentList = getAllPatients();

        // Auto-increment ID calculation (max existing ID + 1)
        int nextId = 1;
        for (Patient existing : currentList) {
            if (existing.getId() >= nextId) {
                nextId = existing.getId() + 1;
            }
        }
        pt.setId(nextId);

        // Append new patient as a line at the end of patients.txt
        try (BufferedWriter bw = new BufferedWriter(
                new FileWriter(patientFile, StandardCharsets.UTF_8, true))) {
            bw.write(formatPatientLine(pt));
            bw.newLine();
            System.out.println("Inserted Patient into patients.txt: " + pt);
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    // 4. Select One Patient by ID (Replaces: SELECT * FROM patient WHERE id=?)
    public synchronized Patient selectOldPatient(int id) {
        List<Patient> currentList = getAllPatients();
        for (Patient pt : currentList) {
            if (pt.getId() == id) {
                return pt;
            }
        }
        return null;
    }

    // 5. Update Existing Patient (Replaces: UPDATE patient SET ... WHERE id=?)
    public synchronized boolean updateOldPatient(Patient updatedPatient) {
        List<Patient> ptList = getAllPatients();
        boolean updated = false;

        for (int i = 0; i < ptList.size(); i++) {
            if (ptList.get(i).getId() == updatedPatient.getId()) {
                ptList.set(i, updatedPatient);
                updated = true;
                break;
            }
        }

        if (updated) {
            // Rewrite patients.txt with the updated list (append = false)
            try (BufferedWriter bw = new BufferedWriter(
                    new FileWriter(patientFile, StandardCharsets.UTF_8, false))) {
                for (Patient pt : ptList) {
                    bw.write(formatPatientLine(pt));
                    bw.newLine();
                }
                System.out.println("Updated Patient in patients.txt: " + updatedPatient);
            } catch (IOException e) {
                e.printStackTrace();
                return false;
            }
        }
        return updated;
    }

    // 6. Delete Patient by ID (Replaces: DELETE FROM patient WHERE id=?)
    public synchronized void deletePatient(int id) {
        List<Patient> ptList = getAllPatients();

        // Rewrite patients.txt skipping the patient with matching ID
        try (BufferedWriter bw = new BufferedWriter(
                new FileWriter(patientFile, StandardCharsets.UTF_8, false))) {
            for (Patient pt : ptList) {
                if (pt.getId() != id) {
                    bw.write(formatPatientLine(pt));
                    bw.newLine();
                }
            }
            System.out.println("Deleted Patient ID " + id + " from patients.txt");
        } catch (IOException e) {
            e.printStackTrace();
        }
    }
}