# ABC Insurance — Protection Plan Web Application
## J2EE | MVC | MySQL | Eclipse JEE + WildFly

---

## Default Login Accounts
| Role     | Username | Password  |
|----------|----------|-----------|
| Admin    | admin    | Admin@123 |
| Customer | john_doe | Test@123  |

---

## Setup Steps

### Step 1 — Run the Database
Open MySQL Workbench → File → Open SQL Script → select `database.sql` → Run All

### Step 2 — Set Your DB Password
Open `src/main/java/com/abc/util/DBConnection.java`
Change line: `private static final String DB_PASS = "YOUR_MYSQL_PASSWORD";`

### Step 3 — Import into Eclipse JEE
- File → Import → Maven → Existing Maven Projects → Browse to this folder → Finish
- Right-click project → Maven → Update Project → OK

### Step 4 — Add WildFly Server
- Window → Preferences → Server → Runtime Environments → Add → WildFly → Browse to WildFly folder
- Window → Show View → Servers → New Server → WildFly → Finish

### Step 5 — Run
- Right-click project → Run As → Run on Server → WildFly
- Open browser: http://localhost:8080/ProtectionPlanApp/

---

## Features
### Customer Portal
- Register / Login / Logout with secure SHA-256 hashed passwords
- Register digital devices from the admin-managed catalog
- Submit repair/replacement claims (max 3 per device)
- View all claims and their status (pending / approved / rejected)
- **[NEW - Phase 3 Feature]** Warranty Status Page with visual progress bars
  showing protection plan expiry date, days remaining, and claim usage per device

### Admin Panel
- View all customer accounts + search by name/email/username
- Manage product catalog (view all + add new products)
- Review all claims + approve or reject pending claims (with status counts)
- Full nested report: Customers → Devices → Claims

### Security
- SHA-256 password hashing (no plain-text passwords stored)
- AuthFilter blocks unauthenticated access to all /customer/* and /admin/* routes
- Role-based access control (customer ↔ admin separation)
- PreparedStatements everywhere (SQL injection prevention)
- Server-side validation on all forms
- Client-side validation via validation.js
- Session timeout: 30 minutes

---

## Project Structure
```
src/main/java/com/abc/
  model/      User, ProductCatalog, RegisteredProduct, Claim, WarrantyInfo
  dao/        UserDAO, ProductDAO, ClaimDAO
  util/       DBConnection, PasswordUtil
  filter/     AuthFilter
  controller/
    LoginServlet, RegisterServlet, LogoutServlet
    customer/  DashboardServlet, RegisterProductServlet, AddClaimServlet, WarrantyServlet
    admin/     AdminDashboardServlet, ManageUsersServlet, ManageProductsServlet,
               AddProductServlet, ManageClaimsServlet, UpdateClaimServlet, ReportsServlet

src/main/webapp/
  css/style.css
  js/validation.js
  index.jsp (redirects to login)
  WEB-INF/
    web.xml
    views/
      login.jsp, register.jsp, error.jsp
      customer/  dashboard, registerProduct, addClaim, warranty
      admin/     dashboard, users, products, addProduct, claims, reports
```
