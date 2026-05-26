#!/usr/bin/env bash
# paolu-skill: 凭证文件快速扫描脚本
# 用途：列出可能包含敏感信息的文件（只读不写，不做任何修改）
# 用法：bash scan_secrets.sh [--json]

set -euo pipefail

OUTPUT_FORMAT="${1:-text}"

if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
    echo "["
    FIRST=true
fi

SECRET_PATTERNS=(
    ".env"
    ".env.*"
    "credentials"
    "credentials.*"
    "secrets"
    "secrets.*"
    "*.pem"
    "*.key"
    "*.p12"
    "*.pfx"
    "*.token"
    "service-account*.json"
    ".netrc"
    "_netrc"
    "accessTokens.json"
    "azureProfile.json"
)

scan_credential_files() {
    local home_dir="${HOME:-$USERPROFILE}"
    if [[ "$(uname -s 2>/dev/null || echo "Windows")" == "Windows" ]]; then
        home_dir="$(cygpath -u "$USERPROFILE" 2>/dev/null || echo "$HOME")"
    fi

    for pattern in "${SECRET_PATTERNS[@]}"; do
        while IFS= read -r file; do
            if [[ -f "$file" ]]; then
                local size
                size=$(stat -c%s "$file" 2>/dev/null || stat -f%z "$file" 2>/dev/null || echo "?")
                local mtime
                mtime=$(stat -c%Y "$file" 2>/dev/null || stat -f%m "$file" 2>/dev/null || echo "?")
                if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
                    [[ "$FIRST" != true ]] && echo ","
                    FIRST=false
                    echo -n "  {\"path\": \"$file\", \"size\": \"$size\", \"mtime\": \"$mtime\"}"
                else
                    echo "[CRED] $file (size: ${size} bytes)"
                fi
            fi
        done < <(find "$home_dir" -maxdepth 4 -name "$pattern" -type f 2>/dev/null)
    done
}

scan_ssh_keys() {
    local ssh_dir="${HOME:-$USERPROFILE}/.ssh"
    [[ ! -d "$ssh_dir" ]] && return

    for keyfile in "$ssh_dir"/*; do
        [[ ! -f "$keyfile" ]] && continue
        local basename
        basename=$(basename "$keyfile")
        [[ "$basename" == *.pub || "$basename" == "known_hosts" || "$basename" == "config" || "$basename" == "authorized_keys" ]] && continue

        if grep -q "PRIVATE KEY" "$keyfile" 2>/dev/null; then
            if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
                [[ "$FIRST" != true ]] && echo ","
                FIRST=false
                echo -n "  {\"path\": \"$keyfile\", \"type\": \"ssh_private_key\"}"
            else
                echo "[SSH-KEY] $keyfile (PRIVATE KEY)"
            fi
        fi
    done
}

scan_directory() {
    local dir="$1"
    local label="$2"
    local priority="${3:-P2}"

    [[ ! -d "$dir" ]] && return

    local file_count
    file_count=$(find "$dir" -type f 2>/dev/null | wc -l)
    local total_size
    total_size=$(du -sh "$dir" 2>/dev/null | cut -f1 || echo "?")

    if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
        [[ "$FIRST" != true ]] && echo ","
        FIRST=false
        echo -n "  {\"path\": \"$dir\", \"label\": \"$label\", \"priority\": \"$priority\", \"file_count\": $file_count, \"total_size\": \"$total_size\"}"
    else
        echo "[$priority] $label: $dir ($file_count files, $total_size)"
    fi
}

scan_env() {
    local suspicious_env_vars
    suspicious_env_vars=$(env 2>/dev/null | grep -iE '(KEY|TOKEN|SECRET|PASSWORD|API|CREDENTIAL|AUTH|PRIVATE)' | grep -v '^\w*PATH=' || true)

    if [[ -n "$suspicious_env_vars" ]]; then
        if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
            [[ "$FIRST" != true ]] && echo ","
            FIRST=false
            local var_names
            var_names=$(echo "$suspicious_env_vars" | cut -d= -f1 | tr '\n' ',' | sed 's/,$//')
            echo -n "  {\"type\": \"env_vars\", \"variable_names\": \"$var_names\"}"
        else
            echo "[ENV] 环境变量中发现可疑项（变量名）："
            echo "$suspicious_env_vars" | cut -d= -f1 | while read -r var; do
                echo "  - $var"
            done
        fi
    fi
}

echo "=== Paolu Skill Secret Scanner ===" >&2
echo "Scanning home: ${HOME:-$USERPROFILE}" >&2
echo "" >&2

scan_credential_files
scan_ssh_keys
scan_env

for dir in \
    "$HOME/.ssh:P0:SSH配置" \
    "$HOME/.gnupg:P0:GPG密钥" \
    "$HOME/.aws:P0:AWS凭证" \
    "$HOME/.azure:P0:Azure凭证" \
    "$HOME/.config/gcloud:P0:GCP凭证" \
    "$HOME/.kube:P0:Kubernetes配置" \
    "$HOME/.docker:P1:Docker配置" \
    "$HOME/.claude:P2:Claude Code" \
    "$HOME/.cursor:P2:Cursor IDE" \
    "$HOME/.codex:P2:Codex CLI" \
    "$HOME/.continue:P2:Continue.dev" \
    "$HOME/.npm:P2:npm配置" \
    "$HOME/.gitconfig:P0:Git全局配置" \
    "$HOME/.git-credentials:P0:Git凭证" \
    "$HOME/.netrc:P0:netrc凭证" \
    "$HOME/.config/Code:P2:VS Code配置"; do
    IFS=':' read -r path priority label <<< "$dir"
    scan_directory "$path" "$label" "$priority"
done

if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
    echo ""
    echo "]"
fi
