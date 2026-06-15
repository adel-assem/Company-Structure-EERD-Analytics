import random

def generate_data():
    # Target entities name pools
    fnames = ['Adel', 'Assem', 'Mohamed', 'Basiony', 'Soliman', 'Ahmed', 'Omar', 'Ali', 'Amr', 'Mostafa', 'Khaled', 'Sara']
    lnames = ['Mohamed', 'Assem', 'Basiony', 'Soliman', 'Hassan', 'Ibrahim', 'Abdelrahman', 'Mansour', 'Samy', 'Gaber']
    locations = ['Cairo', 'Giza', 'Alexandria', 'Mansoura', 'Tanta', 'Asyut']
    departments = ['HR', 'IT', 'Finance', 'Marketing']
    roles = ['Manager', 'Staff']
    
    sql_statements = []
    sql_statements.append("USE company_db;\nGO\n")
    
    # 1. Generate Departments
    sql_statements.append("-- Inserting Departments")
    for i in range(1, len(departments) + 1):
        sql_statements.append(f"INSERT INTO DEPARTMENT VALUES ({i}, '{departments[i-1]}', NULL, NULL);")
    
    # 2. Generate Department Locations
    sql_statements.append("\n-- Inserting Dept Locations")
    sql_statements.append("INSERT INTO DEPT_LOCATIONS VALUES (1, 'Cairo'), (1, 'Giza'), (2, 'Alexandria'), (3, 'Cairo'), (4, 'Giza');")
            
    # 3. Generate Projects
    sql_statements.append("\n-- Inserting Projects")
    sql_statements.append("INSERT INTO PROJECT VALUES (10, 'AI Portal', 'Cairo', 2);")
    sql_statements.append("INSERT INTO PROJECT VALUES (20, 'E-Banking App', 'Giza', 3);")
    sql_statements.append("INSERT INTO PROJECT VALUES (30, 'HR Automation', 'Alexandria', 1);")
    sql_statements.append("INSERT INTO PROJECT VALUES (40, 'Data Warehouse', 'Cairo', 2);")

    # 4. Generate Core Employees Data (EERD Mapping Setup)
    sql_statements.append("\n-- Inserting Employees (Superclass & Subclasses)")
    sql_statements.append("INSERT INTO EMPLOYEE VALUES ('100000001', 'Adel', 'A', 'Assem', '2003-05-12', 'Cairo', 'M', 25000, NULL, 2, 'Manager');")
    sql_statements.append("INSERT INTO SALARIED_EMPLOYEE VALUES ('100000001', 300000);")
    
    sql_statements.append("INSERT INTO EMPLOYEE VALUES ('100000002', 'Mohamed', 'M', 'Basiony', '1998-11-20', 'Giza', 'M', 18000, '100000001', 2, 'Staff');")
    sql_statements.append("INSERT INTO HOURLY_EMPLOYEE VALUES ('100000002', 120.50);")

    # Save statements to file
    with open('1_database_schema_and_data.sql', 'a') as file:
        file.write("\n".join(sql_statements))
    print("Python automation script structured successfully.")

if __name__ == "__main__":
    generate_data()