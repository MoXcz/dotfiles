o.window("^app-hush-desktop-MainKt$", {
  float = true,
  center = true,
  size = { 500, 840 },
  workspace = "special:hush silent",
})

o.bind("SUPER + U", "Toggle Hush", hl.dsp.workspace.toggle_special("hush"))
