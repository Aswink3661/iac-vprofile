---
name: apply-infra
description: Redeploy the vprofile infra through the "Vprofile IAC" GitHub Actions workflow - push a terraform change to stage, wait for the plan, open and merge a PR to main, and watch the apply.
disable-model-invocation: true
---

In this repository, redeploy the vprofile infra through the "Vprofile IAC" GitHub Actions workflow:

1. Check out the stage branch, pull origin/stage, and merge origin/main into it so both branches are in sync.
2. Append one "##" line to the end of terraform/terraform.tf, commit it with the message "Apply infra", and push to origin stage.
3. Wait for the Vprofile IAC run for that commit on stage to finish. If it fails, stop and show me why. Otherwise report its "Plan:" line.
4. Create a pull request from stage to main titled "Apply infra". Wait for its Vprofile IAC check to finish. If it fails, stop. If the plan would change or destroy anything (anything other than "N to add, 0 to change, 0 to destroy"), stop and ask me before merging.
5. Merge the pull request with a merge commit.
6. Wait for the Vprofile IAC run on main to finish (the apply takes about 20-30 minutes). Report each step's result, then confirm the EKS cluster vprofile-action in ap-south-2 is ACTIVE and the nginx-ingress Service in namespace nginx-ingress has a load balancer hostname.
