# LaunchDaemon Installation Instructions

## Install the service

1. Copy the plist file to LaunchDaemons directory:
```bash
sudo cp com.fax.service.plist /Library/LaunchDaemons/
```

2. Set proper permissions:
```bash
sudo chown root:wheel /Library/LaunchDaemons/com.fax.service.plist
sudo chmod 644 /Library/LaunchDaemons/com.fax.service.plist
```

3. Load the service:
```bash
sudo launchctl load /Library/LaunchDaemons/com.fax.service.plist
```

## Manage the service

Start the service:
```bash
sudo launchctl start com.fax.service
```

Stop the service:
```bash
sudo launchctl stop com.fax.service
```

Unload the service:
```bash
sudo launchctl unload /Library/LaunchDaemons/com.fax.service.plist
```

Check if running:
```bash
sudo launchctl list | grep fax
```

## View logs

Standard output:
```bash
tail -f /Users/austin/Workspace/fax/logs/fax-service.log
```

Error output:
```bash
tail -f /Users/austin/Workspace/fax/logs/fax-service-error.log
```

## Access the service

Once running, the fax service will be available at:
http://localhost:5011
