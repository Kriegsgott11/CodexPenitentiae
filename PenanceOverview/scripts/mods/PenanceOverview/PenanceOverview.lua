local mod = get_mod("PenanceOverview")
local key = "po_summary"
local view = "PenanceOverviewView"
local hidden = setmetatable({}, {__mode = "k"})
local gold, green, ivory = {255,239,201,111}, {255,143,194,152}, {255,234,235,212}
local function percent(done, total)
  if total == 0 then return "—" end
  if done == total then return "100%" end
  return string.format("%.1f%%", math.min(99.9, 100 * done / total))
end

-- A local, single-visit preview. Never override the score or completion state.
local preview_pending = false
mod:command("codexpreview", mod:localize("preview"), function()
  preview_pending = true
  mod:echo(mod:localize("preview"))
end)

-- Select through the native menu. Its callback defers switching until the next
-- update, after the current widget has finished drawing.
local function open_category(owner,id)
  if owner._selected_top_option_key ~= key or owner._is_loading or
     owner._result_overlay or owner._switch_to_panel_index then return end
  local panel = owner._top_panel
  if not panel or not panel.set_selected_panel_index or not id then return end
  for slot,option in ipairs(owner._panel_options) do
    if option.key == "browser" then
      for index,category in ipairs(owner._category_button_config or {}) do
        if category.category_id == id then
          owner._penance_category_index = index
          panel:set_selected_panel_index(slot,true)
          return
        end
      end
    end
  end
end

local function build(categories,preview,owner)
  local UIWidget = require("scripts/managers/ui/ui_widget")
  local passes = {}
  local function add(kind, value, x,y,w,h,z,color,font,align)
    local style = {offset={x,y,30+z}, size={w,h}, horizontal_alignment="left", vertical_alignment="top"}
    if kind == "text" then
      style.font_type, style.font_size = "proxima_nova_bold", font
      style.text_horizontal_alignment, style.text_vertical_alignment = align or "left", "center"
      style.shrink_to_fit = true
      style.text_color = color
    else
      style.color = color
    end
    passes[#passes+1] = {pass_type=kind, value=value, style=style}
  end
  local function box(x,y,w,h,z,c)
    add("rect",nil,x,y,w,h,z,c)
  end
  local function texture(path,x,y,w,h,z,tint)
    add("texture","content/ui/materials/"..path,x,y,w,h,z,tint)
  end
  local white = {255,255,255,255}
  local function frame(x,y,w,h,z,tint)
    texture("frames/frame_tile_2px",x,y,w,h,z,tint)
  end
  local function gradient(x,y,w,h,z,tint)
    texture("gradients/gradient_vertical",x,y,w,h,z,tint)
  end
  local done,total = 0,0
  local rows = math.max(5,math.ceil(#categories/3))
  local step = 500 / rows

  -- The edges sit outside the content area, leaving room for the original tabs.
  box(158,181,1604,776,0,{187,9,20,17})
  gradient(158,181,1604,776,1,{106,22,42,31})
  frame(158,181,1604,776,2,{205,137,123,83})
  -- Keep both ends at native scale. Repeat only the central ornament.
  -- UV ranges below use the 1080-unit penance frame as a reference.
  local function rail(name,y,height,cut,period,repeats)
    local material = "content/ui/materials/frames/achievements/panel_main_"..name.."_frame"
    local x = 150
    local function section(first,last,width)
      add("texture_uv",material,x,y,width,height,3,white)
      passes[#passes].style.uvs = {{first/1080,0},{last/1080,1}}
      x = x + width
    end
    section(0,cut,cut)
    for i=1,repeats do
      local width = math.floor(i*540/repeats)-math.floor((i-1)*540/repeats)
      section(cut,cut+period,width)
    end
    section(cut,1080,1080-cut)
  end
  -- Leave the center open behind the shop plaque. Hide the joins under its tips.
  local function shoulder(x,u)
    add("texture_uv","content/ui/materials/frames/achievements/panel_main_top_frame",
        x,130,356,76,3,white)
    passes[#passes].style.uvs = {{u/1080,0},{(u+356)/1080,1}}
  end
  shoulder(150,0)
  shoulder(1414,724)
  texture("frames/premium_store/currency_upper",483,126,954,152,4,white)
  rail("lower",913,84,420,260,2)
  texture("effects/achievements/panel_main_lower_frame_candles_left",138,893,100,100,4,white)
  texture("effects/achievements/panel_main_lower_frame_candles_right",1678,897,100,100,4,white)

  for i,c in ipairs(categories) do
    local n,m = c.completed_count,c.total_count
    done,total = done+n,total+m
    local x,y = 198+514*((i-1)%3),290+math.floor((i-1)/3)*step
    local h = step-10
    local complete = m>0 and n==m
    local color = complete and gold or green
    local edge = complete and {164,162,142,91} or {195,108,158,127}
    local wash = complete and {62,111,93,48} or {85,54,113,85}
    box(x,y,496,h,3,{197,11,21,17})
    gradient(x,y,496,h,4,wash)
    frame(x,y,496,h,5,edge)
    local target,hit = c.category_id,"po_hit_"..i
    passes[#passes+1] = {
      pass_type="hotspot", content_id=hit, style_id=hit,
      content={pressed_callback=function() open_category(owner,target) end},
      style={offset={x,y,39},size={496,h},horizontal_alignment="left",vertical_alignment="top"},
    }
    frame(x,y,496,h,8,{230,243,212,137})
    passes[#passes].visibility_function=function(content)
      return content[hit] and content[hit].is_hover or false
    end
    -- Keep the category_button aspect ratio from the native penance view.
    local ih = math.min(55,h*0.61)
    local iw = ih*72/52
    add("texture",c.icon,x+51-iw/2,y+(h*0.71-ih)/2,iw,ih,6,ivory)
    local count = string.format("%d/%d",n,m)
    add("text",count,x+5,y+h*0.66,92,h*0.30,6,ivory,math.min(20,h*0.25),"center")
    box(x+100,y+h*0.20,1,h*0.60,5,edge)
    add("text",Localize(c.display_name),x+116,y+h*0.12,257,h*0.46,6,ivory,27)
    add("text",percent(n,m),x+376,y+h*0.12,100,h*0.46,6,color,27,"right")
    passes[#passes-1].style.no_wrap = true
    local bar_y = y+math.floor(h*0.68)
    box(x+115,bar_y-1,362,10,5,{240,5,10,8})
    if n>0 and m>0 then
      local width = 360*n/m
      box(x+116,bar_y, width,8,6,color)
      box(x+116,bar_y, width,1,7,{150,255,248,207})
      box(x+116,bar_y+6,width,2,7,{98,44,32,16})
    end
  end
  -- Match the native purchase view header, 45 units above the plaque bottom.
  add("text","CODEX PENITENTIAE",730,205,460,56,6,white,40,"center")
  local title = passes[#passes].style
  title.font_type = "machine_medium"
  title.material = "content/ui/materials/font_gradients/slug_font_gradient_gold"

  -- Align the solid base with the bottom edge of the red rail.
  local crest_y = 878
  texture("frames/crafting_recipe_top",744,crest_y,432,126,7,white)
  texture("effects/crafting_recipe_top_candles",744,crest_y,432,126,8,white)

  -- Mirror the decorated end of the native score label around the canvas center.
  -- Its text area sits higher than the center of the hanging ornaments.
  local label = "content/ui/materials/frames/achievements/achievements_label"
  local center_y = 827
  local u = 210 / 248
  local function half(x,first,last)
    add("texture_uv",label,x,783,210,110,5,white)
    passes[#passes].style.uvs = {{first,0},{last,1}}
  end
  half(750,0,u)
  half(960,u,0)

  local mastered = total > 0 and done == total
  if mastered or preview then
    -- A continuous shop rail behind the score plate hides both inner joins.
    -- The loops start 16 units down. Overlay them on the metal at rail_y - 5.
    local rail_y = 813
    local span = 668
    texture("frames/premium_store/offer_card_upper_golden_1",
            960-span/2,rail_y-15,span,30,4,white)
    local mount = passes[#passes].style
    mount.scale_to_material = true
    mount.material_values = {texture_size={span,30}}

    -- Use the shop material and its original 352:572 aspect ratio.
    local banner = "content/ui/materials/frames/premium_store/offer_card_best_value_banner"
    local function standard(cx,flip)
      add("texture_uv",banner,cx-56,rail_y-21,112,182,6,white)
      passes[#passes].style.uvs = flip and {{1,0},{0,1}} or {{0,0},{1,1}}
    end
    standard(666,false)
    standard(1254,true)
  end
  local wreath = string.char(238,129,129) -- U+E041
  for _,cx in ipairs({850,1070}) do
    add("text",wreath,cx-27,center_y-30,54,60,9,
        mastered and gold or ivory,mastered and 42 or 35,"center")
  end
  add("text",percent(done,total),880,center_y-30,160,60,9,mastered and gold or white,40,"center")
  return UIWidget.init("po_summary",UIWidget.create_definition(passes,"canvas"))
end

local function clear(self)
  if self._po_widget then
    for i,w in ipairs(self._widgets) do
      if w == self._po_widget then table.remove(self._widgets,i) break end
    end
    require("scripts/managers/ui/ui_widget").destroy(self._ui_renderer,self._po_widget)
    self._po_widget = nil
  end
end

mod:hook_safe(view,"_setup_top_panel",function(self)
  local options = self._panel_options
  for _,option in ipairs(options) do if option.key == key then return end end
  local index = #options+1
  options[index] = {
    key=key, display_name="po_summary",
    on_enter=function()
      clear(self)
      self._po_preview = preview_pending
      preview_pending = false
      self._po_failed = false
      local track = self._wintrack_element
      if track then
        hidden[track] = true
        track:set_handle_input(false)
      end
    end,
    on_exit=function()
      local track = self._wintrack_element
      if track then
        hidden[track] = nil
        track:set_handle_input(not self._result_overlay and not self._is_loading)
      end
      clear(self)
    end
  }
  self._top_panel:add_entry(mod:localize("tab"),function() self:_on_panel_option_pressed(index) end)
end)
mod:hook_safe(view,"_build_category_button_config",clear)
mod:hook_safe(view,"_handle_input",function(self)
  if self._selected_top_option_key == key and self._wintrack_element then
    hidden[self._wintrack_element] = true
    self._wintrack_element:set_handle_input(false)
  end
end)
mod:hook("ViewElementWintrack","draw",function(func,self,...)
  if not hidden[self] then return func(self,...) end
end)
mod:hook(view,"cb_on_switch_focus",function(func,self,...)
  if self._selected_top_option_key ~= key then return func(self,...) end
end)
-- Let the view render the summary with its own scale and animation.
mod:hook_safe(view,"_update_current_panel",function(self)
  if self._selected_top_option_key ~= key or self._po_widget or self._po_failed or self._is_loading then return end
  if not self._category_button_config or #self._category_button_config == 0 then return end
  self._po_failed = true
  self._po_widget = build(self._category_button_config,self._po_preview,self)
  table.insert(self._widgets,self._po_widget)
  self._po_failed = false
end)
