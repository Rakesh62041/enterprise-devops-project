# Day 2 - Linux Users, Groups and Permissions

## User Management
- cat /etc/passwd
- useradd -m developer1
- id developer1
- usermod
- userdel

## Group Management
- groupadd developers
- getent group developers
- usermod -aG developers developer1
- groups developer1

## File Management
- mkdir ~/devops-lab
- touch app.sh

## Permissions
- ls -l
- chmod 755 app.sh
- chmod 644 app.sh
- chmod 640 app.sh

## Ownership
- chown developer1:developers app.sh

## ACL
- dnf install acl -y
- setfacl -m u:developer2:r-- app.sh
- getfacl app.sh

## Learning Outcome
Practiced Linux user administration,
group management, file permissions,
ownership and Access Control Lists.
