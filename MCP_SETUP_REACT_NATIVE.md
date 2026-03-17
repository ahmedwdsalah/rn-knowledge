# React Native Knowledge MCP Setup

This repo includes a React Native-focused MCP server at:

- `mcp_react_native_server.py`

It is based on the best `v2.1` architecture (semantic-lite ranking + recall controls), tuned for this knowledge repo.

## Indexed scope

- `docs/**`
- `website/**`
- optional root files if present (`README.md`, `package.json`)

## Tools

- `list_docs`
- `search_docs`
  - `searchMode`: `both` (default), `path`, `content`
  - `rankingProfile`: `semantic_lite` (default), `balanced`
  - `recallMode`: `high_precision` (default), `high_recall`
- `read_doc`
- `get_stats`
- `resources/list`, `resources/read`

## Recommended defaults

- Quality-first: `rankingProfile="semantic_lite"`, `recallMode="high_precision"`
- Wide discovery: `rankingProfile="balanced"`, `recallMode="high_recall"`

## Add to Codex config

Add this block to `~/.codex/config.toml`:

```toml
[mcp_servers.react-native]
command = "python3"
args = ["/Users/ahmed/rn-knowledge/mcp_react_native_server.py"]
```

If your config uses `servers`:

```toml
[servers.react-native]
command = "python3"
args = ["/Users/ahmed/rn-knowledge/mcp_react_native_server.py"]
```

Restart Codex after saving config.
