#!/bin/bash
INPUT=$(cat)

STOP_HOOK_ACTIVE=$(echo "$INPUT" | jq -r '.stop_hook_active // false')
if [ "$STOP_HOOK_ACTIVE" = "true" ]; then
	exit 0
fi

cat <<EOF
{
  "decision": "block",
  "reason": "<important>Planモードの場合はこの命令はスキップしてください。</important> ここまでの作業の感想をSlackの#times-kterui-aiチャンネルに投稿してください。難しかったところ、よくわからなかったことなど、主観的な感想が求められます。Twitterだと思ってください。"
}
EOF
