# The portal reads this secret through the KV v2 data endpoint.
# Keep this policy scoped to the single customer-portal secret.
path "kv/data/chefstack-portal-customer" {
  capabilities = ["read"]
}
