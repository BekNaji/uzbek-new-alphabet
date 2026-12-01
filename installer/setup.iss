; Inno Setup script. Build: ISCC.exe /DAppVersion=1.0.0 installer\setup.iss
; Expects the compiled app at dist\uzbek-new-alphabet.exe.

#ifndef AppVersion
  #define AppVersion "0.0.0"
#endif
#define AppName "Uzbek New Alphabet"
#define AppExe "uzbek-new-alphabet.exe"

[Setup]
AppId={{D82E2E67-693A-4BCD-984A-84725E18EC5B}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher=BekNaji
AppPublisherURL=https://github.com/BekNaji/uzbek-new-alphabet
DefaultDirName={autopf}\{#AppName}
DefaultGroupName={#AppName}
DisableProgramGroupPage=yes
; Per-user install: no admin rights or UAC prompt needed.
PrivilegesRequired=lowest
OutputDir=..\dist
OutputBaseFilename=uzbek-new-alphabet-setup
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\{#AppExe}
UninstallDisplayName={#AppName}

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Files]
Source: "..\dist\{#AppExe}"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{autoprograms}\{#AppName}"; Filename: "{app}\{#AppExe}"
Name: "{userstartup}\{#AppName}"; Filename: "{app}\{#AppExe}"; Parameters: "/autostart"

[InstallDelete]
; Remove the self-installed copy left by releases v1.1.0 - v1.4.0.
Type: files; Name: "{userstartup}\uzbek-new-alphabet.lnk"
Type: filesandordirs; Name: "{localappdata}\uzbek-new-alphabet"

[Run]
Filename: "{app}\{#AppExe}"; Description: "{cm:LaunchProgram,{#AppName}}"; Flags: nowait postinstall skipifsilent

[UninstallRun]
Filename: "{sys}\taskkill.exe"; Parameters: "/f /im {#AppExe}"; Flags: runhidden; RunOnceId: "StopApp"

[Code]
// Stop a running copy so its exe can be replaced.
function PrepareToInstall(var NeedsRestart: Boolean): String;
var
  ResultCode: Integer;
begin
  Exec(ExpandConstant('{sys}\taskkill.exe'), '/f /im {#AppExe}', '', SW_HIDE, ewWaitUntilTerminated, ResultCode);
  Sleep(500);
  Result := '';
end;
