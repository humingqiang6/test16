#!/usr/bin/env python3
"""
PostgreSQL connection script using psycopg2
This script demonstrates how to connect to a PostgreSQL database using psycopg2
"""

import psycopg2
from psycopg2 import sql
import sys


def connect_to_postgresql(host, database, user, password, port=5432):
    """
    Connect to PostgreSQL database
    
    Args:
        host (str): PostgreSQL server host
        database (str): Database name
        user (str): Username
        password (str): Password
        port (int): Port number (default 5432)
    
    Returns:
        connection: psycopg2 connection object
    """
    try:
        # Establish connection
        connection = psycopg2.connect(
            host=host,
            database=database,
            user=user,
            password=password,
            port=port
        )
        print("Successfully connected to PostgreSQL database!")
        return connection
    except psycopg2.Error as e:
        print(f"Error connecting to PostgreSQL: {e}")
        sys.exit(1)


def execute_query(connection, query):
    """
    Execute a SQL query
    
    Args:
        connection: psycopg2 connection object
        query (str): SQL query to execute
    
    Returns:
        list: Query results
    """
    try:
        cursor = connection.cursor()
        cursor.execute(query)
        results = cursor.fetchall()
        cursor.close()
        return results
    except psycopg2.Error as e:
        print(f"Error executing query: {e}")
        return None


def main():
    # Database connection parameters
    # These should be updated with actual database credentials
    DB_CONFIG = {
        'host': 'localhost',      # Replace with your PostgreSQL host
        'database': 'mydb',       # Replace with your database name
        'user': 'myuser',         # Replace with your username
        'password': 'mypassword', # Replace with your password
        'port': 5432              # Default PostgreSQL port
    }
    
    print("Attempting to connect to PostgreSQL...")
    
    # Connect to PostgreSQL
    conn = connect_to_postgresql(**DB_CONFIG)
    
    # Example: Execute a simple query
    results = execute_query(conn, "SELECT version();")
    if results:
        print("PostgreSQL version:")
        for row in results:
            print(row[0])
    
    # Close the connection
    if conn:
        conn.close()
        print("PostgreSQL connection closed.")


if __name__ == "__main__":
    main()