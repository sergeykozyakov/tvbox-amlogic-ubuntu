1. Edit `Ubuntu systemd resolved` config file:

```
sudo nano /etc/systemd/resolved.conf
```

2. Modify the config to be like this (search for `Resolve` section):

```
[Resolve]
DNS=1.1.1.1 8.8.8.8
FallbackDNS=9.9.9.9
DNSOverTLS=yes
```

3. Copy prepared config from current directory:

```
sudo cp secure-dns.conf /etc/NetworkManager/dnsmasq.d/
```

4. Restart all dependend services:

```
sudo systemctl restart systemd-resolved
sudo systemctl restart NetworkManager
```
