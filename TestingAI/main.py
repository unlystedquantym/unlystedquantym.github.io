import pyodbc
from pyodbc import Connection

# Connection parameters
server = 'localhost\\SQLEXPRESS'  # Adjust if necessary
database = 'divvy'       # Replace with your database name

# Create the connection string
connection_string = f'DRIVER={{SQL Server}};SERVER={server};DATABASE={database};Trusted_Connection=yes;'

query = f'select top(1) * from dbo.calendar order by cal_date'

# Connect to the database
try:
    connection: Connection = pyodbc.connect(connection_string)
    print("Connection successful.")

    # Optionally, you can create a cursor and execute a query
    cursor = connection.cursor()
    cursor.execute(query)  # Replace with your actual table name
    for row in cursor.fetchall():
        print(row)

except pyodbc.Error as ex:
    sqlstate = ex.args[0]
    print("Connection failed: ", sqlstate)

finally:
    if connection:
        connection.close()



# See PyCharm help at https://www.jetbrains.com/help/pycharm/
