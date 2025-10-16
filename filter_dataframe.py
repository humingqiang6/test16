import pandas as pd
import random
import string
import os

def create_sample_data():
    """Create a sample DataFrame with some data"""
    data = {
        'Name': ['Alice', 'Bob', 'Charlie', 'David', 'Eve', 'Frank', 'Grace', 'Henry'],
        'Age': [25, 30, 35, 28, 22, 45, 33, 29],
        'City': ['New York', 'London', 'Paris', 'Tokyo', 'Sydney', 'Berlin', 'Madrid', 'Rome'],
        'Salary': [50000, 60000, 70000, 55000, 45000, 80000, 65000, 58000]
    }
    df = pd.DataFrame(data)
    return df

def filter_dataframe(df):
    """Filter the DataFrame based on a condition (Age > 28)"""
    filtered_df = df[df['Age'] > 28]
    return filtered_df

def generate_random_filename(extension='.py'):
    """Generate a random filename with the given extension"""
    random_string = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10))
    return f"filtered_data_{random_string}{extension}"

def main():
    # Create sample data
    original_df = create_sample_data()
    print("Original DataFrame:")
    print(original_df)
    print("\nFiltering for people with Age > 28...")
    
    # Filter the DataFrame
    filtered_df = filter_dataframe(original_df)
    print("\nFiltered DataFrame:")
    print(filtered_df)
    
    # Generate a random filename
    random_filename = generate_random_filename()
    print(f"\nSaving filtered DataFrame to: {random_filename}")
    
    # Save the filtered DataFrame to the randomly named .py file
    with open(random_filename, 'w') as f:
        f.write("# Filtered DataFrame saved to this file\n")
        f.write("import pandas as pd\n\n")
        f.write("# The filtered DataFrame as a dictionary\n")
        f.write(f"filtered_data = {filtered_df.to_dict('records')}\n\n")
        f.write("# Convert to DataFrame\n")
        f.write("df = pd.DataFrame(filtered_data)\n")
        f.write("print('Filtered DataFrame:')\n")
        f.write("print(df)\n")
    
    print(f"\nSuccessfully saved the filtered DataFrame to {random_filename}")

if __name__ == "__main__":
    main()