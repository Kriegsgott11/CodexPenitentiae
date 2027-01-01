local hooks={}
local mod={hook=function(_,cls,name,f) hooks[name]=f end,localize=function(_,s)return s end}
mod.hook_safe=mod.hook
function mod:command(name) assert(name~="codexpreview", "Removed preview command registered") end
function get_mod() return mod end
function Localize(s) return s end
package.loaded["scripts/managers/ui/ui_widget"]={init=function(n,p)return p end,create_definition=function(p,id)assert(id=="canvas") return p end,destroy=function() end}
function new_mod(n,p)
 for _,path in pairs(p) do dofile(path..".lua") end
end
dofile("PenanceOverview/PenanceOverview.mod").run()
local cb
local v={_panel_options={{},{}},_widgets={},_top_panel={add_entry=function(_,s,f)cb=f end},_on_panel_option_pressed=function(s,i) assert(i==3) end,_wintrack_element={set_handle_input=function(s,e)s.enabled=e end}}
hooks._setup_top_panel(v)
hooks._setup_top_panel(v)
assert(#v._panel_options==3)
cb()
local option=v._panel_options[3]
local function check(w,expected,completed)
 local flags,rails={},{}
 for _,p in ipairs(w) do
  if p.value=="content/ui/materials/frames/premium_store/offer_card_upper_golden_1" then table.insert(rails,p.style) end
  if type(p.value)=="string" and p.value:find("best_value_banner") then
   local a=p.style
   assert(a.size[1]/a.size[2]==352/572)
   table.insert(flags,a)
  end
 end
 assert(#flags==expected)
 assert(#rails==expected/2)
 if expected==2 then
  local r=rails[1]
  assert(r.offset[1]+r.size[1]/2==960 and r.material_values.texture_size[1]==r.size[1])
  for _,f in ipairs(flags) do
   local x=f.offset[1]+56
   assert(math.abs(x-960)==294 and x-24>=r.offset[1] and x+24<=r.offset[1]+r.size[1])
   assert(f.offset[2]+16==r.offset[2]+10 and f.offset[3]>r.offset[3])
  end
  assert(flags[1].offset[1]+flags[2].offset[1]+112==1920)
  assert(flags[1].uvs[1][1]==0 and flags[2].uvs[1][1]==1)
 end
 assert(w[#w].style.text_color[4]==(completed and 111 or 255))
end
for _,test in ipairs({{15,147,147,60,60,"100%"},{15,800,800,56,58,"99.8%"},{12,1,1,1,3,"50.0%"},{15,1,1,3,3,"100%"},{16,0,0,0,0,"—"},{15,0,0,9999,10000,"99.9%"}}) do
 v._category_button_config={}
 for i=1,test[1] do
  local a=i==1 and test[2] or i==2 and test[4] or 0
  local b=i==1 and test[3] or i==2 and test[5] or 0
  table.insert(v._category_button_config,{completed_count=a,total_count=b,display_name="category",icon="test"})
 end
 v._selected_top_option_key=option.key
 option.on_enter()
 assert(not v._wintrack_element.enabled)
 hooks._update_current_panel(v)
 hooks._update_current_panel(v)
 assert(#v._widgets==1)
 local w=v._widgets[1]
 local rails={}
 for _,pass in ipairs(w) do
  if pass.pass_type=="texture_uv" and pass.value:find("lower_frame") then
   local a=pass.style
   local first,last=a.uvs[1][1],a.uvs[2][1]
   assert(first>=0 and first<last and last<=1)
   assert((rails[pass.value] or 150)==a.offset[1])
   rails[pass.value]=a.offset[1]+a.size[1]
   if first==0 or last==1 then assert(math.abs((last-first)*1080-a.size[1])<0.001) end
  end
 end
 local count=0
 for _,finish in pairs(rails) do assert(finish==1770) count=count+1 end
 assert(count==1)
 local icons=0; for _,pass in ipairs(w) do if pass.value=="test" then icons=icons+1; assert(math.abs(pass.style.size[1]/pass.style.size[2]-72/52)<0.001) end end; assert(icons==test[1])
 local title
 local counts,laurels,crest=0,0,0
 for _,pass in ipairs(w) do
  if pass.value=="CODEX PENITENTIAE" then title=pass end
  if pass.value==utf8.char(0xE041) then laurels=laurels+1; assert(pass.style.text_color[4]==(test[6]=="100%" and 111 or 212)) end
  if pass.value=="content/ui/materials/frames/crafting_recipe_top" then crest=crest+1; assert(pass.style.size[1]/pass.style.size[2]==480/140) end
  if pass.pass_type=="text" and pass.value:match("^%d+/%d+$") then
   counts=counts+1
   local c=v._category_button_config[counts]
   assert(pass.value==c.completed_count.."/"..c.total_count)
   assert(pass.style.offset[2]+pass.style.size[2]<788)
  end
 end
 assert(crest==1 and counts==test[1] and laurels==2)
  assert(title.value=="CODEX PENITENTIAE" and title.style.font_type=="machine_medium")
 assert(title.style.material:find("slug_font_gradient_gold"))
 local plaque, sides=0,0
 for _,p in ipairs(w) do
  local s=p.style
  if p.value=="content/ui/materials/frames/premium_store/currency_upper" then
   plaque=plaque+1
   assert(s.size[1]==954 and s.size[2]==152 and s.offset[1]+477==960)
   assert(s.offset[2]+107==title.style.offset[2]+28)
  elseif p.pass_type=="texture_uv" and p.value:find("top_frame") then
   sides=sides+1
   assert(math.abs((s.uvs[2][1]-s.uvs[1][1])*1080-s.size[1])<0.001)
  end
  assert(p.value~="content/ui/materials/dividers/skull_center_02")
 end
 assert(plaque==1 and sides==2)
 local layers=0
 for _,p in ipairs(w) do
  assert(p.value~="content/ui/materials/dividers/horizontal_frame_big_lower")
  if type(p.value)=="string" and p.value:find("crafting_recipe_top") then
   local a=p.style
   assert(a.offset[2]==878 and a.offset[2]+a.size[2]==1004 and a.offset[1]+a.size[1]/2==960)
   layers=layers+1
  end
 end
 assert(layers==2)
 local halves={}
 for _,p in ipairs(w) do
  if p.value=="content/ui/materials/frames/achievements/achievements_label" then table.insert(halves,p.style) end
 end
 assert(#halves==2 and halves[1].offset[1]+halves[1].size[1]==960 and halves[2].offset[1]==960)
 assert(halves[1].uvs[2][1]==halves[2].uvs[1][1] and halves[2].uvs[2][1]==0)
 assert(w[#w].value==test[6])
 check(w,test[6]=="100%" and 2 or 0,test[6]=="100%")
 local score=w[#w].style; assert(score.offset[2]+score.size[2]/2==827 and score.font_size==40 and score.offset[1]+score.size[1]/2==960)
 for _,p in ipairs(w) do local s=p.style assert(s.offset[1]+s.size[1]<=1920 and s.offset[2]+s.size[2]<=1080) end
 option.on_exit()
 assert(#v._widgets==0 and v._wintrack_element.enabled)
 print("OK",test[1],test[6])
end

-- Rebuild the same view as the available penances change between visits.
local category=v._category_button_config[2]
for _,done in ipairs({9999,10000,9999}) do
 category.completed_count=done
 local complete=done==category.total_count
 option.on_enter()
 hooks._update_current_panel(v)
 local w=v._widgets[1]
 assert(w[#w].value==(complete and "100%" or "99.9%"))
 check(w,complete and 2 or 0,complete)
 option.on_exit()
end
print("OK banners follow real progress across visits")

-- The game owns the renderer. Here we exercise callbacks and the virtual layout.
local languages=dofile("PenanceOverview/scripts/mods/PenanceOverview/PenanceOverview_localization.lua")
assert(languages.preview==nil)
local sizes={{1280,720},{1920,1080},{2560,1440},{3840,2160},{1920,1200},{3440,1440},{1280,1024}}
local cases=0
v._panel_options[2].key="browser"
v._top_panel.set_selected_panel_index=function(_,slot,invoke)
 assert(slot==2 and invoke)
 v._switch_to_panel_index=slot
end
for lang,label in pairs(languages.tab) do
 assert(languages.description[lang])
 Localize=function(name) return label.." "..name end
 for _,size in ipairs(sizes) do
  local scale=math.min(size[1]/1920,size[2]/1080)
  local dx,dy=(size[1]-1920*scale)/2,(size[2]-1080*scale)/2
  v._category_button_config={}
  for i=1,15 do
   v._category_button_config[i]={display_name="Long category name "..i,icon="test",category_id="id"..i,total_count=59,completed_count=57}
  end
  option.on_enter()
  hooks._update_current_panel(v)
  local w=v._widgets[1]
  local hits,labels=0,0
  for i,p in ipairs(w) do
   local s=p.style
   assert(s.offset[1]*scale+dx>=0 and s.offset[2]*scale+dy>=0)
   assert((s.offset[1]+s.size[1])*scale+dx<=size[1] and (s.offset[2]+s.size[2])*scale+dy<=size[2])
   if p.pass_type=="text" and p.value:find("Long category") then
    assert(s.shrink_to_fit and s.no_wrap and p.value:find(label,1,true)==1)
    labels=labels+1
   end
   if p.pass_type=="hotspot" then
    hits=hits+1
    local previous=w[i-1].style
    for axis=1,2 do
     assert(s.offset[axis]==previous.offset[axis] and s.size[axis]==previous.size[axis])
    end
    local hover=w[i+1].visibility_function
    assert(not hover({}) and hover({[p.content_id]={is_hover=true}}))
    v._result_overlay=true
    p.content.pressed_callback()
    assert(not v._switch_to_panel_index)
    v._result_overlay=nil
    p.content.pressed_callback()
    assert(v._penance_category_index==hits and v._switch_to_panel_index==2)
    v._switch_to_panel_index=nil
    cases=cases+1
   end
  end
  assert(hits==15 and labels==15)
  option.on_exit()
 end
end
assert(cases==840)
print("OK",cases,"simulated selections / 8 languages / 7 virtual viewport sizes")
