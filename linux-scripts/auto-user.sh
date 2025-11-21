#!/bin/bash

Users="rohit pooja shivani megha shalu akansha"


for user in $Users; do
 if id "$user"  &>/dev/null; then
 sudo userdel -f  "$user"
 echo "$user Deleted"
else
echo "Mission failed"
fi
done

