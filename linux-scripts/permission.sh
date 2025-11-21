#!/bin/bash

echo "Hii, You can see the file list"

ls  /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir

read -p "Do you want to see  Permission for all file Y/N: " permission

permission=${permission^^}

if [[ -z "$permission" ]]; then
echo "Warning  Response should not be empty"
elif [[ "$permission" == "Y" ]]; then
ls -l /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir
else
echo "okay, As you wish"
fi

read -p "Do you want to change the permission Y/N: " chpermission
chpermission=${chpermission^^}

if [[ -z "$chpermission" ]]; then
 echo "Warning  Response should not be empty"
elif [[ "$chpermission" == "Y" ]]; then
ls  /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir
read -p "Give me Number for file: " file
file=${file^^}
echo " ____________________________________________________________________"
echo "|            777 -Full Access (Dangerous)                            |"
echo "|            755 -Standard for Directories/Scripts.                  |"   
echo "|            644 -Standard for Files                                 |"
echo "|            600 - Only owner can read write                         |"
echo "|--------------------------------------------------------------------|"
read -p "which permission you want to give (777, 755, 644, 600): " perm

 case $file in
 1) 
  if [[ $perm -eq 777 ]]; then
  chmod 777 $HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile1.sh,
  elif [[ $perm -eq 755 ]]; then
  chmod 755 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile1.sh,
  elif [[ $perm -eq 644 ]]; then
  chmod 644 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile1.sh,
  elif [[ $perm -eq 600 ]]; then
  chmod 600 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile1.sh,
  else 
      echo "We need permission command"
      exit 0
  fi
    ;;
 2) 
if [[ $perm -eq 777 ]]; then
  chmod 777 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile2.sh,
  elif [[ $perm -eq 755 ]]; then
  chmod 755 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile2.sh,
  elif [[ $perm -eq 644 ]]; then
  chmod 644 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile2.sh,
  elif [[ $perm -eq 600 ]]; then
  chmod 600 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile2.sh,
  else 
      echo "We need permission command"
      exit 0
  fi
;;
3)
if [[ $perm -eq 777 ]]; then
  chmod 777 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile3.sh,
  elif [[ $perm -eq 755 ]]; then
  chmod 755 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile3.sh,
  elif [[ $perm -eq 644 ]]; then
  chmod 644 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile3.sh,
  elif [[ $perm -eq 600 ]]; then
  chmod 600 /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir/testfile3.sh,
  else 
      echo "We need permission command"
      exit 0
  fi
    ;;
esac
else
 echo "we need response"
 exit 0
fi

read -p "Do you want to see  Permission for all file Y/N: " permission2

permission2=${permission2^^}

if [[ -z "$permission2" ]]; then
echo "Warning  Response should not be empty"
elif [[ "$permission2" == "Y" ]]; then
ls -l /$HOME/Desktop/Devops/git-basic/linux-scripts/testdir
else
echo "okay, As you wish"
fi


echo "Thank you guys for using this sript now i can have proud on my self hehehhe"
