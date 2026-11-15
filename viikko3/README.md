Week 3 assignment report

Printed report is on my website available at: http://193.166.25.81/viikko3/
Bash script generates HTML report where is when report is generated, server uptime, root filesystem disk usage, disk
space status, total ram and available ram. Disk usage status is tested with 50%, 80% and 90% and when disk usage
status is under 80% it shows OK.

Report is updated automatically every minute and i used cron for that. When server is rebooted it continues automatic
update and this is tested manually.

3 commands what is used:
- uptime: shows how long server has been running.
- df -h /: displays disk space usage in readable format.
- df -P / | awk 'NR==2 {gsub("%","",$5); print $5}': pipe sends output to awk.

I had problems with data showing up correctly in page. I solved problem with manual testing by changing littlebit
,and then tested again. 

i learned how to use github better.


