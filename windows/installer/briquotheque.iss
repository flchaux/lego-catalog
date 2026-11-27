; Installateur Windows de Briquothèque (Inno Setup 6).
; Compilé par le workflow GitHub :
;   ISCC.exe /DAppVersion=1.2.3 /DSourceDir=<dossier Release> /DOutputDir=<sortie> /DOutputName=<nom> briquotheque.iss
; Installation pour l'utilisateur courant, sans droits d'administrateur.
; Les données (collection, photos) sont dans %APPDATA%\fr.chaux\Briquotheque
; et ne sont jamais supprimées par la désinstallation.

#ifndef AppVersion
  #define AppVersion "1.0.0"
#endif
#ifndef SourceDir
  #define SourceDir "..\..\build\windows\x64\runner\Release"
#endif
#ifndef OutputDir
  #define OutputDir "..\..\dist"
#endif
#ifndef OutputName
  #define OutputName "briquotheque-setup"
#endif

[Setup]
AppId={{8F3B2C71-5D4E-4A9B-9C1D-2E7F6A5B4C3D}
AppName=Briquothèque
AppVersion={#AppVersion}
AppVerName=Briquothèque {#AppVersion}
AppPublisher=Briquothèque
VersionInfoVersion={#AppVersion}
DefaultDirName={localappdata}\Programs\Briquotheque
DefaultGroupName=Briquothèque
DisableProgramGroupPage=yes
DisableDirPage=auto
PrivilegesRequired=lowest
OutputDir={#OutputDir}
OutputBaseFilename={#OutputName}
SetupIconFile=..\runner\resources\app_icon.ico
UninstallDisplayIcon={app}\briquotheque.exe
UninstallDisplayName=Briquothèque
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
CloseApplications=yes

[Languages]
Name: "french"; MessagesFile: "compiler:Languages\French.isl"

[Tasks]
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"

[Files]
Source: "{#SourceDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs

[Icons]
Name: "{autoprograms}\Briquothèque"; Filename: "{app}\briquotheque.exe"
Name: "{autodesktop}\Briquothèque"; Filename: "{app}\briquotheque.exe"; Tasks: desktopicon

[Run]
Filename: "{app}\briquotheque.exe"; Description: "{cm:LaunchProgram,Briquothèque}"; Flags: nowait postinstall skipifsilent
