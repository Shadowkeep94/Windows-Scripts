import unittest
import sys
import os
import importlib.util
from unittest.mock import MagicMock, patch

class TestDeleteXblCredentials(unittest.TestCase):

    def setUp(self):
        # Create a mock for win32cred
        self.mock_win32cred = MagicMock()
        # Patch sys.modules to inject our mock
        self.modules_patcher = patch.dict(sys.modules, {'win32cred': self.mock_win32cred})
        self.modules_patcher.start()

        # Define file path
        self.file_path = "Delete Xbl credentials v1.0.py"

        # Load the module dynamically
        spec = importlib.util.spec_from_file_location("delete_xbl_mod", self.file_path)
        self.module = importlib.util.module_from_spec(spec)
        # Execute the module to define functions and variables
        spec.loader.exec_module(self.module)

    def tearDown(self):
        self.modules_patcher.stop()

    def test_delete_xbl_credentials(self):
        # Mock CredEnumerate to return a mix of Xbl and other credentials
        # It must return a list of dicts as per our refactor expectations
        self.mock_win32cred.CredEnumerate.return_value = [
            {'TargetName': 'XblAuth:123', 'Type': 1},
            {'TargetName': 'MicrosoftAccount:user=test', 'Type': 2},
            {'TargetName': 'XblGameSave:456', 'Type': 1},
            {'TargetName': 'Chrome:https://google.com', 'Type': 3}
        ]

        # Run the main function
        self.module.main()

        # Verify CredEnumerate was called
        self.mock_win32cred.CredEnumerate.assert_called_once_with(None, 0)

        # Verify CredDelete calls
        # Should be called for XblAuth:123 and XblGameSave:456
        self.mock_win32cred.CredDelete.assert_any_call('XblAuth:123', 1, 0)
        self.mock_win32cred.CredDelete.assert_any_call('XblGameSave:456', 1, 0)

        # Verify call count (should be exactly 2)
        self.assertEqual(self.mock_win32cred.CredDelete.call_count, 2)

    def test_delete_xbl_credentials_exception(self):
        # Mock CredEnumerate
        self.mock_win32cred.CredEnumerate.return_value = [
            {'TargetName': 'XblAuth:123', 'Type': 1}
        ]

        # Mock CredDelete to raise an exception
        self.mock_win32cred.CredDelete.side_effect = Exception("Test Exception")

        # Run main - should handle the exception and not crash
        try:
            self.module.main()
        except Exception as e:
            self.fail(f"main() raised Exception unexpectedly: {e}")

        # Verify CredDelete was attempted
        self.mock_win32cred.CredDelete.assert_called_once_with('XblAuth:123', 1, 0)

if __name__ == '__main__':
    unittest.main()
