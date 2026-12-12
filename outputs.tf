output "batch_accounts" {
  description = "Map (same keys as var.batch_accounts) of every output from each Batch accounts created -- see upstream module docs for the full shape."
  value       = module.batch_account
}

output "names" {
  description = "Name of every resource created by this module call, per input map and key: the generated org-standard name, or with name_override = true the entry's own name."
  value = {
    batch_accounts = local.batch_accounts_names
  }

  precondition {
    condition     = length(distinct(values(local.batch_accounts_names))) == length(local.batch_accounts_names)
    error_message = "Several entries of var.batch_accounts resolve to the same name. Give them distinct `instance` (or `workload`) values, or set name_override = true and name them yourself."
  }

  precondition {
    condition     = length(local.name_override_errors) == 0
    error_message = var.name_override ? "name_override = true takes every name as given, but these entries have none: ${join(", ", local.name_override_errors)}." : "name_override = false generates every name with terraform-azure-naming, but these entries set one: ${join(", ", local.name_override_errors)}. Remove it, or set name_override = true to use your own names."
  }
}
