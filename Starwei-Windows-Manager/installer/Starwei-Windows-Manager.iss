#define AppName "星维 Windows 管家"
#define AppVersion "1.0.0"
#define AppPublisher "星维网络服务工作室"
#define AppExeName "Starwei.WindowsManager.exe"
[Setup]
AppId={{B67A21D8-CC2F-4B6E-A1A2-7D2D6A1F10A8}
AppName={#AppName}
AppVersion={#AppVersion}
AppPublisher={#AppPublisher}
DefaultDirName={autopf}\Starwei\WindowsManager
DefaultGroupName={#AppName}
OutputDir=..\dist\installer
OutputBaseFilename=Starwei-Windows-Manager-Setup-v{#AppVersion}
ArchitecturesInstallIn64BitMode=x64
PrivilegesRequired=admin
Compression=lzma2
SolidCompression=yes
WizardStyle=modern
UninstallDisplayIcon={app}\{#AppExeName}
DisableProgramGroupPage=yes
[Languages]
Name: "chinesesimp"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"
[Tasks]
Name: "desktopicon"; Description: "创建桌面快捷方式"; GroupDescription: "附加任务："; Flags: unchecked
[Files]
Source: "..\publish\win-x64\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
[Icons]
Name: "{group}\{#AppName}"; Filename: "{app}\{#AppExeName}"
Name: "{autodesktop}\{#AppName}"; Filename: "{app}\{#AppExeName}"; Tasks: desktopicon
[Run]
Filename: "{app}\{#AppExeName}"; Description: "启动星维 Windows 管家"; Flags: postinstall nowait skipifsilent