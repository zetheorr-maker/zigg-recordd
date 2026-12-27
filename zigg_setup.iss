; Zigg Record - instalador con asistente en español (Inno Setup 6)
; Lo compila build_windows.bat a partir de dist\Zigg\.

#define MyAppName "Zigg Record"
#define MyAppVersion "1.1.0"
#define MyAppPublisher "Zigg"
#define MyAppExeName "Zigg.exe"

[Setup]
; Mismo AppId que Victus: al instalar, actualiza la versión antigua en vez de duplicarla.
AppId={{6B1E3C52-8F7A-4D2B-9C1E-5A7D2F4B8E31}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppPublisher={#MyAppPublisher}
DefaultDirName={autopf}\Zigg Record
DefaultGroupName={#MyAppName}
DisableProgramGroupPage=yes
OutputDir=Output
OutputBaseFilename=ZiggRecord-Setup
Compression=lzma2/max
SolidCompression=yes
WizardStyle=modern
PrivilegesRequired=lowest
UninstallDisplayName={#MyAppName}
UninstallDisplayIcon={app}\{#MyAppExeName}
SetupMutex=ZiggRecordSetupMutex

[Languages]
Name: "spanish"; MessagesFile: "compiler:Languages\Spanish.isl"

[Tasks]
Name: "desktopicon"; Description: "Crear un acceso directo en el escritorio"; GroupDescription: "Accesos directos:"; Flags: unchecked
Name: "startwithwindows"; Description: "Iniciar Zigg Record con Windows"; GroupDescription: "Opciones:"; Flags: unchecked

[Files]
Source: "dist\Zigg\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{group}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
Name: "{group}\Desinstalar {#MyAppName}"; Filename: "{uninstallexe}"
Name: "{autodesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Registry]
Root: HKCU; Subkey: "Software\Microsoft\Windows\CurrentVersion\Run"; ValueType: string; ValueName: "ZiggRecord"; ValueData: """{app}\{#MyAppExeName}"""; Flags: uninsdeletevalue; Tasks: startwithwindows

[Run]
Filename: "{app}\{#MyAppExeName}"; Description: "Abrir {#MyAppName} ahora"; Flags: nowait postinstall skipifsilent

[Code]
procedure CurStepChanged(CurStep: TSetupStep);
begin
  if (CurStep = ssPostInstall) and DirExists(ExpandConstant('{userappdata}\Victus Record')) then
    MsgBox('Al abrir Zigg se copiará tu configuración de Victus Record. ' +
           'Tus grabaciones antiguas siguen en su carpeta y Zigg también las reconoce.',
           mbInformation, MB_OK);
end;
