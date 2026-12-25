# Problems and what I learned

## 1. .gitignore did not cover Terraform files

**What broke:** I copied `.gitignore` from another project, but it only covered
Python files. My Terraform state and `terraform.tfvars` could have been pushed
to this public repo. Nothing was leaked.

**How I found it:** I read the file with `cat .gitignore` before my first commit
and saw that there were no Terraform entries.

**How I fixed it:** I added `.terraform/`, `*.tfstate`, `*.tfstate.*`,
`*.tfvars`, `tfplan` and `.env`. Then I ran `git status -u` and confirmed that
`terraform.tfvars` was not listed.

**How I stop it happening again:** I check `.gitignore` before the first commit
in every new project, and I run `git status` before every push.
