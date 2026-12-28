return {
  run = function()
    local path = "PenanceOverview/scripts/mods/PenanceOverview/PenanceOverview"
    new_mod("PenanceOverview", {
      mod_script = path,
      mod_data = path .. "_data",
      mod_localization = path .. "_localization",
    })
  end
}
