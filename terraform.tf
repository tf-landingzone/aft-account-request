###############################################################################
# aft-account-request — Required terraform block
# AFT's CodePipeline watches this repo. Any push to main triggers account vending.
###############################################################################
terraform {
  required_version = ">= 1.5"
}
