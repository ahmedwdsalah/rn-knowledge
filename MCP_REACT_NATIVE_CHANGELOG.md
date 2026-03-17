# React Native MCP Change Log

## Initial build

- Created `mcp_react_native_server.py` from the best `v2.1` MCP baseline.
- Tuned searchable roots for this repo (`docs`, `website`).
- Updated server identity to `react-native-knowledge-mcp`.
- Updated tool descriptions/examples for React Native docs paths.
- Kept semantic ranking + recall controls:
  - `rankingProfile`: `semantic_lite` / `balanced`
  - `recallMode`: `high_precision` / `high_recall`

## Validation

- MCP JSON-RPC smoke tests passed (`initialize`, `get_stats`, `search_docs`).
- Compile check passed (`py_compile`).
