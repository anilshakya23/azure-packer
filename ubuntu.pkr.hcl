packer {
  required_plugins {
    azure = {
      source  = "github.com/hashicorp/azure"
      version = "~> 2"
    }
  }
}

source "azure-arm" "packer" {
  azure_tags = {
    dept = "Engineering"
    task = "Image deployment"
  }
  client_id                         = "50ef6779-dfbe-47d9-9e92-cfd9cfd8c54b"
  client_secret                     = "tCm8Q~XLpqLN-gAMAS2KFMGwzpzBDSAMiip2_c75"
  image_offer                       = "0001-com-ubuntu-server-jammy"
  image_publisher                   = "canonical"
  image_sku                         = "22_04-lts"
  location                          = "South Africa North"
  managed_image_name                = "StreamFlix"
  managed_image_resource_group_name = "rg-anil"
  os_type                           = "Linux"
  subscription_id                   = "0b61e8b9-3271-4917-abdd-a930284b740e"
  tenant_id                         = "eff6ee70-8c34-408a-b28d-bf3e6e659512"
  vm_size                           = "Standard_D2s_v3"
}

build {
  sources = ["source.azure-arm.packer"]

  provisioner "shell" {
    execute_command = "chmod +x {{ .Path }}; {{ .Vars }} sudo -E sh '{{ .Path }}'"
    inline          = ["apt-get update", "apt-get upgrade -y", "apt-get -y install nginx", "rm -rf /var/www/html/*", "git clone https://github.com/devopsinsiders/StreamFlix.git", "cp -r StreamFlix/* /var/www/html/", "/usr/sbin/waagent -force -deprovision+user && export HISTSIZE=0 && sync"]
    inline_shebang  = "/bin/sh -x"
  }

}