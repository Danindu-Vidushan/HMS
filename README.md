# Hospital Management System (HMS) — JSP + Servlet + Text-File Database

A realistic full HMS built in **VS Code** with **Maven**: Doctor Login, Dashboard,
Patients (full profile), Doctors, Appointments/Channeling, Ward Admissions + Discharge,
and Billing with PAID/UNPAID income totals.

**Database = plain text files** (`data/*.txt`, comma-separated). No MySQL, no Eclipse.

## Run (easiest — one command)

```bash
mvn clean package cargo:run
```

Cargo downloads Tomcat 10.1.28 automatically, deploys the app and starts it.
Then open: **http://localhost:8090/HMS/**  (stop with `Ctrl+C`)

## Run (your own Tomcat 10.1+)

```bash
mvn clean package          # creates target/HMS.war
# copy target/HMS.war into Tomcat's webapps/ folder, start Tomcat, open the URL above
```

## Login

| Username | Password   | Doctor                  |
|----------|------------|-------------------------|
| anonymous | 123456     | Anonymous Doctor     |
| admin    | admin123   | Dr. Anusha Perera |

## Doctor Registration

New doctors can create their own account from the home page
(**Doctor Register** button) or the login page (**Register here** link),
or directly at: **http://localhost:8090/HMS/register**
After registering, login with the new username/password. Usernames must
be unique; the two password boxes must match.

## Notes

- Requires JDK 11+ (tested on JDK 21), Maven 3.9+, and internet on the first build
  (Maven dependencies + Bootstrap CDN).
- **Where are my data files?** Always in ONE fixed place:
  the `hms_data` folder inside your user home folder
  (Windows: `C:\Users\YourName\hms_data`, open it with Win+R -> `%USERPROFILE%\hms_data`).
  `doctors.txt` is there - registrations and logins read/write that file.
  The `data/` folder in this project only holds the first-time sample files.
  Delete the `hms_data` folder and restart to reset to sample data.
  Login is checked only from `doctors.txt` (nothing is hardcoded in the code):
  edit that file and the login changes.
- Seed totals to verify on the Billing page: PAID Rs. 11,000.00 · UNPAID Rs. 48,200.00.
- Full step-by-step explanation (English + Sinhala) is in the companion PDF:
  `HMS_JSP_Servlet_TextFile_Database_Guide_EN_SI.pdf`.

## Troubleshooting: HTTP 500 `ClassNotFoundException: org.apache.jsp.index_jsp`

This is **not a code error** — it is Tomcat's stale JSP cache (its `work` folder),
which happens when a new WAR is copied over an old deployment (verified working
on Tomcat 10.1.28 and 10.1.62). Fix:

1. Stop Tomcat.
2. Delete Tomcat's `work` folder (or `work/Catalina/localhost/HMS`).
3. Delete `webapps/HMS` and `webapps/HMS.war`.
4. Run `mvn clean package`, copy the fresh `target/HMS.war` into `webapps/`.
5. Start Tomcat and open http://localhost:8090/HMS/
