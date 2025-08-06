# Argo Workflow Demo

![Argo Workflow](docs/usage.png)

## Installation

Install Argo Workflow and ArgoCD using the setup.sh

```bash
# kind is a prerequisite
bash setup.sh
```

Install [Argo CLI](https://argo-workflows.readthedocs.io/en/latest/walk-through/argo-cli/)

Launch your first Argo Workflow
```bash
argo submit -n argo --watch https://raw.githubusercontent.com/argoproj/argo-workflows/main/examples/hello-world.yaml
```

Check status now on https://localhost:2746/workflows/argo

Launch your first custom Argo Workflow
```bash
# Submit any of the following
#
# Task the runs parallel jobs
argo submit -n argo --watch workflow/argo_parallel.yaml

# Task that pings multiple endpoints
argo submit -n argo --watch workflow/argo_ping.yaml

# Workflow that runs parallel jobs and pings after
argo submit -n argo --watch workflow/workflow_sequential.yaml

# Workflow that runs parallel jobs and pings at the same time
argo submit -n argo --watch workflow/workflow_dag.yaml
```

Check logs of your job
```bash
# List of submitted jobs
argo list -n argo

# Status of latest job
argo get -n argo @latest

# Logs of latest job
argo logs -n argo @latest
```

## Impressions

Argo Workflow UI
![Argo Workflow](docs/workflow.png)
Successful Job
![Argo Workflow](docs/success.png)
Failed Job
![Argo Workflow](docs/failed.png)
Reporting
![Argo Workflow](docs/reports.png)
Workflow Overview
![Argo Workflow](docs/workflow_overview.png)
