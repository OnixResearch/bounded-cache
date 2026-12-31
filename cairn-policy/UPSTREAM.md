# Cairn policy provenance

The local lifecycle policy is vendored from the reviewed Cairn source revision `94cf2c6ebcf2df56bab9db2abc27d8f140809290`.

The files in this directory are copies of `cairn-policy/*.ncl` from that revision. The local policy carries no field-level edits: the repository's `crates/` layout is covered by the canonical `cairn-default` traceability profile and single-crate source roots by the canonical `trellis-rust` profile.

The generated file `generated/cairn-policy.json` is the runtime input. Refresh it with the reviewed Cairn provider:

```sh
cairn policy export --root . --output cairn-policy/generated/cairn-policy.json
```

Then run policy freshness, lifecycle validation, lifecycle gates, and traceability checks.
