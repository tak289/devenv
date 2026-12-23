#!/bin/bash
# Remove the default "ubuntu" user and group, so that UID/GID 1000 are free for the dev user.
set -e

if getent passwd ubuntu > /dev/null; then
    echo "Deleting user ubuntu."
    deluser --remove-home ubuntu
else
    echo "No user found to be deleted."
fi

if getent group ubuntu > /dev/null; then
    echo "Deleting group ubuntu."
    groupdel ubuntu
else
    echo "No group found to be deleted."
fi
