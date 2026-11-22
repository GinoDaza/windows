#!/usr/bin/env bash
# Claude Code Stop hook: Windows notification when Claude finishes.
# Only runs in sessions started with CLAUDE_NOTIFY=1 (see the claude-n alias).
[ -z "${CLAUDE_NOTIFY:-}" ] && exit 0

title="${PWD##*/}"
title="${title//\'/}"

powershell.exe -NoProfile -Command "
Add-Type -AssemblyName System.Windows.Forms
\$n = New-Object System.Windows.Forms.NotifyIcon
\$n.Icon = [System.Drawing.SystemIcons]::Information
\$n.Visible = \$true
\$n.ShowBalloonTip(5000, '$title', 'Claude Code finished working', 'Info')
Start-Sleep 6
\$n.Dispose()
" >/dev/null 2>&1
