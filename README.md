<h1 align="center">Microsoft Foundry Shenanigans</h1>

## Infrastructure

The Bicep configuration in `infra/main.parameters.json` creates a Microsoft
Foundry account and project in Sweden Central, with these model deployments:

| Deployment | Version | Purpose | Capacity units |
| --- | --- | --- | ---: |
| `text-embedding-3-large` | `1` | Text embeddings | 10 |
| `gpt-5.4` | `2026-03-05` | Chat and image understanding | 10 |
| `Microsoft-Decision-1.1` | `1` | Structured decisions | 1 |
| `gpt-5.4-mini` | `2026-03-17` | Smaller chat and vision model | 10 |
| `model-router` | `2025-11-18` | Select a supported chat model | 10 |

Deployments use Global Standard: requests may be processed outside Sweden or
the EU. Model usage is billed separately, and capacity is a rate limit, not a
spending cap. One router unit allows 1,000 tokens and 1 request per minute;
limits for other models can differ. The router uses **quality** mode and the
full available model pool; it ignores cost when choosing and may use models from
other providers.
The pool can change even without a router version change. Router requests incur
a routing fee plus the selected model's usage. Decision uses a separate
[Decision API](https://learn.microsoft.com/en-us/azure/foundry/foundry-models/how-to/use-foundry-models-microsoft-decision),
not the chat completions API.

The account has a public endpoint, Microsoft Entra ID authentication only, and
system-assigned identities. The signed-in user and project identity receive the
Foundry User role on the account. Model versions are configured to upgrade
when their current version expires; update the parameter file after an upgrade
before redeploying. The service's default safety settings apply.

The template also deploys a Log Analytics workspace (`PerGB2018`, 90-day
retention, 1 GB/day ingestion cap) and a workspace-based Application Insights
component connected to `proj-cookbook`. Trace ingestion uses Microsoft Entra ID
(`ProjectManagedIdentity` with local auth disabled on Application Insights):
both the project identity and the signed-in user receive `Monitoring Metrics
Publisher`, `Log Analytics Reader`, and `Privileged Monitoring Data Reader` on
Application Insights. For hosted agents, also assign `Monitoring Metrics
Publisher` to each agent's identity. Retention beyond 31 days incurs extra
Azure Monitor retention charges.

### Deploy

You need the Azure CLI with Bicep, an Azure subscription with quota for the
chosen models, and permission to create resources and role assignments.

```bash
az login
az account show
az group exists --name rg-cookbook
```

If `rg-cookbook` does not exist, create it:

```bash
az group create --name rg-cookbook --location swedencentral
```

If it already exists, confirm that it is the resource group you intend to use.
Then review the proposed deployment:

```bash
CALLER_OBJECT_ID=$(az ad signed-in-user show --query id --output tsv)
az deployment group what-if \
  --resource-group rg-cookbook \
  --template-file infra/main.bicep \
  --parameters @infra/main.parameters.json callerObjectId="$CALLER_OBJECT_ID"
```

Only after a successful review, create the resources:

```bash
az deployment group create \
  --resource-group rg-cookbook \
  --template-file infra/main.bicep \
  --parameters @infra/main.parameters.json callerObjectId="$CALLER_OBJECT_ID"
```

The account name uses `aif-cookbook-` plus a stable suffix derived from the
resource group; the project name is `proj-cookbook`. Azure can reject a model
deployment if its version, region, or requested quota is unavailable. A failed
deployment can leave resources already created; inspect the deployment before
retrying.
