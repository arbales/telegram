# NGINX Configuration for Fax Service

## Installation

1. Include the configuration in your main NGINX config:

```bash
# Add to your nginx.conf server block or include the file
sudo cp nginx-fax.conf /usr/local/etc/nginx/servers/fax.conf
```

Or manually add the contents of `nginx-fax.conf` to your existing server block in `/usr/local/etc/nginx/nginx.conf`.

2. Test the NGINX configuration:

```bash
sudo nginx -t
```

3. Reload NGINX:

```bash
sudo nginx -s reload
```

## Access

The fax service will be available at:
- `http://yourdomain.com/fax` - Main fax form
- `http://yourdomain.com/fax/send` - Form submission endpoint

## How it works

- Requests to `/fax` are proxied to `http://localhost:5011`
- The `/fax` prefix is stripped before forwarding to the backend
- Static assets (CSS, fonts, compiled SCSS) are cached appropriately
- WebSocket support is enabled for HTMX functionality

## Testing locally

After starting the fax service and configuring NGINX:

```bash
curl http://localhost/fax
```

Should return the fax form HTML.
