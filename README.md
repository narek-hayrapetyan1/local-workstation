# Local Workstation Scaffolding & Configuration

This project uses Terraform with the `hashicorp/local` provider to scaffold a simulated local server environment, then uses Ansible with a local connection to configure permissions and application settings.

## Files

- `main.tf` provisions `./simulated_server/`, including `logs/`, `config/`, and `config/system_state.json`.
- `configure.yml` configures the local machine using `hosts: localhost` and `connection: local`.

## Run

```bash
terraform init
terraform apply -auto-approve
ansible-playbook configure.yml
```

## Idempotency test

Run the Ansible playbook again. It should not create duplicate files or fail:

```bash
ansible-playbook configure.yml
```

Run Terraform again. It should show no infrastructure changes:

```bash
terraform apply -auto-approve
```

## Verify

```bash
ls -la simulated_server
ls -la simulated_server/logs
cat simulated_server/config/system_state.json
cat simulated_server/config/app_settings.ini
```

## Cleanup

```bash
terraform destroy -auto-approve
```

Note: Terraform destroys the files it manages. Because Ansible creates `app_settings.ini`, remove it before destroy if your local provider cannot delete a non-empty directory on your platform:

```bash
rm -f simulated_server/config/app_settings.ini
terraform destroy -auto-approve
```
