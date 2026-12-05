# Quick start {#quick_start}

This walks from a fresh Ubuntu server to a host with an applied profile. You need:

- `rookery` on your machine ([Install](#learn.start.install))
- A server with Ubuntu 24.04 on amd64 or arm64, 4 GiB free under `/var/lib`, and SSH as root with your key
- An Ubuntu machine to become a host, which you can log in to over SSH

### 1. Install the server {#install_the_server}

From your machine:

```bash
rookery server install root@203.0.113.10 --admin-email you@example.com
```

The install copies the program over and checks the server. Then it shows its plan and runs its steps, one line each. It makes the mesh's offline CA on your machine, in `~/.config/rookery/servers/203.0.113.10/`, and sends the server only the certificates it signs. The hub and the sign-in pages are on the server's public address, as `https://hub.203-0-113-10.sslip.io:7443` and `https://id.203-0-113-10.sslip.io`, with certificates from Let's Encrypt. Then it joins your machine to the mesh, for tunnels, and opens the sign-in page.

With a domain of your own, add `--domain cloud.example.com` and point `hub.cloud.example.com` and `id.cloud.example.com` at the server first. `--private` keeps the hub and the sign-in pages on the mesh only. [The edge](#learn.use.server.the_edge) has the other set-ups.

Add `--plan` to see the plan without changing anything. Running the install again is safe: each step checks first and changes only what is missing.
### 2. Sign in {#sign_in}

The install prints the login name of Zitadel's first admin, the user `admin` with the email address you gave. Its password is on the server:

```bash
ssh root@203.0.113.10 cat /var/lib/rookery/secrets/zitadel-admin-password
```

The browser opens Zitadel's sign-in page on the server. On a machine with no browser, or over SSH, sign in with a code instead: `rookery login --device`. With `--private`, the sign-in pages are on the mesh, and `rookery` prints a SOCKS5 proxy for the browser while the sign-in runs. Chromium takes it as `--proxy-server=socks5://127.0.0.1:PORT`.

The install's result ends with a `sparrow://connect` link. Open it to add the hub to the Sparrow desktop app.

Check that it worked:

```bash
rookery mesh status
rookery host list
```
### 3. Back up the offline CA {#back_up_the_offline_ca}

Copy the offline CA somewhere safe, such as a password manager or a USB stick:

```bash
rookery mesh ca export --server 203.0.113.10 --out ~/rookery-offline-ca
```

It signs the server's own certificate when that is renewed. Then check the server:

```bash
ssh root@203.0.113.10 rookery server status
```
### 4. Enrol a host {#enrol_a_host}

```bash
rookery host add dev-1 root@198.51.100.20 --type workstation
```

Rookery logs in over SSH this one time, copies the program over and runs `rookery host join` there with an invite. The host starts Nebula and rookeryd, which dials in to the hub. From then on no SSH is used. `rookery host list` shows it online.
### 5. Give it features and apply {#give_it_features_and_apply}

```bash
rookery profile features
rookery profile set dev-1 --feature workstation/desktop --feature workstation/toolchains --feature github/cli
rookery apply dev-1
```

`apply` follows the job until Ansible is done on the host. A later `rookery apply dev-1 --check` reports what would change.
### 6. Use it {#use_it}

```bash
rookery exec dev-1 -- uname -a
rookery session open dev-1 --terminal
rookery session attach dev-1 ID
rookery file put dev-1 ./notes.md notes.md
rookery logs dev-1 --unit rookeryd -n 20
```

## From the server's shell instead {#from_the_servers_shell_instead}

When you can only reach the server's console, install from there as root. With no other machine for the offline CA, choose one of two:

```bash
# Write the offline CA to a path, then move its key off the server.
curl -fsSL https://raw.githubusercontent.com/aiviarium/rookery/main/install.sh | sudo sh -s -- server --admin-email you@example.com --offline-ca-out /media/usb/rookery-ca

# Or keep both CAs on the server, for a lab.
curl -fsSL https://raw.githubusercontent.com/aiviarium/rookery/main/install.sh | sudo sh -s -- server --admin-email you@example.com --single
```

It ends with the hub's address and pin. On your machine, sign in with `rookery login --hub https://hub.ADDRESS.sslip.io:7443 --pin PIN`, or open the desktop link it prints. It also prints `rookery mesh join TOKEN`, an invite for your own machine that works once, for a day, for tunnels.

## One machine for everything {#one_machine_for_everything}

On a single big machine, add `--nest` to the install. The server is then also a nest, which makes Incus and Docker machines itself:

```bash
rookery server install root@203.0.113.10 --admin-email you@example.com --nest
rookery machine create web-1 --provisioner incus/container
```

## Next {#next}

- [The server](#learn.use.server): Status, doctor and the firewall.
- [Machines and provisioners](#learn.use.machines): Containers and VMs on a nest.
- [Plugins](#learn.use.plugins): Plugins from folders and git.
- [Access and sign-in](#learn.use.access): Access for other people.
