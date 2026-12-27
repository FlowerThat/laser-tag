; Установщик "Лазер Таг" для Windows: makensis -DSRC=папка_с_игрой -DOUT=файл.exe -DICO=значок.ico setup.nsi
Unicode true
!include MUI2.nsh
!define KEY "Software\Microsoft\Windows\CurrentVersion\Uninstall\LaserTag"
Name "Лазер Таг"
OutFile "${OUT}"
SetCompressor /SOLID lzma
RequestExecutionLevel user        ; права администратора не нужны
InstallDir "$LOCALAPPDATA\Programs\LaserTag"
BrandingText "Лазер Таг"
!define MUI_ICON "${ICO}"
!define MUI_UNICON "${ICO}"
!define MUI_WELCOMEPAGE_TITLE "Лазер Таг"
!define MUI_WELCOMEPAGE_TEXT "Сейчас игра установится на твой компьютер.$\r$\n$\r$\nНа рабочем столе появится ярлык «Лазер Таг».$\r$\n$\r$\nНажми «Установить»."
!insertmacro MUI_PAGE_WELCOME
!insertmacro MUI_PAGE_INSTFILES
!define MUI_FINISHPAGE_TITLE "Готово!"
!define MUI_FINISHPAGE_TEXT "Игра установлена. Ярлык «Лазер Таг» лежит на рабочем столе."
!define MUI_FINISHPAGE_RUN "$INSTDIR\LaserTag.exe"
!define MUI_FINISHPAGE_RUN_TEXT "Запустить игру"
!insertmacro MUI_PAGE_FINISH
!insertmacro MUI_UNPAGE_CONFIRM
!insertmacro MUI_UNPAGE_INSTFILES
!insertmacro MUI_LANGUAGE "Russian"
Section
  SetOutPath "$INSTDIR"
  File /r "${SRC}/*"
  File "/oname=LaserTag.ico" "${ICO}"
  WriteUninstaller "$INSTDIR\Uninstall.exe"
  CreateShortcut "$DESKTOP\Лазер Таг.lnk" "$INSTDIR\LaserTag.exe" "" "$INSTDIR\LaserTag.ico"
  CreateShortcut "$SMPROGRAMS\Лазер Таг.lnk" "$INSTDIR\LaserTag.exe" "" "$INSTDIR\LaserTag.ico"
  WriteRegStr HKCU "${KEY}" "DisplayName" "Лазер Таг"
  WriteRegStr HKCU "${KEY}" "DisplayIcon" "$INSTDIR\LaserTag.ico"
  WriteRegStr HKCU "${KEY}" "DisplayVersion" "12"
  WriteRegStr HKCU "${KEY}" "UninstallString" '"$INSTDIR\Uninstall.exe"'
SectionEnd
Section Uninstall
  Delete "$DESKTOP\Лазер Таг.lnk"
  Delete "$SMPROGRAMS\Лазер Таг.lnk"
  RMDir /r "$LOCALAPPDATA\Programs\LaserTag"
  DeleteRegKey HKCU "${KEY}"
SectionEnd
