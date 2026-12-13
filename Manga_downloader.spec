from pathlib import Path

from PyInstaller.utils.win32.versioninfo import (
    FixedFileInfo, StringFileInfo, StringStruct, StringTable,
    VarFileInfo, VarStruct, VSVersionInfo,
)

version = Path(SPECPATH, "VERSION").read_text(encoding="ascii").strip()
parts = (*map(int, version.split(".")), 0)
name = f"Manga_downloader-{version}"
metadata = VSVersionInfo(
    ffi=FixedFileInfo(filevers=parts, prodvers=parts),
    kids=[
        StringFileInfo([StringTable("040904B0", [
            StringStruct("FileDescription", "Manga Downloader"),
            StringStruct("ProductName", "Manga Downloader"),
            StringStruct("OriginalFilename", name + ".exe"),
            StringStruct("FileVersion", version),
            StringStruct("ProductVersion", version),
        ])]),
        VarFileInfo([VarStruct("Translation", [1033, 1200])]),
    ],
)

analysis = Analysis(
    ["main.py"],
    # Selenium loads webdriver.Chrome through module-level __getattr__.
    hiddenimports=["selenium.webdriver.chrome.webdriver"],
    # Only the standalone img2pdf GUI needs Tk.
    excludes=["tkinter"],
)
# The Selenium hook collects managers for all platforms. Only Windows uses .exe.
datas = [entry for entry in analysis.datas if Path(entry[0]).name != "selenium-manager"]
exe = EXE(
    PYZ(analysis.pure),
    analysis.scripts,
    analysis.binaries,
    datas,
    name=name,
    version=metadata,
    console=True,
    upx=False,
)
