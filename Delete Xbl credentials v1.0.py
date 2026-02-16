# Script to delete Windows credentials that start with "Xbl"
# Requires the pywin32 library, which can be installed with: pip install pywin32 and Python installed on the system.
import win32cred

creds = win32cred.CredEnumerate(None, 0)
for cred in creds:
    if cred['TargetName'].startswith("Xbl"):
        print(f"Deleting: {cred['TargetName']}")
        win32cred.CredDelete(cred['TargetName'], cred['Type'], 0)

print("Process completed.")