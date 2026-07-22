#!/bin/zsh
# launchd wrapper for daily JP creator top-analysis (09:00 KST)
# Runs jp-creator-top-analysis skill (defaults to previous day) headlessly
# and posts the result directly to #global-japan (no draft/review step).

export PATH="/Users/tpc/.local/bin:/usr/local/bin:/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin"
export HOME="/Users/tpc"

cd /Users/tpc || exit 1

/Users/tpc/.local/bin/claude --dangerously-skip-permissions -p "/jp-creator-top-analysis 스킬로 전날 기준 분석을 실행하고, 완료되면 결과를 #global-japan 채널(C01LRLHJ1RU)에 mcp__claude_ai_Slack__slack_send_message로 바로 전송해(초안 아님, 확인 절차 없이 바로 보낼 것)."
