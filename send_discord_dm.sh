#!/bin/bash
# ============================================================
# Argos — Discord Delivery Script
# Usage: bash send_discord_dm.sh "Your message here"
#
# Sends to:
#   1. DM to you (RECIPIENT_ID)
#   2. Server channel (SERVER_CHANNEL_ID) — set to "" to disable
#
# Reads bot token from .discord_token in the same directory.
# Splits messages longer than 1900 chars into multiple posts.
#
# SETUP REQUIRED:
#   1. Replace RECIPIENT_ID with your Discord user ID
#      → Discord Settings → Advanced → Developer Mode ON
#      → Right-click your username → Copy User ID
#
#   2. Replace SERVER_CHANNEL_ID with your channel ID (or set to "")
#      → Right-click a channel → Copy Channel ID
#
#   3. Create a .discord_token file in the same folder as this script
#      containing only your bot token (no quotes, no newline needed).
#      Keep that file private — never share it.
#
# See SETUP-GUIDE.md → Discord Bot Setup for full instructions.
# ============================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TOKEN_FILE="$SCRIPT_DIR/.discord_token"

# --- Delivery targets --- EDIT THESE ---
RECIPIENT_ID="YOUR_DISCORD_USER_ID_HERE"     # Your Discord user ID (for DM)
SERVER_CHANNEL_ID=""                           # Channel ID for server posting — leave "" for DM only

# --- Read token ---
if [ ! -f "$TOKEN_FILE" ]; then
  echo "❌ Error: Bot token not found at $TOKEN_FILE" >&2
  echo "   Create a file called .discord_token in your Argos folder containing only your bot token." >&2
  exit 1
fi

TOKEN=$(cat "$TOKEN_FILE" | tr -d '[:space:]')

if [ -z "$TOKEN" ]; then
  echo "❌ Error: Bot token file is empty." >&2
  exit 1
fi

# --- Message content ---
MESSAGE="${1:-}"
if [ -z "$MESSAGE" ]; then
  MESSAGE=$(cat)
fi

if [ -z "$MESSAGE" ]; then
  echo "❌ Error: No message provided." >&2
  echo "   Usage: bash send_discord_dm.sh \"Your message\"" >&2
  exit 1
fi

# ============================================================
# Function: send_to_channel
# Posts a message (with chunking) to a given channel ID
# ============================================================
send_to_channel() {
  local CHANNEL_ID="$1"
  local MSG="$2"
  local LABEL="$3"

  local CHUNK_SIZE=1900
  local MSG_LEN=${#MSG}
  local OFFSET=0
  local PART=1

  while [ $OFFSET -lt $MSG_LEN ]; do
    CHUNK="${MSG:$OFFSET:$CHUNK_SIZE}"
    OFFSET=$((OFFSET + CHUNK_SIZE))

    JSON_CHUNK=$(python3 -c "import sys,json; print(json.dumps(sys.argv[1]))" "$CHUNK" 2>/dev/null)

    SEND_RESPONSE=$(curl -s -X POST "https://discord.com/api/v10/channels/$CHANNEL_ID/messages" \
      -H "Authorization: Bot $TOKEN" \
      -H "Content-Type: application/json" \
      -d "{\"content\": $JSON_CHUNK}")

    ERROR=$(echo "$SEND_RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('message',''))" 2>/dev/null)
    if [ -n "$ERROR" ] && [ "$ERROR" != "None" ]; then
      echo "❌ Error sending to $LABEL (part $PART): $ERROR" >&2
      return 1
    fi

    PART=$((PART + 1))
  done

  echo "✅ Sent to $LABEL."
  return 0
}

# ============================================================
# 1. DM delivery
# ============================================================
DM_CHANNEL_RESPONSE=$(curl -s -X POST "https://discord.com/api/v10/users/@me/channels" \
  -H "Authorization: Bot $TOKEN" \
  -H "Content-Type: application/json" \
  -d "{\"recipient_id\": \"$RECIPIENT_ID\"}")

DM_CHANNEL_ID=$(echo "$DM_CHANNEL_RESPONSE" | python3 -c "import sys,json; d=json.load(sys.stdin); print(d.get('id',''))" 2>/dev/null)

if [ -z "$DM_CHANNEL_ID" ]; then
  echo "❌ Error: Could not open DM channel." >&2
  echo "   Discord response: $DM_CHANNEL_RESPONSE" >&2
else
  send_to_channel "$DM_CHANNEL_ID" "$MESSAGE" "DM"
fi

# ============================================================
# 2. Server channel delivery (only if SERVER_CHANNEL_ID is set)
# ============================================================
if [ -n "$SERVER_CHANNEL_ID" ]; then
  send_to_channel "$SERVER_CHANNEL_ID" "$MESSAGE" "server channel"
else
  echo "ℹ️  Server channel not configured — DM only."
fi
