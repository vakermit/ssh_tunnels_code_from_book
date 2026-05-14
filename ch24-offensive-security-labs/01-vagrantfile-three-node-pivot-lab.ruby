# Vagrantfile — Three-node pivot lab
Vagrant.configure("2") do |config|
  # Attacker box
  config.vm.define "attacker" do |attacker|
    attacker.vm.box = "kalilinux/rolling"
    attacker.vm.network "private_network", ip: "192.168.56.10", virtualbox__intnet: "dmz"
    attacker.vm.provider "virtualbox" do |vb|
      vb.memory = "2048"
    end
  end

  # First pivot
  config.vm.define "pivot1" do |p1|
    p1.vm.box = "ubuntu/jammy64"
    p1.vm.network "private_network", ip: "192.168.56.100", virtualbox__intnet: "dmz"
    p1.vm.network "private_network", ip: "10.10.10.100", virtualbox__intnet: "internal"
    p1.vm.provision "shell", inline: <<-SHELL
      apt-get update && apt-get install -y openssh-server
      systemctl enable ssh && systemctl start ssh
      echo 'pentest:pentest123' | chpasswd
      useradd -m -s /bin/bash pentest || true
    SHELL
  end

  # Second pivot
  config.vm.define "pivot2" do |p2|
    p2.vm.box = "ubuntu/jammy64"
    p2.vm.network "private_network", ip: "10.10.10.200", virtualbox__intnet: "internal"
    p2.vm.network "private_network", ip: "10.10.20.200", virtualbox__intnet: "deep"
    p2.vm.provision "shell", inline: <<-SHELL
      apt-get update && apt-get install -y openssh-server
      systemctl enable ssh && systemctl start ssh
      useradd -m -s /bin/bash sysadmin && echo 'sysadmin:sysadm1n!' | chpasswd
    SHELL
  end

  # Target
  config.vm.define "target" do |t|
    t.vm.box = "ubuntu/jammy64"
    t.vm.network "private_network", ip: "10.10.20.50", virtualbox__intnet: "deep"
    t.vm.provision "shell", inline: <<-SHELL
      apt-get update && apt-get install -y nginx postgresql
      echo "FLAG{you_pivoted_like_a_boss}" > /var/www/html/flag.txt
      systemctl enable nginx && systemctl start nginx
    SHELL
  end
end
