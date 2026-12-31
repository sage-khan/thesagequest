# My notes from Rahim's class

Part of [Learn Linux with Rahim Ali](../README.md).

I kept these notes while Rahim Ali taught us Linux in Karachi, from December 2021 to March 2022, typing on the lab computer while he
talked and pasting in the commands as he gave them. They are in the order he taught, and they include the days that were not
filmed, such as the network bridge for virtual machines, Ansible, building from source and the DBML exercise. The lessons of this
course grew out of them.

To make them useful to you I did three things. Every address, password, user name and machine name of our lab is replaced by a
placeholder that you set yourself, written in capitals such as `REMOTE_USER`, `REMOTE_HOST` and `YOUR_PASSWORD`. Where I had pasted a
paragraph from a web page, I wrote the point again in my own words. And where my notes were wrong, because I misheard something,
because I typed too fast or because things have changed since 2022, a paragraph set in from the margin, as a quotation, puts it right.

The placeholders, set once in your terminal if you like:

```bash
REMOTE_USER=student2          # a second user, on your own machine or on a second practice machine
REMOTE_HOST=localhost         # or the address of your second practice machine
```

## Users, and who is logged in

```bash
lslogins
```

`lslogins` lists every account on the system, with its number, and shows which ones are logged in. Every service runs as some
user, either your own or one made just for it. Number 0 is always root, and root is there from the moment the system starts.

> My notes said no system has more than 65,000 users. That was the old 16-bit limit. User numbers are 32-bit now, so the
> limit is about four billion, and a directory service such as LDAP is used when many machines share accounts, not because of a limit.
> On Ubuntu, numbers 1 to 999 are for system accounts and the first person you create gets 1000.

## Disks are block devices

```bash
lsblk
```

A device file can be a block device or a character device. Disks and other storage are read and written in blocks, and their names
start with a `b` in `ls -l /dev`, such as `sda`. Serial ports, terminals and the like are character devices and start with a `c`.

## Everything is a text file, so learn an editor

Windows keeps its settings in one central database, the registry. Linux keeps them in files, almost all of them plain text, and that
is why a good text editor is worth learning first. Rahim showed us nano, vim, gedit on GNOME and Kate on KDE, and pointed out that
VS Code is built on the open-source Code - OSS. Kate shows the encoding of a file at the bottom of its window, which is worth a look.

```bash
cd /proc
ls
nano /proc/cpuinfo
```

The numbered folders in `/proc` are the running processes, one folder for each. They are not on the disk at all; the kernel makes
them up while it runs, and they are gone when the machine is switched off. Hence the investigator's rule that Rahim repeated
many times, which is not to switch off a machine you are investigating before you have collected what is in memory.

`/var` holds logs, caches and other files that change while the system runs.

> My notes said that if you delete `/var` it is made again on reboot. It is not; deleting it breaks the system. And `tmpfs`,
> the file system that lives in memory, is mounted on folders such as `/run` and `/dev/shm`. `/var` itself is on the disk; only
> `/var/run` and `/var/lock` are links into `/run`, which is why what they hold is gone after a restart.

In editors and in manuals `^` stands for the Ctrl key, so `^X` in nano means Ctrl+X.

`man` is for commands, so `man cpuinfo` finds nothing. The file `/proc/cpuinfo` is described in `man 5 proc`.

## vi, and how to get out of it

```bash
vi /proc/cpuinfo
```

vi opens a file in its command mode, where the keys are commands, not text. Press `i` to go into insert mode and type; press Escape
to go back to command mode. In command mode `:q` quits, `:wq` writes the file and then quits, and `:q!` quits without saving. If vi
answers "no previous regular expression", you typed a `/` or a command in the wrong mode; press Escape and try again.

> In vi, `:qw` is not a shortcut for anything useful, and `:x` does the same as `:wq`. gvim is vim in its own window.

`touch` makes an empty file, never a folder.

## Making, copying, moving and removing

```bash
mkdir R
cp -r ~/R ~/F           # copy the folder R and everything in it to a new folder F
mv ~/R.txt ~/F.txt      # move, which is also how you rename
rm ~/R.txt
rm -r ~/Documents/old   # a folder and everything in it
```

> My notes said there is no command for renaming. `mv` is the usual way, and there is also a `rename` command for many files
> at once. And `rm *.*` removes only the names that contain a dot, not everything in the folder.

Every file type has a signature in its first bytes, its magic number, whatever its name says. `file` reads it:

```bash
file /bin/ls /etc/passwd
```

## Help, and what kind of command it is

```bash
info ls
type ls pwd uname
which ls lscpu
whatis pwd
help cd
ls --help
```

`info` is another set of manuals and is read like `man`. A command can be a program on disk, an alias, a function or a builtin of
the shell itself. `type` tells you which, `which` tells you where a program is. Builtins such as `cd` have no file of their own,
so `help cd` or `cd --help` explains them.

## The file of users

```bash
cat /etc/passwd
less /etc/passwd
```

Each line has seven fields, namely user name, `x`, user number, group number, comment, home folder and login shell. The `x` means the
password hash is kept in `/etc/shadow`, which only root may read. The prompt `username@hostname:folder $` tells you the same things
about yourself.

> My notes said the hash is MD5 by default. Ubuntu uses yescrypt now; its hashes in `/etc/shadow` begin with `$y$`.

The user name is what identifies you to people; the number is what the system uses, and it can be changed:

```bash
sudo usermod -u 2000 REMOTE_USER
```

You cannot change the number of a user who is logged in and running processes.

`/etc/skel` is the skeleton folder. Everything in it is copied into the home folder of each new user, so a folder you add there
appears for every user made after that.

```bash
sudo mkdir /etc/skel/Projects
cat /etc/default/useradd
```

`/etc/default/` holds default settings for many tools. In 2022 we changed `SHELL=/bin/sh` to `SHELL=/bin/bash` in
`/etc/default/useradd`, so that new users got Bash.

```bash
echo $SHELL
```

`$SHELL` is an environment variable. They work in small letters too, but they are written in capitals by custom, so that others can
read your scripts.

```bash
sudo useradd d1
sudo userdel d1
sudo userdel -r d1     # also removes the home folder
```

## Groups and owners

A group is a set of users who share the same rights and rules. Group passwords, rarely used, are in `/etc/gshadow`.

```bash
cat /etc/group
sudo groupadd cybersecurity
tail -n 1 /etc/group               # -n 1, only the last line
sudo useradd -m REMOTE_USER
sudo usermod -aG cybersecurity REMOTE_USER
```

`-aG` appends the group; without `-a` the user is taken out of every other extra group. A new user starts in a group of its own
name, and you add it to others yourself.

```bash
cd ~
ls -l
ls -lh
```

A line of `ls -l` gives the type and rights (owner, group, everyone else), number of links, owner, group, size, date and time, name.

```bash
sudo chown REMOTE_USER:cybersecurity Videos
```

`chown` changes the owner and the group. Wrong owners are among the most common faults when an application is deployed.

## Rights in numbers

```bash
chmod 750 Videos
```

Each digit is read 4, write 2, execute 1, added up, and the three digits are for the owner, the group and everyone else, in that
order. So 7 is rwx, 6 rw-, 5 r-x, 4 r--, 3 -wx, 2 -w-, 1 --x and 0 nothing.

> I wrote that 3 means rx; it is write and execute. I also wrote that 741 and 761 are the best rights to set. They are not:
> execute without read is useless for a script, and write for the group is rarely what you want. Use 644 for files, 755 for folders
> and programs, and 600 or 700 for private ones, as lesson 2.8 explains. And the digits are not "executed" one after another; each
> simply belongs to one class of user.

## Output into files

```bash
ls -l > output.txt      # replaces what was in the file
ls -l >> output.txt     # adds to the end
```

You do not need to open a file to add to it.

Around this time the Log4j hole was in the news, and Rahim showed us what such an attack string looks like in a log, a
`${jndi:ldap://...}` lookup that made a vulnerable Java program fetch code from the attacker's server.

## Packages

`dpkg` installs and removes `.deb` files on Debian and Ubuntu; `apt` fetches packages and what they need from the repositories and
hands them to `dpkg`. Red Hat family systems use `.rpm` files with `dnf` (earlier `yum`), and Arch Linux uses `pacman`.

```bash
sudo apt search cmatrix
sudo apt install cmatrix
which cmatrix
sudo dpkg -i some-package.deb
```

> I wrote that Fedora uses rpm as its package manager. rpm is the package format and the low-level tool; the manager is
> `dnf`. A `.deb` is an archive, not a program you run. And `cmatrix` lands in `/usr/bin`, which `/bin` points to on Ubuntu.

## Variables, quotes and sums

```bash
X=100
echo $X
echo ${X}
echo "${X}function"      # 100function
echo $((2+2))            # 4
```

A variable is read with a `$` in front. Single quotes are strong and keep everything as typed; double quotes are weak and still
replace variables. Curly brackets mark where the name ends, which is why `"${X}function"` works and `"$Xfunction"` does not.

```bash
var='mustansar hussain tarrar'
echo ${var:5:7}          # nsar hu
```

`${var:start:length}` cuts a piece out of a string. Counting starts at 0 and the space counts too, so from position 5 seven
characters give `nsar hu`. Without a start it begins at 0.

`~/.bashrc` is read by every new interactive Bash; zsh and fish have their own files in your home folder.

```bash
cat ~/.bashrc
nano ~/.bashrc           # your own file, so no sudo
```

## Pipes and grep

`|` hands the output of the command on the left to the command on the right as its input. `grep` prints the lines that match a
pattern; the name comes from the old editor command `g/re/p`, which printed every line matching a regular expression.

```bash
ls -alS                  # long list, hidden files too, largest first
ls -Sr                   # smallest first
ls -lh                   # sizes in K, M and G
ls -lah | grep conf
```

## Lists of values

```bash
list=(1 2 3 4)
echo ${list[2]}          # 3, counting from 0
echo ${list[@]}          # all of them
echo $(( list[1] + list[2] + list[3] ))   # 9
```

> My notes wrote the list with curly brackets and said `echo ${list}` prints 1234. An array is made with round brackets,
> and `${list}` without an index gives only the first value, 1. And 2 + 3 + 4 is 9, not 6.

## Braces and eval

```bash
echo "Line "{1..10}
A=10
B=A
echo ${B}                # A
eval echo \$$B           # 10
```

Brace expansion writes out the whole range before the command runs, so a very large range fills your memory; Rahim joked that this is
how a bad script becomes a virus. `eval` reads the line twice, and that second reading turns the name stored in `B` into the value of
`A`.

## Reading input

```bash
read NAME
echo ${NAME}
readarray LINES          # type several lines, then Ctrl+D
echo ${LINES[0]}
echo ${LINES[@]}
```

`read` takes one line and ends when you press Enter. `readarray` takes lines until Ctrl+D, one line in each element, and keeps the
newline at the end of each one, which is why each value seems to have an extra empty line. `readarray -t` drops it.

## Testing conditions

```bash
[[ -e /var/log/auth.log ]] && echo there
```

Spaces inside the double brackets matter. `-e` asks whether a file exists, `-d` whether a folder exists, `-z` whether a string is
empty and `-n` whether it is not empty. `=` and `!=` compare strings, and `<` and `>` compare them in dictionary order. Numbers are
compared with `-lt`, `-le`, `-gt`, `-ge`, `-eq` and `-ne`, or inside `(( ))`.

```bash
B=photo.jpg
[[ $B = *.j?g ]] && echo picture
```

Inside `[[ ]]` the right side can be a pattern without quotes, with `*` for anything and `?` for one character.

> I had written that `-n` is true when the string is empty and that `>` means less than. `-n` is true when it is not empty,
> and `<` is less than.

```bash
if [[ condition ]]; then
  command
elif [[ other ]]; then
  command
else
  command
fi

case $choice in
  1) command; command ;;
  2|3|4) command ;;
  *) command ;;
esac

for v in 1 2 3; do echo $v; done
while [[ condition ]]; do command; done
until [[ condition ]]; do command; done
```

`while` runs as long as its condition is true; `until` runs as long as it is false, and stops when it becomes true. `break` leaves
a loop early.

```bash
myFunction() {
  local count=0
  for v in "$@"; do (( count++ )); done
  echo $count
}
```

Variables in a function are global unless you write `local`. `return` gives back only a number from 0 to 255, the exit status;
`echo` is how a function hands back text.

## Your own script, and why it would not run

```bash
cat > Shellscript <<'EOF'
#!/bin/bash
for I in {1..10}; do echo "$I:$RANDOM"; done
EOF
./Shellscript            # permission denied
chmod u+x Shellscript
./Shellscript
sudo cp Shellscript /usr/local/bin/
Shellscript              # found through $PATH
echo $PATH
```

A new file has no execute right, so it cannot be run until `chmod` gives it one. Once the copy in `/usr/local/bin` belonged to root,
my own `chmod` there failed with "operation not permitted"; only the owner or root can change the rights, so it needed `sudo chmod`.
`/usr/local/bin` is empty on a fresh system and is the place for your own programs, because it is already on `$PATH`.

```bash
sudo chmod u+x /usr/local/bin/Shellscript   # owner
sudo chmod g+x /usr/local/bin/Shellscript   # group
sudo chmod o+x /usr/local/bin/Shellscript   # others
sudo chmod 755 /usr/local/bin/Shellscript
```

Open a compiled program from `/usr/bin` in nano and you see mostly garbage, because it is machine code; only its messages are
readable. `/usr/bin/perl` scripts such as `cpan` are text. To turn machine code back into something readable you use a
disassembler such as Ghidra.

## Virtual machines and containers

KVM runs virtual machines with the help of the kernel and the processor, so they are fast, and that makes it good for malware
analysis too. Containers such as Docker share the kernel of the host and only keep processes apart, which suits server
applications. VirtualBox is a hypervisor that runs as a program on top of your system.

> My notes called VirtualBox a "file level" VM and containers "process level" VMs. A container is not a virtual machine at
> all, since it has no kernel of its own, and VirtualBox also uses the processor's virtualisation features. Lesson 4.1 compares them.

## What the hardware commands read

`lscpu`, `lsmem` and their friends are programs in `/usr/bin`, and what they print comes from `/proc` and `/sys`, which the kernel
fills while it runs.

Linux has no drivers in the Windows sense of a separate installer for each device. Most drivers are kernel modules that ship with
the kernel and are loaded when a device appears that matches them.

```bash
free -h
```

Swap is disk space, a partition or a file, where the kernel moves memory pages that are not being used when RAM runs short. It is
much slower than RAM. It is usually set up by the installer, and can be added later with `mkswap` and `swapon`.

```bash
dd if=/dev/zero of=zeros.img bs=1M count=100
```

`dd` reads from `if` and writes to `of`. `/dev/zero` gives an endless stream of zero bytes, and `/dev/null` swallows whatever is
written to it.

> I wrote that `/dev/null` gives one zero and that 1M is a block size of count 1024. Reading `/dev/null` gives nothing at all.
> `bs=1M` makes each block one mebibyte, and `count` is how many blocks to copy; without `count`, `dd` goes on until the input ends or
> the target is full.

A device asks for the processor's attention with an interrupt. The kernel handles it quickly in a short handler and leaves the
slower work for later. `cat /proc/interrupts` shows which device uses which interrupt and on which processor core.

## Modules

```bash
lsmod | grep usb
lsmod | grep usbhid
sudo modprobe -r usbhid     # unload (your USB keyboard and mouse stop)
sudo modprobe usbhid        # load it again, with what it needs
ls /lib/modules/$(uname -r)/kernel/
```

`rmmod` and `insmod` work on a single module file and do not resolve what it depends on, which is why `insmod` failed for us and
`modprobe` worked. Module files end in `.ko`. Unloading takes a module out of the running kernel only; it is still on disk.

## How the system starts

When the machine starts, the firmware runs a self-test, finds the hardware and looks for a boot loader. On an old BIOS machine the
boot loader starts in the first 512-byte sector of the disk; on UEFI the firmware reads it from the EFI system partition. On Linux the
boot loader is usually GRUB 2. GRUB loads the kernel and the initial RAM file system into memory, and the kernel starts the first
process, which is systemd on almost every distribution today. Then the services start, and finally the login screen.

```bash
pstree
ps aux | head
systemctl list-unit-files | grep enabled
systemctl status ssh
sudo systemctl start ssh
sudo systemctl stop ssh
sudo dmesg > dmesg.txt
ls -lh /boot
sudo cat /boot/grub/grub.cfg
ls -lh /etc/grub.d
```

The old `init` started one service after another. systemd starts many at once and only waits where one needs another, and `pstree`
shows the tree that results. A daemon is a program that runs in the background; most names end in `d`, such as `sshd`. `dmesg`
prints the kernel's messages since it started. `grub.cfg` is generated from the scripts in `/etc/grub.d` and from
`/etc/default/grub`, so you change those and run `sudo update-grub`, never `grub.cfg` itself.

> My notes said the kernel comes in two pieces, `initrd` and `vmlinuz`, and that initrd loads first. `vmlinuz` is the kernel
> itself, compressed (the z), and the boot loader loads both; the kernel starts first and unpacks the initial RAM file system
> (initramfs), which holds the drivers needed to reach the real root file system. On Ubuntu the service is `ssh`, and `sshd` is its
> alias. I also wrote a size for systemd's code that I cannot confirm, so it is left out.

```bash
ln -s /var/log/syslog ~/syslog-link
```

A symbolic link is Linux's shortcut. `/boot/initrd.img` and `/boot/vmlinuz` are themselves links to the newest kernel, and the
`.old` links to the one before.

## Firmware, BIOS and UEFI

Firmware is software kept in a chip that holds its content without power, and it is what makes the hardware start at all. BIOS is
the old firmware of PCs. It runs in 16-bit mode, offers a keyboard menu, and starts the boot code from the first sector of a disk
with an MBR partition table, which cannot address disks larger than 2 TB. UEFI replaced it. It keeps its boot loaders as `.efi` files
on a small FAT partition, the EFI system partition, reads GPT partition tables of almost any size, can show a mouse-driven menu, and
offers Secure Boot, which starts only boot loaders signed with a trusted key. Many UEFI machines can still pretend to be a BIOS, a
mode called legacy or CSM, and Intel planned to drop it from its platforms from 2020.

> I had written that UEFI runs at 256 bits and that GPT requires BIOS. UEFI firmware runs in 32-bit or 64-bit mode, and GPT is
> the partition table that UEFI expects. Secure Boot does not only accept Windows and Ubuntu, since many distributions boot under it through
> a small boot loader called shim, signed by Microsoft. Lesson 0.6 has the rest.

## Remaking a USB drive

```bash
sudo fdisk -l
df -h
sudo umount /dev/sdX1
sudo dd if=/dev/zero of=/dev/sdX bs=1M conv=fdatasync status=progress
sudo fdisk /dev/sdX
sudo mkfs.vfat /dev/sdX1
sudo parted /dev/sdX
```

`sdX` stands for your USB drive; check it twice with `lsblk` before you run `dd`, because `dd` on the wrong disk wipes it without
asking. `fdisk -l` lists disks with their sectors and sizes. `df -h` shows what is mounted and how full it is. A mounted drive is
busy, so unmount it before you change its partitions. `conv=fdatasync` makes `dd` wait until the data is really written, and
`status=progress` shows how far it has got. If you need to stop `dd`, find its number in `top` or `htop` and `kill` it.

Inside `fdisk`, `m` shows the help and `q` quits without saving. `n` makes a partition, `p` a primary one, then its number; the first
sector is 2048 by default (sectors, not bytes, so 1 MiB in), and for the last sector you can type a size such as `+16G`. `t` changes
the type and `L` lists the types with their codes; `a` marks a partition bootable; `w` writes everything to the disk.

> I wrote that `hda` and `hdb` are hard disks and `sda` USB drives. `hd` names belonged to the old IDE disks. Today SATA, SCSI
> and USB disks are all `sd`, and NVMe drives are `nvme0n1`. On a disk with the old MBR (dos) partition table, the type code `7` is
> for NTFS and exFAT, and FAT32 is `b`, or `c` in the form used on larger disks; on a GPT disk all three are "Microsoft basic data".
> And `vfat` is not the same as exFAT. `mkfs.vfat` makes a FAT file system and picks FAT12, FAT16 or FAT32 to fit the size (FAT32 on
> any stick of a few gigabytes, or always with `-F 32`), while `mkfs.exfat`, from the exfatprogs package, makes exFAT. Writing zeros once is fine for reusing a stick, but it does
> not reliably erase flash memory, so it is not a secure wipe (lesson 10.5).

Partitions, not whole drives, are mounted on folders, usually under `/media` or `/mnt`:

```bash
sudo mount /dev/sdX1 /mnt
sudo umount /mnt
```

`fdisk` cannot resize a partition and is awkward with GPT; `parted` can, and handles disks above 2 TB.

When our Ubuntu installer made the disk for us, it made an EFI partition and a root partition, and a swap file.

## Copying between machines

```bash
scp REMOTE_USER@REMOTE_HOST:Downloads/ubuntu-server.iso ~/Downloads/
scp -r REMOTE_USER@REMOTE_HOST:Projects ~/
```

We copied the Ubuntu Server image from the instructor's computer like this. `-r` copies a whole folder.

## Desktops and display managers

A system without a desktop is called headless, like a computer without a monitor. Servers and cloud machines are almost always
headless, because drawing a desktop costs memory and processor time.

```bash
echo $XDG_CURRENT_DESKTOP
echo $XDG_SESSION_TYPE
```

The display manager is the login screen that starts your desktop, for instance GDM for GNOME, SDDM for KDE Plasma, LightDM for Xfce and others.
You run one at a time, but you can install several and switch. After you log in, the desktop itself starts, which may be GNOME, KDE Plasma,
Cinnamon, Deepin or Xfce. Kali uses Xfce by default. GNOME comes from the GNOME project, KDE Plasma from KDE and is built on the Qt
toolkit, and Xfce from its own community.

Xorg, the X11 server, draws the screen for programs that connect to it as clients, even over the network. Wayland is a newer protocol
in which the desktop's own compositor draws the screen, without a separate X server, and XWayland runs the old X programs inside it.
`$XDG_SESSION_TYPE` tells you whether you are on `x11`, `wayland` or a text console (`tty`).

> My notes had memory figures for each display manager and said Wayland needs 20 percent more resources. I cannot back those
> numbers, so they are out. GNOME and KDE both default to Wayland now.

If a machine starts in text mode and you want the desktop:

```bash
sudo apt install ubuntu-desktop-minimal    # brings GDM with it
sudo systemctl enable --now gdm3
```

## Tasks, repositories and keys

```bash
sudo apt install tasksel
sudo tasksel --list-tasks
sudo tasksel install lamp-server
```

`tasksel` installs whole groups of packages at once, such as a LAMP server or a desktop.

Packages come from repositories, listed in `/etc/apt/sources.list` and in the files under `/etc/apt/sources.list.d/`. A line of the
old format reads `deb URL codename components`, and a `deb-src` line fetches the source code instead. `apt update` reads the lists
again, and `apt upgrade` installs what is newer. You can run a mirror of your own inside a company network, so that machines update
without going to the internet, and the URL can then be an internal address.

Each repository signs its lists with a key, and apt checks the signature before it trusts a package. To add DBeaver, which is not in
Ubuntu's own repositories, we fetched its key with `wget` and wrote its repository line with `tee`, which writes what it reads into a
file:

```bash
sudo install -d /etc/apt/keyrings
wget -qO- https://dbeaver.io/debs/dbeaver.gpg.key | sudo gpg --dearmor -o /etc/apt/keyrings/dbeaver.gpg
echo "deb [signed-by=/etc/apt/keyrings/dbeaver.gpg] https://dbeaver.io/debs/dbeaver-ce /" | sudo tee /etc/apt/sources.list.d/dbeaver.list
sudo apt update && sudo apt install dbeaver-ce
```

> In class we used `apt-key add`, and later my notes moved the keys to `/etc/apt/trusted.gpg.d/`. `apt-key` is gone, and a key
> in `trusted.gpg.d` is trusted for every repository. The way above ties the key to its own repository. A PPA (`add-apt-repository
> ppa:...`) is a repository on Launchpad and does the same in one step. The components on Ubuntu are main, restricted, universe and
> multiverse; main, contrib, non-free and non-free-firmware are Debian's. Lesson 5.3 goes through all of it.

Rahim recommended AlmaLinux, Rocky and Ubuntu Server for servers, and Arch for a personal machine rather than a server.
Fedora and RHEL come from Red Hat, and CentOS did until it ended. SUSE has its own enterprise system and the free openSUSE. Ubuntu is
free and Canonical sells support; Red Hat sells subscriptions with support; SUSE and Oracle sell support as well.

```bash
dpkg --print-architecture
dpkg --print-foreign-architectures
sudo dpkg --add-architecture arm64
```

A program is compiled for one processor family, such as amd64, arm64 or armhf (the 32-bit Raspberry Pi). Adding a foreign
architecture lets apt install libraries built for it.

## Cron

Cron runs commands at times you set. `crontab -e` edits your own table, and https://crontab.guru explains any schedule line in plain
words.

```bash
sudo systemctl enable --now cron
crontab -e
grep CRON /var/log/syslog          # or: journalctl -u cron
```

A line `* * * * * /home/YOUR_USER/script.sh` runs the script every minute. Cron starts it with a short `PATH` and no terminal, so
write full paths in the script.

## SSH

Telnet sends everything in clear text, passwords included, so never switch it on. SSH encrypts the whole session over one TCP
connection that stays open while you work.

```bash
ssh REMOTE_USER@REMOTE_HOST
exit
ls ~/.ssh
```

The first time you connect, SSH asks you to accept the other machine's key and stores it in `~/.ssh/known_hosts`.

A hash is a one-way function; from the result you cannot get back to the input.

```bash
md5sum file.txt
sha256sum file.txt
```

> MD5 and SHA-1 are broken for security purposes; use SHA-256 or SHA-512 when it matters (lesson 0.2).

```bash
ssh-keygen -t ed25519
ssh-copy-id REMOTE_USER@REMOTE_HOST
ssh REMOTE_USER@REMOTE_HOST       # no password now
```

The private key stays in `~/.ssh/` and never leaves your machine; you give out only the `.pub` file. `ssh-copy-id` asks for the
password one last time and then puts your public key into the other machine's `authorized_keys`. In class we made RSA keys;
Ed25519 is the default choice now.

Passwords that you do not have to remember can be long and random:

```bash
sudo apt install pwgen keepassxc
pwgen -ysBv 30 1
```

KeePassXC, which replaced KeePassX, keeps them in an encrypted file.

## Mounting another machine's folder

```bash
sudo apt install sshfs
mkdir -p ~/Documents/remote
sshfs REMOTE_USER@REMOTE_HOST: ~/Documents/remote
ls ~/Documents/remote
fusermount -u ~/Documents/remote
```

`sshfs` makes a folder of the other machine appear in yours, over SSH. We also tried `curlftpfs`, which does the same over FTP and
needs the password in the command line, where every user of the machine can see it in the process list. Prefer `sshfs`.

## Zip

```bash
zip -r archive.zip Documents Pictures
ls -l *.zip
find ~ -name '*.zip' 2>/dev/null
```

`-r` takes folders with everything in them, and you can name several folders at once.

## The cron assignment

The task is in Rahim's [case studies](case-studies.md). My script mounted the other machine, zipped its file with the date and time
in the name, so that no copy overwrites the last one, and unmounted again:

```bash
#!/bin/bash
mnt=$HOME/Documents/remote
sshfs REMOTE_USER@REMOTE_HOST: "$mnt"
zip "$HOME/Documents/crondate-$(date +%F-%H%M%S).zip" "$mnt/crondate.txt"
fusermount -u "$mnt"
```

```bash
* * * * * /home/YOUR_USER/backupscript
```

It needs the SSH key from above, because cron cannot type a password.

> My first version used `%h-%m-%s` in the date, which gives the month's short name, the month number and the seconds since
> 1970, so the name changed but meant nothing. `%F-%H%M%S` gives date, hour, minute and second.

## Disks at start-up

```bash
cat /etc/fstab
sudo lsblk -f
sudo blkid
```

`/etc/fstab` lists what is mounted when the system starts, with the device, the folder, the file system type, the options, and two
numbers for backups and checks. A mistake here can stop the machine from starting, so keep a copy before you edit it. Device names
such as `sda1` can change between starts; a UUID is written on the partition itself and does not, which is why fstab uses UUIDs.
The swap file has a line there too.

An `sshfs` folder can be mounted at start as well, once the key is in place:

```text
REMOTE_USER@REMOTE_HOST:/home/REMOTE_USER  /home/YOUR_USER/Documents/remote  fuse.sshfs  noauto,x-systemd.automount,_netdev,IdentityFile=/home/YOUR_USER/.ssh/id_ed25519  0  0
```

> I wrote "first initramfs, then the kernel"; the kernel comes first, as above. The type is `fuse.sshfs`.

Network interface names describe where the card sits. `en` is Ethernet and `wl` Wi-Fi, `p0` is PCI bus 0, `s29` slot 29, and `u1u1` a
chain of USB ports, so `enp0s29u1u1` is a USB network adapter. My notes had read it as "port 0, serial, on bus 20".

## DHCP and DNS

`isc-dhcp-server` turned a machine into a DHCP server that hands out addresses (lesson 5.10 uses its successor, Kea). Rahim called
DNS the weakest point of a network and the best place to watch its traffic, since almost every connection starts with a name lookup
on port 53. A DNS server inside your own network, rather than your provider's, gives you that view.

## Databases

Relational databases keep tables with fixed columns and are queried with SQL, as in MySQL, MariaDB and PostgreSQL. Others do not use tables.
Key-value stores in memory, such as Redis, are quick for sessions and caches. Wide-column stores such as Cassandra, with its query
language CQL, suit large time series from sensors. Document stores keep JSON documents. CSV and spreadsheet files are a database of
the simplest kind.

```bash
sudo apt install mariadb-server mariadb-client
sudo systemctl status mariadb
sudo mariadb-secure-installation
sudo mariadb
```

The secure installation asks for the password of the MariaDB root account, which is not your system's root. It offers to remove the
anonymous users, to forbid root from logging in over the network, to delete the test database and to reload the privileges; answer
yes to all four on any server. On Ubuntu, root logs in through the system's own root account with `sudo mariadb`, no password needed.

```bash
sudo mariadb -u root -p
ls /etc/mysql/
```

SQL words are written in capitals by custom. Text inside quotes can be case-sensitive.

An account is a user name and the place it may connect from. `'user'@'localhost'` may connect only from this machine, `'user'@'%'` from
anywhere and `'user'@'192.168.%'` from one range.

```bash
ss -tlnp | grep 3306
```

This shows whether MariaDB listens on every address or only on this machine.

```sql
CREATE TABLE cron (ID INT AUTO_INCREMENT, Date DATETIME, PRIMARY KEY (ID));
ALTER TABLE cron AUTO_INCREMENT = 1;
```

```bash
mariadb -e "INSERT INTO mydb.cron (Date) VALUES (NOW());"
```

> In class the password went on the command line, as `-p` followed by it, where other users can read it. Put it in
> `~/.my.cnf` with mode 600 instead, and the command needs no password at all, as lesson 7.2 shows. Our column was `DATE`, which loses
> the time; it should be `DATETIME`.

```bash
mariadb-dump mydb > mydb.sql
scp mydb.sql REMOTE_USER@REMOTE_HOST:
```

To let passwords work for SSH again on a machine that only took keys, the setting is `PasswordAuthentication` in
`/etc/ssh/sshd_config`; take the `#` away, set it, and restart ssh. Keys are better, so do this only in a lab.

## Names of the machines

Copied virtual machines keep the same name, so give each its own in `/etc/hostname` and `/etc/hosts`, or with `sudo hostnamectl
set-hostname NAME`.

## Apache

```bash
sudo apt install apache2
ls /var/www/html/
```

Open the address of the machine in a browser and Apache shows `/var/www/html/index.html`. By custom each site gets a folder named
after its domain under `/var/www/`.

```bash
sudo chmod -R 755 /var/www/example.test
ls -lah /var/www
```

`-R` changes a folder and everything inside it.

> I noted 755 for everything during deployment. Folders 755 and files 644 is the usual choice:

```bash
sudo find /var/www/example.test -type d -exec chmod 755 {} +
sudo find /var/www/example.test -type f -exec chmod 644 {} +
```

Before you change a configuration file, copy it, so that you can go back when things go wrong. `ufw`, the uncomplicated firewall,
decides which ports are open (lesson 8.5).

## Ansible

Ansible configures many machines from one, over SSH, from playbooks written in YAML. It needs nothing installed on the machines it
manages apart from Python and SSH, which is what agentless means. It is free and open source, and Red Hat sells an enterprise
edition. Rahim told us to make accounts on GitHub and on a cloud provider for the exercises. In `ansible.cfg`, never set
`host_key_checking = False` on real servers, because that switches off the check that you are talking to the right machine. The
manual is at https://docs.ansible.com.

> I wrote that Ansible is made by Red Hat; it was started by Michael DeHaan in 2012, and Red Hat bought the company behind
> it in 2015. "MASS" in my notes is Canonical's MAAS, Metal as a Service, which installs systems on bare servers rather than
> configuring them.

## A bridge for virtual machines

The aim is virtual machines that get their own addresses on the real network, so that other computers can reach them. For that the
physical network card is attached to a bridge, here `br0`, and the host and the virtual machines all connect through the bridge.

First find out who manages the network. If `/etc/netplan/` holds a file that names `renderer: NetworkManager`, NetworkManager does the
work and netplan only hands over to it. Netplan reads its YAML files in name order, so a file starting `00-` is read before `01-`.

```yaml
network:
  version: 2
  ethernets:
    enp4s0:
      dhcp4: false
  bridges:
    br0:
      interfaces: [enp4s0]
      dhcp4: true
```

`enp4s0` stands for your own card (`ip link` shows it). The indentation is two spaces and must be exact, or netplan refuses the
file. In the square brackets you name the interfaces that join the bridge.

```bash
sudo netplan try          # applies it, and rolls back unless you confirm in time
sudo netplan apply
nmcli con show
```

With NetworkManager the same bridge is made like this:

```bash
nmcli con add type bridge ifname br0 con-name br0
nmcli con add type bridge-slave ifname enp4s0 master br0
nmcli con down "Wired connection 1"; nmcli con up br0
```

If you are connected over the network, put the last line in a script and run that, because your connection drops when the old one
goes down, and the bridge then comes up without you. Finally tell libvirt about the bridge with a small file `bridge.xml`:

```xml
<network>
  <name>br0</name>
  <forward mode="bridge"/>
  <bridge name="br0"/>
</network>
```

```bash
virsh net-define bridge.xml
virsh net-start br0
virsh net-autostart br0
virsh net-list --all
```

In virt-manager, set the network source of each virtual machine to `br0`. Now they get addresses from the same router as the host and
can reach each other and any machine on the network. A connection is deleted by name with `nmcli connection delete NAME`. Lesson
6.4 does all of this on our practice machine.

> A bridge does not work over most Wi-Fi cards, only over a wired card. Use `netplan try` before `netplan apply` on any
> machine you cannot reach by hand.

## wget, curl and REST

`wget` downloads a file from a URL. `curl` fetches what a web server sends and can also send data, so it is the tool for trying out
an API by hand:

```bash
curl -s "https://api.example.test/items?limit=5" -H "Authorization: Bearer YOUR_TOKEN"
curl -s -X POST -d '{"name":"test"}' -H "Content-Type: application/json" https://api.example.test/items
```

TCP keeps a connection open, and both sides acknowledge what they receive. HTTP runs over TCP but is stateless, which means each request
stands alone, and the server keeps nothing between them unless something is sent along, such as a cookie. That is why a page shows a
change only when the browser asks for it again. A REST API uses that statelessness on purpose; every request carries all it needs,
including its token. On Apache, `index.html` is served first because it is the default page of the document root.

> My notes called curl and wget stateless protocols. They are tools that speak HTTP and other protocols.

## Cockpit

```bash
sudo apt install cockpit cockpit-machines
```

Then open `https://localhost:9090` in the browser. It shows the whole machine, its services, logs and the virtual machines of
virt-manager, in a web page. That is how you run your own small cloud, said Rahim, with a smile (lesson 7.5).

## Building from source

```bash
sudo apt install build-essential git
git clone https://github.com/EXAMPLE/PROGRAM.git
cd PROGRAM
./configure --help
./configure
make
sudo make install
```

`./configure` checks your system and writes the Makefile; `make` compiles; `make install` copies the result into place, usually under
`/usr/local`. A program installed this way is not updated by `apt upgrade`, because apt does not know it. Sometimes the source does
not build as it is, and you work your way through the errors one by one (lesson 7.6).

## The DBML exercise

```bash
sudo apt install npm
sudo npm install -g @dbml/cli
```

DBML describes tables in a few readable lines, and `dbml2sql` turns them into SQL for MySQL, PostgreSQL or SQL Server:

```text
Table users {
  id integer [primary key]
  username varchar
  role varchar
  created_at timestamp
}

Table posts {
  id integer [primary key]
  title varchar
  body text [note: 'Content of the post']
  user_id integer
}

Ref: posts.user_id > users.id
```

```bash
dbml2sql schema.dbml --mysql -o schema.sql
sudo mariadb < schema.sql
```

The language is described at https://dbml.dbdiagram.io. When I first ran it, `dbml2sql` stopped with "no such file or directory",
because I was in my home folder and the file was somewhere else; give the full path, or `cd` to it first. The CLI installs its own
dependencies, so the long list of packages I copied into my notes is not needed.

## Finding files

```bash
which ls
find ~ -iname 'report*'
find ~ -type f -empty
find . -mtime -2                # changed in the last two days
find . -size +5M
sudo apt install plocate
locate -i '*.iso'
```

`find` knows three times for each file, namely `-mtime`, when its content last changed; `-atime`, when it was last read; and `-ctime`, when its
details, such as rights or owner, last changed. `locate` searches a database that is rebuilt once a day, so it is fast but misses
files made since.

## Docker

```bash
sudo apt install docker.io docker-compose-v2
sudo systemctl enable --now docker
sudo usermod -aG docker $USER    # then log out and in
docker search ubuntu
docker pull ubuntu
docker images
docker run -it ubuntu bash
docker ps -a
docker start CONTAINER
docker attach CONTAINER
```

`docker ps` shows running containers, `docker ps -a` all of them, stopped ones too. Everything you do inside a container is lost when
it is removed, unless you commit it into a new image or keep the data in a volume:

```bash
docker commit CONTAINER my/apache-server:1.0
docker run -dit -p 8080:80 my/apache-server:1.0 bash
docker run -d --name apache-server -p 80:80 httpd
docker volume create apache-data
docker run -d --name apache-server -p 80:80 -v apache-data:/usr/local/apache2/htdocs httpd
docker volume inspect apache-data
docker ps -a -f name=apache-server
docker inspect -f '{{range .NetworkSettings.Networks}}{{.IPAddress}}{{end}}' apache-server
```

`-p 8080:80` connects port 8080 of the host to port 80 inside the container. A volume lives under `/var/lib/docker/volumes/` and
outlives the container. The `inspect` line prints the address the container got on Docker's bridge.

For WordPress we wrote a `docker-compose.yml` with two services, WordPress and MySQL, and started both with one command from the
folder that holds the file:

```bash
docker compose up -d
```

Then `http://localhost:8000` opened the WordPress installer. Compose files keep passwords too, so read them from a file that is
not shared, never write them into the YAML you give out (lesson 8.1).

We also tried LXD, which runs whole system containers:

```bash
sudo snap install lxd
lxd init
lxc launch ubuntu:24.04 mycontainer
lxc exec mycontainer -- bash
```

> We first installed Docker from Docker's own repository with `apt-key`, and also piped `curl -sSL get.docker.com` into a
> shell. Ubuntu's own `docker.io` package is enough for learning, and piping a script from the internet straight into a shell runs it
> before you have read it. Compose is now `docker compose`, a plugin, rather than `docker-compose`.

## Kubernetes

Kubernetes runs containers across several machines. The control plane, which my notes call the master node, decides where each one
runs; the applications run on the worker nodes.

```bash
sudo snap install microk8s --classic
sudo usermod -aG microk8s $USER
microk8s status --wait-ready
microk8s enable dns
microk8s kubectl get all --all-namespaces
```

MicroK8s is Canonical's small Kubernetes for one machine, with its own `kubectl` inside it. For a real cluster with `kubeadm`, swap
has to be off, because the kubelet would not start with it:

```bash
sudo swapoff -a          # until the next start
sudo nano /etc/fstab     # put a # before the swap line to keep it off
```

Then add the Kubernetes repository with its key, install `kubeadm`, `kubelet` and `kubectl`, run `kubeadm init` on the control plane,
and run on each worker the join line that `kubeadm init` prints:

```bash
sudo kubeadm join CONTROL_PLANE_IP:6443 --token YOUR_TOKEN --discovery-token-ca-cert-hash sha256:YOUR_HASH
```

The token and hash are a password into your cluster; never share them. Lesson 8.4 builds the cluster step by step.

> I wrote that sudo is built into systemd and is a kernel process. sudo is a separate program that runs with root's rights;
> Ubuntu 26.04 uses a rewrite of it called sudo-rs. Kubernetes has supported swap in a limited way since version 1.28, but `kubeadm`
> still expects it off unless you configure otherwise. The repository Rahim used, on packages.cloud.google.com, was closed in 2024;
> the packages are on pkgs.k8s.io now.
