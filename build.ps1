$ErrorActionPreference = 'Stop'

function Invoke-BuildPython {
    & $python -B @args
    if ($LASTEXITCODE -ne 0) { throw "Python failed with exit code $LASTEXITCODE" }
}

Push-Location $PSScriptRoot
try {
    $version = (Get-Content -Raw VERSION).Trim()
    if ($version -notmatch '^(0|[1-9][0-9]{0,4})(\.(0|[1-9][0-9]{0,4})){2}$' -or
        ($version.Split('.') | Where-Object { [int]$_ -gt 65535 })) {
        throw 'Invalid VERSION. Expected MAJOR.MINOR.PATCH with components up to 65535.'
    }
    if ($env:GITHUB_REF_TYPE -eq 'tag' -and $env:GITHUB_REF_NAME -cne "v$version") {
        throw "Expected tag v$version"
    }

    $checkPython = "import sys; sys.exit(0 if sys.version_info[:3] == (3, 10, 6) and sys.maxsize > 2**32 else 'Python 3.10.6 x64 required')"
    $venv = '.venv-build'
    if (!(Test-Path "$venv\Scripts\python.exe")) {
        $python = 'python'
        Invoke-BuildPython -I -c $checkPython
        Invoke-BuildPython -I -m venv $venv
    }
    $python = "$venv\Scripts\python.exe"
    Invoke-BuildPython -I -c $checkPython
    Invoke-BuildPython -I -m pip install --disable-pip-version-check --only-binary=:all: -r requirements-build.txt
    Invoke-BuildPython -I -m pip check

    Invoke-BuildPython -E -s -m unittest discover
    if ((Test-Path tests -PathType Container) -and !(Test-Path tests\__init__.py)) {
        Invoke-BuildPython -E -s -m unittest discover -s tests
    }

    Invoke-BuildPython -I -m PyInstaller --clean --noconfirm --distpath build\output Manga_downloader.spec
    $file = "Manga_downloader-$version.exe"
    $info = (Get-Item "build\output\$file").VersionInfo
    if ($info.FileVersion -ne $version -or $info.ProductVersion -ne $version) {
        throw 'Invalid EXE version'
    }
    New-Item -ItemType Directory -Force dist | Out-Null
    Invoke-BuildPython -I -c 'import os, sys; os.replace(*sys.argv[1:])' "build\output\$file" "dist\$file"
    Write-Host "Built dist\$file"
}
finally {
    Pop-Location
}
