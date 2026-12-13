; BTSpeakerManager installer (Inno Setup 6). Build the exe first, then: ISCC installer.iss -> dist\BTSpeakerManagerSetup.exe
#define AppVersion "1.0.0"

[Setup]
AppId={{B2255930-B2A4-4812-BCF3-401967FB7D08}
AppName=BTSpeakerManager
AppVersion={#AppVersion}
AppPublisher=VARO Industries
AppPublisherURL=https://varo.industries/apps
AppSupportURL=https://varo.industries/tools/btspeakermanager
DefaultDirName={localappdata}\Programs\BTSpeakerManager
DefaultGroupName=BTSpeakerManager
DisableProgramGroupPage=yes
; Per-user install: no UAC prompt, and the install dir stays writable for the app.
PrivilegesRequired=lowest
OutputDir=dist
OutputBaseFilename=BTSpeakerManagerSetup
; No app .ico in this repo, so Setup uses the Inno default icon.
UninstallDisplayIcon={app}\BTSpeakerManager.exe
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
CloseApplications=force

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
Source: "dist\BTSpeakerManager.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\BTSpeakerManager"; Filename: "{app}\BTSpeakerManager.exe"
Name: "{autodesktop}\BTSpeakerManager"; Filename: "{app}\BTSpeakerManager.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\BTSpeakerManager.exe"; Description: "{cm:LaunchProgram,BTSpeakerManager}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/F /IM BTSpeakerManager.exe"; Flags: runhidden; RunOnceId: "KillBTSpeakerManager.exe"

[Registry]
; Remove the run-on-startup entry the app may have written.
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueName: "BTSpeakerManager"; Flags: dontcreatekey uninsdeletevalue

#include "branding\varo-branding.iss"
