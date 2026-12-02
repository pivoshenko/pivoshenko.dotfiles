-- == Herdr ==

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

rex.bind("ctrl+b>shift+n", "client.tab.new")
rex.bind("ctrl+b>shift+r", "client.tab.rename")
rex.bind("ctrl+b>shift+x", "client.tab.close")
rex.bind("ctrl+b>shift+h", "client.tab.previous")
rex.bind("ctrl+b>shift+l", "client.tab.next")
rex.bind("ctrl+b>1", "client.tab.goto", { index = 1 })
rex.bind("ctrl+b>2", "client.tab.goto", { index = 2 })
rex.bind("ctrl+b>3", "client.tab.goto", { index = 3 })
rex.bind("ctrl+b>4", "client.tab.goto", { index = 4 })
rex.bind("ctrl+b>5", "client.tab.goto", { index = 5 })
rex.bind("ctrl+b>6", "client.tab.goto", { index = 6 })
rex.bind("ctrl+b>7", "client.tab.goto", { index = 7 })
rex.bind("ctrl+b>8", "client.tab.goto", { index = 8 })
rex.bind("ctrl+b>9", "client.tab.goto", { index = 9 })

rex.bind("ctrl+b>alt+n", "session.new")
rex.bind("ctrl+b>alt+r", "session.rename")
rex.bind("ctrl+b>alt+x", "session.close")
rex.bind("ctrl+b>alt+h", "session.previous")
rex.bind("ctrl+b>alt+l", "session.next")

rex.bind("ctrl+b>ctrl+h", "pane.move", { direction = "left" })
rex.bind("ctrl+b>ctrl+j", "pane.move", { direction = "down" })
rex.bind("ctrl+b>ctrl+k", "pane.move", { direction = "up" })
rex.bind("ctrl+b>ctrl+l", "pane.move", { direction = "right" })

rex.bind("ctrl+b>ctrl+r", "client.config.reload")

-- == Resize Mode ==

rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })
