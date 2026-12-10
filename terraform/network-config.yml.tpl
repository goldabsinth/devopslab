version: 2
ethernets:
  ens18:
    dhcp4: false
    dhcp6: false
    addresses:
      - "${ip_address}/24"
    routes:
      - to: default
        via: "${gateway_ip}"
    nameservers:
      addresses: ${jsonencode(dns_servers)}
