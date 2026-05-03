# Savoria Restaurant - Ansible Automation Project

## Project Structure
```
savoria-ansible/
 ansible.cfg                   Global Ansible config
 requirements.yml              Galaxy collections
 .gitignore
 inventory/hosts.ini           Servers (dev/test/prod)
 group_vars/all.yml            Variables for all hosts
 group_vars/webservers.yml     Web server variables
 group_vars/dbservers.yml      DB server variables
 vault/secrets.yml             Encrypted passwords
 playbooks/site.yml            Master playbook
 roles/
   common/                     Package install, timezone
   user_management/            Linux users + sudo
   webserver/                  Apache + website deploy
   database/                   MariaDB + schema
   firewall/                   Firewalld rules
 website/                      Restaurant website files
```

## STEP BY STEP EXECUTION

### Step 1 - Install Ansible
pip3 install ansible

### Step 2 - Install VS Code Extensions
- YAML (Red Hat)
- Ansible (Red Hat)

### Step 3 - Install Collections
ansible-galaxy collection install -r requirements.yml

### Step 4 - Edit Inventory
Open inventory/hosts.ini and replace IP addresses with your server IPs.
For local testing use: ansible_host=127.0.0.1 ansible_connection=local

### Step 5 - Encrypt Vault
ansible-vault encrypt vault/secrets.yml
(remember the password you set)

### Step 6 - Test Connectivity
ansible all -m ping --ask-vault-pass

### Step 7 - Dry Run
ansible-playbook playbooks/site.yml --check --ask-vault-pass

### Step 8 - Full Deploy
ansible-playbook playbooks/site.yml --ask-vault-pass

### Step 9 - Tag-based runs
ansible-playbook playbooks/site.yml --tags "users"     --ask-vault-pass
ansible-playbook playbooks/site.yml --tags "webserver" --ask-vault-pass
ansible-playbook playbooks/site.yml --tags "database"  --ask-vault-pass
ansible-playbook playbooks/site.yml --tags "firewall"  --ask-vault-pass

### Useful Commands
ansible-inventory --list                  # See all hosts
ansible-inventory --graph                 # See group tree
ansible all -m ping                       # Test connectivity
ansible webservers -m shell -a "uptime"   # Run command on web servers
ansible-vault view vault/secrets.yml      # View encrypted file
ansible-vault edit vault/secrets.yml      # Edit encrypted file
