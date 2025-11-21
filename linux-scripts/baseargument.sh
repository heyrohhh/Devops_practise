#!/bin/bash

if [ "$#"  -ne 1 ]; then
echo "error , Unknow argument passed"
fi

operation="$1"

case "$operation" in
 backup) echo "Backup is in progress....";;
 logs) echo "Wait checking logs" 
       echo "new user created"
          echo "user deleted";;
*)echo "Unknown Operation"
exit 1;;
esac

exit 0 
