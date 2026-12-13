# Install required packages
sudo apt-get update
sudo apt-get install ansible -y
sudo apt-get install sshpass -y

# Verify installation
ansible --version
which sshpass

# Check inventory
ansible-inventory -i inventory --graph

# Verify SSH connectivity
ssh labadmin@192.168.17.133
ssh labadmin@192.168.17.137

# Display router interfaces
ansible routers -i inventory -m raw \
  -a "show ip interface brief" --ask-pass

# Display Cisco IOS version
ansible routers -i inventory -m raw \
  -a "show version" --ask-pass
