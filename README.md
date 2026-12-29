# scripting-workshop

Behold the mighty scripting repository! A collection of utility scripts 
to ease daily tasks and free us from boredom and repetition.

Scripts are organized first by **language** (`bash`, `powershell`, 
`bat`), then by **environment/tooling** (`aws`, `hcl`, `k8s`, etc.).

> [!WARNING]
> **Security Note:** Some scripts intentionally output secrets.
 Credentials passed as command arguments may also appear in shell 
history or process listings, and external commands may log sensitive 
data. Run with care.

## Contents

- **bash** — Bash-oriented scripts
  - **ad**: Microsoft Active Directory
  - **aws**: Amazon Web Services
  - **docker**: Docker helpers
  - **gcloud**: Google Cloud Platform
  - **git**: Git utilities
  - **hcl**: HashiCorp Configuration Language (Terraform/Packer)
  - **k8s**: Kubernetes
  - **misc**: Everything else
- **bat** — Classic DOS/Windows batch files... Hell yeah!
  - **aws**: Amazon Web Services
- **powershell** — Cross-platform/Windows PowerShell scripts
  - **aws**: Amazon Web Services
  - **hcl**: HashiCorp Configuration Language

## Usage

Make Bash scripts executable before running:

```bash
chmod +x ./bash/<category>/<script>.sh
./bash/<category>/<script>.sh
