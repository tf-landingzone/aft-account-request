###############################################################################
# Account Request: prod-app-001
###############################################################################
# HOW TO REQUEST A NEW ACCOUNT:
#   1. Copy this file → rename to <account-name>.tf
#   2. Fill in all fields
#   3. Open a PR — AFT pipeline dry-runs the request
#   4. Merge to main → AFT vends the account via Control Tower
###############################################################################

module "prod_app_001" {
  source = "./modules/aft-account-request"

  # ── Control Tower parameters (required) ────────────────────────────────────
  control_tower_parameters = {
    AccountEmail = "aws+prod-app-001@acme.com"       # unique root email
    AccountName  = "prod-app-001"                     # unique account name

    # Must match an existing OU registered with Control Tower
    ManagedOrganizationalUnit = "Workloads-Prod (ou-xxxx-xxxxxxxx)"

    # SSO admin user for this account
    SSOUserEmail     = "platform-admin@acme.com"
    SSOUserFirstName = "Platform"
    SSOUserLastName  = "Admin"
  }

  # ── Account tags ───────────────────────────────────────────────────────────
  account_tags = {
    Environment = "production"
    Team        = "app-team-1"
    CostCenter  = "CC-5678"
    ManagedBy   = "aft"
  }

  # ── Change management (audit trail) ────────────────────────────────────────
  change_management_parameters = {
    change_requested_by = "Platform Team"
    change_reason       = "New production workload account for app-team-1"
  }

  # ── Custom fields passed to customization pipelines ────────────────────────
  custom_fields = {
    ou          = "workloads_prod"
    environment = "production"
    team        = "app-team-1"
  }

  # ── Which customization to apply (must match folder in aft-account-customizations)
  account_customizations_name = "prod-workload"
}
