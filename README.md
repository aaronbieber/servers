# Ansible Server Configurations

These are my personal server configurations using Ansible. I'm not very good 
at Ansible yet, so there is no reason that anyone should read, let alone use, 
these configurations. Ever.

## Websites

For now, only my single production web server is configured here. I have several
static websites and they are all configured in the `websites.yml` playbook:

```
% ansible-playbook -i hosts -K websites.yml
```

Until I figure out some better way, use `-K` to prompt for the root password 
interactively.

### Certificates

Certificates come from Let's Encrypt by DNS-01, through Cloudflare. The API
token (`Zone:DNS:Edit`) is read from `~/.cloudflare_ansible_dns-01_token` on
the machine running Ansible; it is not in this repository. Certbot renews on its
own and reloads nginx.

To convert existing certificates without touching the nginx configuration, one
site first:

```
% ansible-playbook -i hosts -K dns01.yml -e only_site=aaronbieber.art -e certbot_extra=--dry-run
% ansible-playbook -i hosts -K dns01.yml -e only_site=aaronbieber.art
% ansible-playbook -i hosts -K dns01.yml
```

## Home Automation Relay

I use a client/server pair I wrote in Go to relay home automation commands from
"the cloud" to my house. The various moving parts to the hosted side of that
system are configured in `ha_relay.yml`.

```
% ansible-playbook -i hosts -K ha_relay.yml
```

## Finger

A finger server (port 79) that serves the latest post from the status site, via
a systemd socket-activated responder. It reads the newest
`status.aaronbieber.com/htdocs/posts/*/post.txt` at request time (those files
are produced by the status Hugo build and uploaded with the rest of the site),
and answers with a placeholder message if the site or posts aren't there, so it
is safe to deploy before the status site exists on a new server.

```
% ansible-playbook -i hosts -K finger.yml
```

Remember that TCP port 79 must be open in the firewall and forwarded to the
web host.
