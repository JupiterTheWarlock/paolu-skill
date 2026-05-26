#!/usr/bin/env bash
# paolu-skill: 浏览器数据扫描脚本
# 用途：检查浏览器数据目录是否存在及其大小
# 用法：bash scan_browser.sh [--json]

set -euo pipefail

OUTPUT_FORMAT="${1:-text}"
OS="$(uname -s 2>/dev/null || echo "Windows")"

if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
    echo "["
    FIRST=true
fi

scan_browser_dir() {
    local dir="$1"
    local browser="$2"

    [[ ! -d "$dir" ]] && return

    local total_size
    total_size=$(du -sh "$dir" 2>/dev/null | cut -f1 || echo "?")
    local file_count
    file_count=$(find "$dir" -type f 2>/dev/null | wc -l)

    local has_history="false"
    local has_cookies="false"
    local has_passwords="false"
    local has_bookmarks="false"

    for profile in "$dir"/Default "$dir"/"Profile "*; do
        [[ ! -d "$profile" ]] && continue
        [[ -f "$profile/History" ]] && has_history="true"
        [[ -f "$profile/Cookies" ]] && has_cookies="true"
        [[ -f "$profile/Login Data" ]] && has_passwords="true"
        [[ -f "$profile/Bookmarks" ]] && has_bookmarks="true"
    done

    for profile in "$dir"/*/; do
        [[ ! -d "$profile" ]] && continue
        [[ -f "${profile}places.sqlite" ]] && has_history="true" && has_bookmarks="true"
        [[ -f "${profile}cookies.sqlite" ]] && has_cookies="true"
        [[ -f "${profile}logins.json" ]] && has_passwords="true"
    done

    if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
        [[ "$FIRST" != true ]] && echo ","
        FIRST=false
        echo -n "  {\"browser\": \"$browser\", \"path\": \"$dir\", \"size\": \"$total_size\", "
        echo -n "\"file_count\": $file_count, "
        echo -n "\"has_history\": $has_history, \"has_cookies\": $has_cookies, "
        echo -n "\"has_passwords\": $has_passwords, \"has_bookmarks\": $has_bookmarks}"
    else
        echo "[BROWSER] $browser: $dir ($total_size, $file_count files)"
        echo "  History: $has_history | Cookies: $has_cookies | Passwords: $has_passwords | Bookmarks: $has_bookmarks"
    fi
}

case "$OS" in
    Darwin)
        scan_browser_dir "$HOME/Library/Application Support/Google/Chrome" "Chrome"
        scan_browser_dir "$HOME/Library/Application Support/Google/Chrome Beta" "Chrome Beta"
        scan_browser_dir "$HOME/Library/Application Support/Firefox" "Firefox"
        scan_browser_dir "$HOME/Library/Application Support/Microsoft Edge" "Edge"
        scan_browser_dir "$HOME/Library/Application Support/BraveSoftware/Brave-Browser" "Brave"
        scan_browser_dir "$HOME/Library/Application Support/Arc" "Arc"
        scan_browser_dir "$HOME/Library/Safari" "Safari"
        ;;
    Linux)
        scan_browser_dir "$HOME/.config/google-chrome" "Chrome"
        scan_browser_dir "$HOME/.config/chromium" "Chromium"
        scan_browser_dir "$HOME/.mozilla/firefox" "Firefox"
        scan_browser_dir "$HOME/.config/Microsoft Edge" "Edge"
        scan_browser_dir "$HOME/.config/BraveSoftware/Brave-Browser" "Brave"
        ;;
    Windows|MINGW*|MSYS*|CYGWIN*)
        LOCALAPPDATA_WIN="${LOCALAPPDATA:-$USERPROFILE/AppData/Local}"
        APPDATA_WIN="${APPDATA:-$USERPROFILE/AppData/Roaming}"
        LOCALAPPDATA_UX="$(cygpath -u "$LOCALAPPDATA_WIN" 2>/dev/null || echo "$LOCALAPPDATA_WIN")"
        APPDATA_UX="$(cygpath -u "$APPDATA_WIN" 2>/dev/null || echo "$APPDATA_WIN")"

        scan_browser_dir "$LOCALAPPDATA_UX/Google/Chrome/User Data" "Chrome"
        scan_browser_dir "$LOCALAPPDATA_UX/Google/Chrome Beta/User Data" "Chrome Beta"
        scan_browser_dir "$APPDATA_UX/Mozilla/Firefox" "Firefox"
        scan_browser_dir "$LOCALAPPDATA_UX/Microsoft/Edge/User Data" "Edge"
        scan_browser_dir "$LOCALAPPDATA_UX/BraveSoftware/Brave-Browser/User Data" "Brave"
        ;;
    *)
        echo "Unknown OS: $OS" >&2
        ;;
esac

if [[ "$OUTPUT_FORMAT" == "--json" ]]; then
    echo ""
    echo "]"
fi
