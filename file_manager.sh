#!/bin/bash

echo "Welcome to File Manager"

echo "1. Create File"
echo "2. Delete File"
echo "3. Rename File"
echo "4. Copy File"
echo "5. Move File"
echo "6. Display Files"
echo "7. Exit"

echo "Enter your choice:"
read choice

case $choice in

1)
echo "You selected Create File."
echo "Enter the file name:"
read filename
touch "$filename"
echo "File created successfully!"
;;

2)
echo "You selected Delete File."
echo "Enter the file name to delete:"
read filename
rm "$filename"
echo "File deleted successfully!"
;;

3)
echo "You selected Rename File."
echo "Enter old file name:"
read oldname

echo "Enter new file name:"
read newname

mv "$oldname" "$newname"
echo "File renamed successfully!"
;;

4) 
echo "You selected Copy File."
echo "Enter source file name:"
read source

echo "Enter destination file name:"
read destination

cp "$source" "$destination"

echo "File copied successfully!"
;;

5)
echo "You selected Move file."

echo "Enter the file name to move:"
read filename

echo "Enter destination path:"
read destination

mv "$filename" "$destination"
echo "File moved successfully!"
;;

6)
echo "You selected Display files."
echo "Files and folders in the current directory are:"
ls
;;

7)
echo "You selected Exit."
echo "Exiting File Manager..."
exit 0
;;
*)
echo "Invalid choice! Please enter a number between 1 and 7."
;;
esac

