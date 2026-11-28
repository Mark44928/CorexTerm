# Cloudflared

Cloudflare Tunnel client for secure connections

**Package:** cloudflared  
**Author:** DevCoreX  
**Repository:** https://github.com/DevCoreXOfficial/core-termux  
**Official:** https://developers.cloudflare.com/cloudflare-one/connections/connect-networks  
**Type:** Networking tool (pkg)  
**License:** Apache 2.0 / Cloudflare License

## Description

Cloudflared creates secure tunnels from your local server to Cloudflare's edge network. It exposes local services to the internet through Cloudflare without opening firewall ports, providing DDoS protection and SSL/TLS encryption.

## Dependencies

- Installed via pkg

## Install

```bash
corex install dev --cloudflared
```

## Uninstall

```bash
corex uninstall dev --cloudflared
```

## Update

```bash
corex update dev --cloudflared
```

## Notes

- Command: `cloudflared`
- Requires Cloudflare account for tunnel setup
- Supports load balancing and failover

