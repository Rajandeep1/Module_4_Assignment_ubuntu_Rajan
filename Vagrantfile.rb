# -*- mode: ruby -*-
# vi: set ft=ruby :

Vagrant.configure("2") do |config|
  # Base box
  config.vm.box = "ubuntu/jammy64"

  # Hostname
  config.vm.hostname = "Rajandeep"

  # Private network
  config.vm.network "private_network", ip: "192.168.56.53"

  # Public network (bridged)
  config.vm.network "public_network"

  # Provider configuration
  config.vm.provider "virtualbox" do |vb|
    vb.name = "ubuntu_2containers"
    vb.memory = "2048"
    vb.cpus = 2
  end

  # Optional synced folder
  # config.vm.synced_folder ".", "/vagrant"

end
