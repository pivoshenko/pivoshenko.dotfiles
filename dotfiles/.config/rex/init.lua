-- == Herdr Prefix ==

rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

rex.bind("ctrl+b>d", "pane.split", { direction = "down" })
rex.bind("ctrl+b>r", "pane.split", { direction = "right" })
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>f", "pane.zoom")
rex.bind("ctrl+b>c", "pane.rename")
rex.bind("ctrl+b>tab", "pane.focus_next")
rex.bind("ctrl+b>shift+tab", "pane.focus_previous")
rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+b>n", "client.mode.enter", { name = "resize" })
rex.bind("ctrl+b>[", "pane.copy_mode.enter")

rex.bind("ctrl+b>shift+n", "client.tab.new")
rex.bind("ctrl+b>shift+r", "client.tab.rename")
rex.bind("ctrl+b>shift+x", "client.tab.close")
rex.bind("ctrl+b>shift+h", "client.tab.previous")
rex.bind("ctrl+b>shift+l", "client.tab.next")
for i = 1, 9 do
  rex.bind("ctrl+b>" .. i, "client.tab.goto", { index = i })
end

rex.bind("ctrl+b>alt+n", "session.new")
rex.bind("ctrl+b>alt+r", "session.rename")
rex.bind("ctrl+b>alt+x", "session.close")
rex.bind("ctrl+b>alt+h", "session.previous")
rex.bind("ctrl+b>alt+l", "session.next")

rex.bind("ctrl+b>ctrl+h", "pane.move", { direction = "left" })
rex.bind("ctrl+b>ctrl+j", "pane.move", { direction = "down" })
rex.bind("ctrl+b>ctrl+k", "pane.move", { direction = "up" })
rex.bind("ctrl+b>ctrl+l", "pane.move", { direction = "right" })

-- Rex has no next or previous agent action, so Herdr's agent keys open the activity picker
rex.bind("ctrl+b>ctrl+p", "pane.view_activity")
rex.bind("ctrl+b>ctrl+n", "pane.view_activity")

rex.bind("ctrl+b>ctrl+r", "client.config.reload")

-- == Herdr App ==

rex.bind("cmd+t", "client.tab.new")
rex.bind("cmd+w", "client.tab.close")
rex.bind("ctrl+tab", "client.tab.next")
rex.bind("ctrl+shift+tab", "client.tab.previous")
rex.bind("cmd+shift+]", "client.tab.next")
rex.bind("cmd+shift+[", "client.tab.previous")
rex.bind("f2", "client.tab.rename")
for i = 1, 9 do
  rex.bind("cmd+" .. i, "client.tab.goto", { index = i })
end

rex.bind("cmd+n", "session.new")
rex.bind("cmd+alt+]", "session.next")
rex.bind("cmd+alt+[", "session.previous")
rex.bind("shift+f2", "session.rename")

rex.bind("cmd+d", "pane.split", { direction = "right" })
rex.bind("cmd+shift+d", "pane.split", { direction = "down" })
rex.bind("cmd+shift+w", "pane.close")
rex.bind("cmd+shift+enter", "pane.zoom")
for _, dir in ipairs{ "left", "right", "up", "down" } do
  rex.bind("cmd+alt+" .. dir, "pane.focus", { direction = dir })
  rex.bind("cmd+alt+shift+" .. dir, "pane.move", { direction = dir })
end

rex.bind("cmd+p", "pane.go_to")
rex.bind("cmd+shift+p", "client.palette.toggle")
rex.bind("cmd+,", "client.settings")
rex.bind("cmd+b", "client.sidebar.toggle")

-- == Terminal ==

rex.bind("alt+left", "pane.send_key", { key = "alt+b" })
rex.bind("alt+right", "pane.send_key", { key = "alt+f" })
rex.bind("alt+backspace", "pane.send_key", { key = "ctrl+w" })
rex.bind("cmd+left", "pane.send_key", { key = "ctrl+a" })
rex.bind("cmd+right", "pane.send_key", { key = "ctrl+e" })
rex.bind("cmd+backspace", "pane.send_key", { key = "ctrl+u" })

-- == Resize Mode ==

rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
