# LIB.SH is a collection of premade actions.sh actions

# Deploy to Cloudflare with Wrangler
#   step \
#     use: wrangler/deploy \
#     apiToken: "$CLOUDFLARE_API_TOKEN" \
#     accountId: "$CLOUDFLARE_ACCOUNT_ID" \
#     env: "prod" \
#     dir: "web"
wrangler/deploy() {
  local env="" dir="." api_token="" account_id=""
  while [ $# -gt 0 ]; do
    case "$1" in
      env) env="$2"; shift 2 ;;
      dir)         dir="$2"; shift 2 ;;
      apiToken)    api_token="$2"; shift 2 ;;
      accountId)   account_id="$2"; shift 2 ;;
      *)           shift 2 ;;
    esac
  done

  local env_flag=""
  [ -n "$env" ] && env_flag="--env $(printf '%q' "$environment")"

  cd "$dir"
  CLOUDFLARE_API_TOKEN="$api_token" \
  CLOUDFLARE_ACCOUNT_ID="$account_id" \
    npx wrangler deploy $env_flag
}
