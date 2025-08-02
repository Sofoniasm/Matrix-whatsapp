# Matrix-whatsapp

This project automates the deployment of a Matrix Synapse server and mautrix-whatsapp bridge on a Linode VM using Terraform and Docker Compose.

## Infrastructure Deployment (Terraform)

- Provisions a Linode Ubuntu server with your chosen specs.
- Sets the root password as defined in `terraform.tfvars`.
- Example usage:
  ```bash
  terraform init
  terraform apply
  # SSH with the password you set
  ssh root@<your_public_ip>
  ```

## Server Setup

1. **Install Docker & Docker Compose**
   ```bash
   sudo apt update
   sudo apt install -y docker.io docker-compose
   sudo systemctl enable --now docker
   ```

2. **Copy project files to server**
   ```bash
   scp -r ~/Desktop/matrix-whatsapp/whatsapp root@<your_public_ip>:/root/
   ```

3. **Start Matrix Synapse and mautrix-whatsapp**
   ```bash
   cd /root/whatsapp
   docker-compose up -d
   ```

4. **(Optional) Set up SSL with Let’s Encrypt**
   ```bash
   cd nginx
   bash init-letsencrypt.sh
   ```

5. **Access your Matrix homeserver**
   - Go to https://<your_domain> in your browser.

6. **Register admin user and test WhatsApp bridge**

## Notes
- All configuration (admin password, Linode token, etc.) is in `terraform/terraform.tfvars`.
- The root password is set at creation; change it in Linode if needed.
- For troubleshooting, see the README and comments in each config file.

---

For more details, see the official docs:
- [Matrix Synapse](https://matrix-org.github.io/synapse/latest/)
- [mautrix-whatsapp](https://docs.mau.fi/bridges/whatsapp/)
- [Linode Terraform Provider](https://registry.terraform.io/providers/linode/linode/latest/docs)
# mautrix-whatsapp
A Matrix-WhatsApp puppeting bridge based on [whatsmeow](https://github.com/tulir/whatsmeow).

## Documentation
All setup and usage instructions are located on [docs.mau.fi]. Some quick links:

[docs.mau.fi]: https://docs.mau.fi/bridges/go/whatsapp/index.html

* [Bridge setup](https://docs.mau.fi/bridges/go/setup.html?bridge=whatsapp)
  (or [with Docker](https://docs.mau.fi/bridges/general/docker-setup.html?bridge=whatsapp))
* Basic usage: [Authentication](https://docs.mau.fi/bridges/go/whatsapp/authentication.html)

### Features & Roadmap
[ROADMAP.md](ROADMAP.md) contains a general overview of what is supported by the bridge.

## Discussion
Matrix room: [#whatsapp:maunium.net](https://matrix.to/#/#whatsapp:maunium.net)
