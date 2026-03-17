import mysql.connector
from mysql.connector import Error

def connect_to_mysql():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            port=3306,
            user="root",
            password="Punith@24",
            database="e_rail"
        )
        
        if connection.is_connected():
            cursor = connection.cursor()
            
            # Show all tables in the database
            print("\nTables in e_rail database:")
            cursor.execute("SHOW TABLES")
            tables = cursor.fetchall()
            for table in tables:
                print(f"\nTable: {table[0]}")
                # Show structure of each table
                cursor.execute(f"DESCRIBE {table[0]}")
                structure = cursor.fetchall()
                for column in structure:
                    print(f"Column: {column[0]}, Type: {column[1]}")
                
                # Show sample data from each table
                print(f"\nSample data from {table[0]}:")
                cursor.execute(f"SELECT * FROM {table[0]} LIMIT 5")
                rows = cursor.fetchall()
                for row in rows:
                    print(row)
                print("-" * 50)
            
    except Error as e:
        print(f"Error while connecting to MySQL: {e}")
    finally:
        if 'connection' in locals() and connection.is_connected():
            cursor.close()
            connection.close()
            print("\nMySQL connection is closed")

if __name__ == "__main__":
    connect_to_mysql() 