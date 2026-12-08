# Labo SAE 5.02 - socle de maintenance
# 3 VM Debian 12 sur le reseau prive VirtualBox 192.168.56.0/24
# Usage : vagrant up   (memoire de vm-app reglable : set APP_RAM=4096)

APP_RAM = (ENV["APP_RAM"] || "6144").to_i

VMS = [
  { name: "vm-control", ip: "192.168.56.10", ram: 1024, cpus: 1 },
  { name: "vm-app",     ip: "192.168.56.11", ram: APP_RAM, cpus: 2 },
  { name: "vm-backup",  ip: "192.168.56.12", ram: 1024, cpus: 1 },
]

Vagrant.configure("2") do |config|
  config.vm.box = "bento/debian-12"
  config.vm.box_check_update = false

  # Le dossier du projet n'est partage qu'avec vm-control
  config.vm.synced_folder ".", "/vagrant", disabled: true

  VMS.each do |vm|
    config.vm.define vm[:name] do |node|
      node.vm.hostname = vm[:name]
      node.vm.network "private_network", ip: vm[:ip]

      node.vm.provider "virtualbox" do |vb|
        vb.name   = "sae502-#{vm[:name]}"
        vb.memory = vm[:ram]
        vb.cpus   = vm[:cpus]
      end

      if vm[:name] == "vm-control"
        node.vm.synced_folder ".", "/vagrant",
          mount_options: ["dmode=755", "fmode=644"]
        node.vm.provision "shell", path: "scripts/bootstrap-control.sh"
      else
        node.vm.provision "shell", path: "scripts/bootstrap-node.sh"
      end
    end
  end
end
