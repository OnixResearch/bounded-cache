# Typed Lattice DAG: bounded-cache-core Verus + Vermilion Verification Gate
#   cargo-core-tests -> vermilion-kernel-proofs -> vein-verus-lean-audit
#
# Validate:  lattice import --check workflows/verify-core.ncl
# Import:    lattice import workflows/verify-core.ncl
# Run:       lattice run bounded-cache-verify-core --allow-local-effects \
#              --env VRML_BIN="$HOME/git/vermilion/scripts/vrml" --env VEIN_BIN="vein"
let Port = { id | Number, label | String, type_tag | String } in
let Node = {
  id | Number,
  label | String,
  x | Number,
  y | Number,
  input_ports | Array Port,
  output_ports | Array Port,
} in
let Edge = { source | Number, target | Number } in
let EnvVar = { key | String, value | String } in
let SecretEnvVar = {
  name | String,
  provider | String,
  key | String,
  field | Array String,
} in
let NodeConfig = {
  node_id | Number,
  kind | String,
  command | String,
  cwd | Array String,
  env | Array EnvVar,
  secret_env | Array SecretEnvVar,
  http_method | String,
  url | String,
  headers | Array EnvVar,
  body | Array String,
  file_operation | String,
  file_path | String,
  file_content | Array String,
  overwrite | Bool,
  allowed_roots | Array String,
  timeout_secs | Number,
  pipe_stdin | Bool,
} in
let Meta = {
  name | String,
  description | String,
  created | String,
  modified | String,
} in
let Workflow = {
  meta | Meta,
  nodes | Array Node,
  edges | Array Edge,
  configs | Array NodeConfig,
} in

let verify_env = [
  { key = "VRML_BIN", value = "vrml" },
  { key = "VEIN_BIN", value = "vein" },
  { key = "VERIFY_OUT", value = "target/vermilion-verify" },
] in

let shell_node = fun n name =>
  {
    id = n,
    label = name,
    x = (n - 1) * 260,
    y = 0,
    input_ports = [{ id = 10 * n, label = "stdin", type_tag = "string" }],
    output_ports = [
      { id = 10 * n + 1, label = "stdout", type_tag = "string" },
      { id = 10 * n + 2, label = "stderr", type_tag = "string" },
      { id = 10 * n + 3, label = "exit", type_tag = "exitcode" },
    ],
  }
in
let chain = fun from to => { source = 10 * from + 1, target = 10 * to } in
let shell_config = fun n timeout script =>
  {
    node_id = n,
    kind = "shell",
    command = script,
    cwd = [],
    env = verify_env,
    secret_env = [],
    http_method = "",
    url = "",
    headers = [],
    body = [],
    file_operation = "",
    file_path = "",
    file_content = [],
    overwrite = false,
    allowed_roots = [],
    timeout_secs = timeout,
    pipe_stdin = n > 1,
  }
in

let cargo_core_tests = 1 in
let vermilion_kernel_proofs = 2 in
let vein_verus_lean_audit = 3 in

(
  {
    meta = {
      name = "bounded-cache-verify-core",
      description = "Run bounded-cache-core unit tests, kernel-check Verus proofs via Vermilion (Lean 4), and audit Verus/Lean seams with Vein.",
      created = "2026-12-13T19:56:00Z",
      modified = "2026-12-13T19:56:00Z",
    },
    nodes = [
      shell_node cargo_core_tests "cargo-core-tests",
      shell_node vermilion_kernel_proofs "vermilion-kernel-proofs",
      shell_node vein_verus_lean_audit "vein-verus-lean-audit",
    ],
    edges = [
      chain cargo_core_tests vermilion_kernel_proofs,
      chain vermilion_kernel_proofs vein_verus_lean_audit,
    ],
    configs = [
      shell_config cargo_core_tests 600 m%"
        set -eu
        cargo test --all-targets
        printf 'cargo_tests=ok\n'
      "%,
      shell_config vermilion_kernel_proofs 1800 m%"
        set -eu
        mkdir -p "$VERIFY_OUT"
        export PATH="$HOME/.elan/bin:$PATH"
        if [ -n "${NIX_LD_LIBRARY_PATH:-}" ]; then
          export LD_LIBRARY_PATH="${LD_LIBRARY_PATH:+$LD_LIBRARY_PATH:}$NIX_LD_LIBRARY_PATH"
        fi
        "$VRML_BIN" run verification bounds_proofs.rs > "$VERIFY_OUT/vermilion.log" 2>&1
        printf 'vermilion_kernel=ok\n'
      "%,
      shell_config vein_verus_lean_audit 600 m%"
        set -eu
        mkdir -p "$VERIFY_OUT"
        "$VEIN_BIN" --json --lang rust,lean --blocks . > "$VERIFY_OUT/vein-audit.json"
        printf 'vein_audit=%s\n' "$VERIFY_OUT/vein-audit.json"
      "%,
    ],
  }
) | Workflow
