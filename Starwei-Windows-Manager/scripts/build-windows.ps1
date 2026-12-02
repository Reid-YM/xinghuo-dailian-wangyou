$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
$project=Join-Path $root 'src\Starwei.WindowsManager\Starwei.WindowsManager.csproj'
$publish=Join-Path $root 'publish\win-x64'
New-Item -ItemType Directory -Force $publish | Out-Null
dotnet publish $project -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:IncludeNativeLibrariesForSelfExtract=true -p:EnableCompressionInSingleFile=true -o $publish
if($LASTEXITCODE -ne 0){throw 'dotnet publish failed'}
$iscc=Get-Command ISCC.exe -ErrorAction SilentlyContinue
if(-not $iscc){$candidate='C:\Program Files (x86)\Inno Setup 6\ISCC.exe';if(Test-Path $candidate){$iscc=@{Source=$candidate}}}
if(-not $iscc){throw 'Inno Setup 6 compiler not found'}
& $iscc.Source (Join-Path $root 'installer\Starwei-Windows-Manager.iss')
if($LASTEXITCODE -ne 0){throw 'Inno Setup compile failed'}
