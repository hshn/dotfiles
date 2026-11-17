# Claude Code routed through CLIProxyAPI (Codex models).
claude-codex() {
  ANTHROPIC_BASE_URL=http://127.0.0.1:8317 \
  ANTHROPIC_AUTH_TOKEN="$CLIPROXYAPI_KEY" \
  ANTHROPIC_DEFAULT_OPUS_MODEL=gpt-6-sol \
  ANTHROPIC_DEFAULT_SONNET_MODEL=gpt-6-sol \
  ANTHROPIC_DEFAULT_HAIKU_MODEL=gpt-5.6-luna \
  CLAUDE_CODE_SUBAGENT_MODEL=gpt-6-sol \
  claude "$@"
}
