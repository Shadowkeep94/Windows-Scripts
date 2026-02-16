# Windows Scripts

A collection of useful Windows system scripts and Event Viewer configurations for system maintenance, troubleshooting, and credential management.

## 📋 Contents

### System Maintenance & Diagnostics
- **Windows Maintenance v1.0.bat** - Batch script for Windows system maintenance tasks
- **CHKDSK Event Viewer.xml** - Event Viewer filter for CHKDSK (disk check) events
- **Hardware Errors Event Viewer.xml** - Event Viewer filter for hardware error monitoring

### System Stability & Logging
- **Application Error Event Viewer.xml** - Event Viewer filter for application error events
- **BSOD Event Viewer.xml** - Event Viewer filter for Blue Screen of Death (BSOD) error tracking
- **Unexpected clousure Event Viewer.xml** - Event Viewer filter for unexpected closure/shutdown events

### Credential Management
- **Delete Xbl credentials v1.0.py** - Python script for removing Xbox Live (XBL) credentials

## 🚀 Usage

### Event Viewer Filters
Event Viewer XML files can be imported into Windows Event Viewer to create custom views for monitoring specific system events:

1. Open **Event Viewer** (eventvwr.msc)
2. Right-click on **Custom Views** in the left panel
3. Select **Create Custom View**
4. Go to the **XML** tab
5. Check **Edit query manually**
6. Copy and paste the contents of the desired XML file
7. Click **OK** and name your view

### Batch Script
Run the Windows Maintenance script from Command Prompt or PowerShell:
```cmd
Windows Maintenance v1.0.bat
