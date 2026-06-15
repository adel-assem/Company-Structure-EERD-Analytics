# Company Structure & Advanced EERD Data Analytics

An advanced relational database implementation focused on organizational structure management, enterprise-grade data generation, and complex analytical querying. This project demonstrates the full database lifecycle: from conceptual design and mapping to physical implementation and business intelligence reporting.

## 📖 Case Study Overview
This system is designed to manage the organizational structure and operational activities of a company. The system stores data about employees, departments, projects, dependents, and project assignments. 
* Employees can work on multiple projects, and each project can have multiple employees through the `WORKS_ON` relationship. 
* Each employee works for one department, and each department can have multiple employees. 
* Each department controls multiple projects, and each project belongs to one department. 
* Additionally, employees may have multiple dependents, and each dependent is associated with one employee.

---

## 🎨 Database Design Lifecycle

### 1. Conceptual Design (ERD)
The initial logical phase capturing the core business requirements and entity relationships.
![ERD](erd.png)

### 2. Relational Mapping
Translating the conceptual design into tabular relations, defining primary and foreign keys.
![Mapping](mapping.png)

### 3. Enhanced Entity-Relationship Diagram (EERD)
Applying advanced database constraints, including Superclass/Subclass relationships for the `EMPLOYEE` entity (`SALARIED_EMPLOYEE` and `HOURLY_EMPLOYEE`) using Disjoint and Total Specialization.
![EERD](eerd.png)

### 4. Physical Schema Diagram (SQL Server)
The final physical implementation in SQL Server, successfully handling circular dependencies and ensuring referential integrity.
![Database Diagram](schema_diagram.png)

---

## 🚀 Key Technical Features Applied
* **Enhanced ERD Implementation:** Mapped out subclass entities with strict disjoint constraints.
* **Circular Dependency Resolution:** Resolved initialization boundaries between `EMPLOYEE` and `DEPARTMENT` managers using safe `ALTER TABLE` sequencing.
* **Hybrid Workflow Integration:** Complemented with a Python generator script demonstrating programmatic SQL ingestion concepts.

---

## 📈 Analytical Insights & Core Query Results

To demonstrate the data engineering capabilities, several advanced business intelligence queries were executed, featuring conditional performance metrics (`CASE WHEN`), full multi-table operations (`JOINs`), and department budget aggregations.

**The queries executed include:**
1. **Salary Budget Analysis:** Dynamically monitors running operational expenditure across multiple company divisions.
2. **Project Commitment Tracker:** Evaluates employee workload utilizing active performance states (High Commitment, Standard, Part-Time).
3. **Management Hierarchy Evaluation:** Tracks active department heads along with their leadership lifecycle details and annual compensation.

**Below are the combined output results for the analytical queries:**
![Queries Results](queries_results.png)

---

## 📂 Project Architecture & Deployment
The repository contains the following files structured for clean execution:
1. `1_database_schema_and_data.sql`: Complete DDL/DML setup script with mock production data.
2. `2_advanced_analytical_queries.sql`: Production business intelligence scripts.
3. `generator.py`: Programmatic data insertion script architecture.

**To Run:**
Open **SQL Server Management Studio (SSMS)**, execute the schema script first to build the framework, then run the analytical queries to observe the outputs.