# Validation performed

Commands were run from the EC2 instance's AWS Systems Manager Session Manager shell.

## Outbound internet connectivity

```bash
curl -I https://www.google.com
curl -I https://github.com
```

The Google test returned HTTP `200`, confirming successful outbound HTTPS connectivity at the time of the test.

## Nginx installation and service

```bash
sudo dnf update -y
sudo dnf install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx
sudo systemctl status nginx
```

Expected service state: `active (running)`.

## Local HTTP test

```bash
curl http://localhost
curl -I http://localhost
```

The local HTTP test returned `HTTP/1.1 200 OK`.

## Access method

- Administration: AWS Systems Manager Session Manager.
- Application check: local request from the EC2 instance (`localhost`).
- No public IP was assigned to the EC2 instance.
- No public ALB was created; the web page was not made publicly accessible.
