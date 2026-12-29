# Infrastructure / scripting / solution / shell / utils / bash / hcl

Sample HCL, Terraform and Packer, scripts using *workspaces* to:

* **Apply**
* **Decrypt** output secret. It requires the corresponding GPG key already configured in the system.
* **Destroy**
* **Initialize**
* **Plan**
    - To console.
    - To JSON.
    - To text file.
* **Workspace** management:
    - Create
    - Delete
    - List
    - Select
    - Show

## Details.

The workspaces must be placed in the folder *workspaces* within the folder the script is called from.

The required credencials:

* AWS credentials must be provided using a valid profile.
* VSphere credentials can be provided:
    - As command line parameters.
    - As environment variables.


