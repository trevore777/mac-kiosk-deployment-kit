display dialog "Teacher exit: Chrome kiosk will close." buttons {"Cancel", "Exit"} default button "Exit" with hidden answer
if text returned of result is equal to "1234" then
    do shell script "/usr/bin/pkill -f 'Google Chrome.*--classroom-kiosk'"
else
    display dialog "Incorrect code." buttons {"OK"} default button 1 with icon stop
end if
