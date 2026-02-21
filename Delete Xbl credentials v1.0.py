# Script to delete Windows credentials that start with "Xbl"
# Requires the pywin32 library, which can be installed with: pip install pywin32 and Python installed on the system.
import sys

try:
    import win32cred
except ImportError:
    # Check if we are running in a test environment where win32cred is mocked
    if 'win32cred' not in sys.modules:
         print("Error: pywin32 library not found. Please install it using 'pip install pywin32'.")
         sys.exit(1)

def main():
    try:
        creds = win32cred.CredEnumerate(None, 0)
    except Exception as e:
        print(f"Error enumerating credentials: {e}")
        return

    deleted_count = 0
    failed_count = 0

    for cred in creds:
        target_name = cred.get('TargetName')
        if target_name and target_name.startswith("Xbl"):
            print(f"Deleting: {target_name}")
            try:
                win32cred.CredDelete(target_name, cred['Type'], 0)
                deleted_count += 1
            except Exception as e:
                print(f"Failed to delete {target_name}: {e}")
                failed_count += 1

    print("-" * 30)
    print(f"Process completed.")
    print(f"Deleted: {deleted_count}")
    print(f"Failed: {failed_count}")

if __name__ == "__main__":
    main()
