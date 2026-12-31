# 12.4 Windows for the investigator, Answers to the Article

For the exercises in [article.md](article.md). Do them first, then compare.

These steps attach a stick and read the kernel log with sudo, so we did not run them on our laptop. They describe what the lesson's virtual machine showed.

1. `date -u +%s > /tmp/u0` before the stick goes in, so the log can be read from that second.
2. `sudo journalctl -k -S @$(cat /tmp/u0) -o short-iso | grep -i 'usb\|sd[a-z]'` shows the "New USB device found" line with idVendor and idProduct, then lines with Product, Manufacturer and SerialNumber, and the new disk such as `sdb`. `lsblk -d -o NAME,SIZE,TRAN,SERIAL,MODEL` shows the same serial in its column, and `udevadm info --query=property --name=/dev/sdb | grep -E '^ID_(VENDOR|MODEL|SERIAL)='` gives the values udev recorded.
3. After removal, `sudo journalctl -k -S @$(cat /tmp/u0) | grep -i disconnect` shows "USB disconnect" with the device number, the time the stick left.
4. `journalctl -k` alone shows only the current start, so a stick from yesterday is missing. `journalctl -k -b all --grep SerialNumber` covers every start the journal kept, and lists more serials. That works only if the journal is stored on disk, `/var/log/journal`, and only as far back as its size limit allows. A serial is a label the maker chose, and two devices can carry the same one.
