-- cmd+k clears the terminal; the session picker moves to shift+cmd+k
rex.bind("cmd+k", "com.superlogical.terminal.clear")
rex.bind("shift+cmd+k", "session.switch")

-- tmux (~/.tmux.conf)
rex.bind("ctrl+t>ctrl+t", "pane.send_key", { key = "ctrl+t" })
rex.bind("ctrl+t>shift+'", "pane.split", { direction = "down" })
rex.bind("ctrl+t>shift+5", "pane.split", { direction = "right" })
rex.bind("ctrl+t>ctrl+h", "pane.balance")
rex.bind("ctrl+t>ctrl+v", "pane.balance")

-- tmux defaults
rex.bind("ctrl+t>c", "client.tab.new")
rex.bind("ctrl+t>n", "client.tab.next")
rex.bind("ctrl+t>p", "client.tab.previous")
for i = 1, 9 do
  rex.bind("ctrl+t>" .. i, "client.tab.goto", { index = i })
end
rex.bind("ctrl+t>z", "pane.zoom")
rex.bind("ctrl+t>x", "pane.close")
rex.bind("ctrl+t>[", "pane.copy_mode.enter")

-- Herdr (~/.config/herdr/config.toml)
rex.bind("ctrl+t>ctrl+b", "pane.focus", { direction = "left" })
rex.bind("ctrl+t>ctrl+n", "pane.focus", { direction = "down" })
rex.bind("ctrl+t>ctrl+p", "pane.focus", { direction = "up" })
rex.bind("ctrl+t>ctrl+f", "pane.focus", { direction = "right" })
rex.bind("ctrl+t>o", "pane.focus_next")
rex.bind("ctrl+t>v", "pane.split", { direction = "right" })
rex.bind("ctrl+t>-", "pane.split", { direction = "down" })
rex.bind("ctrl+t>shift+h", "pane.move", { direction = "left" })
rex.bind("ctrl+t>shift+j", "pane.move", { direction = "down" })
rex.bind("ctrl+t>shift+k", "pane.move", { direction = "up" })
rex.bind("ctrl+t>shift+l", "pane.move", { direction = "right" })
rex.bind("ctrl+t>k", "client.tab.close")
rex.bind("ctrl+t>tab", "client.navigate.back")
rex.bind("ctrl+t>s", "pane.new_floating")

-- Herdr resize mode (ctrl+t r, leave with escape or enter)
rex.mode("resize", { exclusive = true })
rex.bind("ctrl+t>r", "client.mode.enter", { name = "resize" })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
for key, direction in pairs({
  h = "left", j = "down", k = "up", l = "right",
  left = "left", down = "down", up = "up", right = "right",
  ["ctrl+b"] = "left", ["ctrl+n"] = "down", ["ctrl+p"] = "up", ["ctrl+f"] = "right",
}) do
  rex.bind("resize/" .. key, "pane.resize", { direction = direction })
end

-- Alacritty (~/.config/alacritty/alacritty.toml): shift+Return sends ESC CR (alt+enter)
rex.bind("shift+enter", "pane.send_key", { key = "alt+enter" })
