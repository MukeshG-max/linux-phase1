# Linux Commands Cheat Sheet — Phase 1

## File System
ls              # list files
ls -la          # list with hidden files + permissions
pwd             # print current directory
cd foldername   # go into folder
cd ..           # go back one level
mkdir myfolder  # create folder
rm file.txt     # delete file
rm -rf folder   # delete folder (be careful!)
cp file1 file2  # copy file
mv file1 file2  # move or rename file

## File Viewing
cat file.txt        # print file content
head -n 5 file.txt  # first 5 lines
tail -n 5 file.txt  # last 5 lines
less file.txt       # scroll through file (q to quit)
grep "word" file    # search for word in file
grep -r "word" .    # search in all files in folder

## Permissions
chmod 755 file      # rwx for owner, rx for others
chmod +x script.sh  # make script executable
chown user file     # change file owner
ls -l               # see permissions

## Users
whoami              # current user
sudo command        # run as admin
su username         # switch user
adduser username    # create new user

## Processes
ps aux              # all running processes
top                 # live process monitor
kill 1234           # kill process by PID
killall nginx       # kill by name
htop                # better top (install first)

## System Info
df -h               # disk usage
free -h             # memory usage
uname -a            # OS info
uptime              # how long system running

## Services
systemctl start nginx    # start service
systemctl stop nginx     # stop service
systemctl status nginx   # check status
systemctl enable nginx   # start on boot

## Networking
ping google.com          # test connection
curl https://google.com  # fetch URL
wget https://url/file    # download file
netstat -tulnp           # open ports
ss -tulnp                # same, modern version
ifconfig / ip addr       # see your IP

## SSH
ssh-keygen               # generate key pair
ssh user@192.168.1.1     # connect to server
scp file user@ip:~/      # copy file to server

## Text Processing
grep "error" app.log         # find errors in log
cat file | grep "word"        # pipe: filter output
sed 's/old/new/g' file.txt   # replace text
awk '{print $1}' file.txt    # print first column
sort file.txt                 # sort lines
wc -l file.txt               # count lines

## Vim
vim file.txt    # open file
i               # insert mode (start typing)
Esc             # back to normal mode
:w              # save
:q              # quit
:wq             # save and quit
:q!             # quit without saving

## Bash Scripting
#!/bin/bash           # first line of every script
chmod +x script.sh    # make it runnable
./script.sh           # run it
$1 $2                 # arguments passed in
VAR="hello"           # variable
echo $VAR             # print variable
if [ $VAR == "hi" ]   # if condition
for i in 1 2 3        # for loop
