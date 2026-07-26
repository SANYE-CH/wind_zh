local a a={cache={}, load=function(b)if not a.cache[b]then a.cache[b]={c=a[b]()}end return a.cache[b].c end}do function a.a()












local b,

c=nil,{
New=nil,
Init=nil,
Shapes={
Circle={
Image="rbxassetid://111665032676235",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleOutline={
Image="rbxassetid://108556680453287",
Rect=Rect.new(512,512,512,512),
Radius=512,
},
CircleGlass={
Image="rbxassetid://95600044758841",
Rect=Rect.new(512,512,512,512),
Radius=512,
},



SquircleH={
Image="rbxassetid://125083578015333",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHOutline={
Image="rbxassetid://107043713170567",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
SquircleHGlass={
Image="rbxassetid://84819521201001",
Rect=Rect.new(512,325,512,325),
Radius=325,
},
["SquircleH-TL-TR"]={
Image="rbxassetid://90680657206619",
Rect=Rect.new(807,512,807,512),
Radius=325,
AutoChange=false,
},
["SquircleH-BL-BR"]={
Image="rbxassetid://99216342056719",
Rect=Rect.new(0,512,0,512),
Radius=325,
AutoChange=false,
},

SquircleV={
Image="rbxassetid://124965260437653",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVOutline={
Image="rbxassetid://88808835404198",
Rect=Rect.new(325,512,325,512),
Radius=325,
},
SquircleVGlass={
Image="rbxassetid://124982801466667",
Rect=Rect.new(325,512,325,512),
Radius=325,
},

Squircle={
Image="rbxassetid://89641024074289",
Rect=Rect.new(460,460,460,460),
Radius=310,
},
SquircleOutline={
Image="rbxassetid://74029063732681",
Rect=Rect.new(512,512,512,512),
Radius=310,
},
SquircleGlass={
Image="rbxassetid://131126436897551",
Rect=Rect.new(512,512,512,512),
Radius=310,
},

["Squircle-TL-TR"]={
Image="rbxassetid://75712142040725",
Rect=Rect.new(512,512,512,512),
Radius=310,
AutoChange=false,
},
["Squircle-BL-BR"]={
Image="rbxassetid://83676684425544",
Rect=Rect.new(512,0,512,0),
Radius=310,
AutoChange=false,
},Square=
{
Image="rbxassetid://82909646051652",
Rect=Rect.new(512,512,512,512),
Radius=512,
AutoChange=false,
},
},
}

function c.Init(d,e)
b=e
return d.New
end

function c.New(d,e,f,g,h,i,j)
local k,








l={Radius=e or 0,Type=f or"Circle",GetRadius=nil,GetType=nil,SetRadius=nil,SetType=nil,},{
["Glass-0.7"]="SquircleGlass",
["Glass-1"]="SquircleGlass",
["Glass-1.4"]="SquircleGlass",
["Squircle-Outline"]="SquircleOutline",
}local m, 





n=function(m)return c.Shapes[l[m]or m]or c.Shapes.Circle end, b.New(i and"ImageButton"or"ImageLabel",{
Image="",
ScaleType=j~=false and"Slice"or nil,
SliceCenter=k.Type~="Squircle"and Rect.new(512,512,512,512)or nil,
SliceScale=1,
ThemeTag=g and g.ThemeTag or nil,
BackgroundTransparency=1,
},h)

for o,p in next,g do
if not table.find({"ThemeTag"},o)then
n[o]=p
end
end

function k.SetRadius(o,p)
k.Radius=p
n.SliceScale=math.max(p/m(k.Type).Radius,0.0001)
return k
end

function k.SetType(o,p)
k.Type=p
local q=m(p)
n.Image=q.Image
n.SliceCenter=q.Rect
k:SetRadius(k.Radius)
return k
end

function k.GetRadius(o)
return k.Radius
end

function k.GetType(o)
return k.Type
end

k:SetRadius(e)
k:SetType(f)

b.AddSignal(n:GetPropertyChangedSignal"AbsoluteSize",function()
local o=m(k.Type)
if o.AutoChange==false then
return
end

if string.find(k.Type,"Squircle")then
local p,
q,

r,
s=string.find(k.Type,"Glass")and"Glass"or nil,string.find(k.Type,"Outline")and"Outline"or nil,math.round(n.AbsoluteSize.X/b.UIScale),math.round(n.AbsoluteSize.Y/b.UIScale)

local t,
u=k.Radius~=0 and k.Radius or math.min(r,s)/2,c.Shapes.Squircle.Radius/1024
local v,

w=t/math.min(r,s),nil

if r>s then
if v>=u then
w="SquircleH"..(q or p or"")
else
w="Squircle"..(q or p or"")
end
elseif r<s then
if v>=u then
w="SquircleV"..(q or p or"")
else
w="Squircle"..(q or p or"")
end
else
if v>=u then
w="Circle"..(q or p or"")
else
w="Squircle"..(q or p or"")
end
end

if w~=k:GetType()then
k:SetType(w)
end
end
end)

return n,k
end

return c end function a.b()

local b=(cloneref or clonereference or function(b)return b end)

local c,d=b(game:GetService"ReplicatedStorage":WaitForChild("GetIcons",99999):InvokeServer()),function(

c)
if type(c)=="string"then
local d=c:find":"
if d then
local e,
f=c:sub(1,d-1),c:sub(d+1)
return e,f
end
end
return nil,c end


function c.AddIcons(e,f)
if type(e)~="string"or type(f)~="table"then
error"AddIcons: packName must be string, iconsData must be table"
return
end

if not c.Icons[e]then
c.Icons[e]={
Icons={},
Spritesheets={}
}
end

for g,h in pairs(f)do
if type(h)=="number"or(type(h)=="string"and h:match"^rbxassetid://")then
local i=h
if type(h)=="number"then
i="rbxassetid://"..tostring(h)
end

c.Icons[e].Icons[g]={
Image=i,
ImageRectSize=Vector2.new(0,0),
ImageRectPosition=Vector2.new(0,0),
Parts=nil
}
c.Icons[e].Spritesheets[i]=i

elseif type(h)=="table"then
if h.Image and h.ImageRectSize and h.ImageRectPosition then
local i=h.Image
if type(i)=="number"then
i="rbxassetid://"..tostring(i)
end

c.Icons[e].Icons[g]={
Image=i,
ImageRectSize=h.ImageRectSize,
ImageRectPosition=h.ImageRectPosition,
Parts=h.Parts
}

if not c.Icons[e].Spritesheets[i]then
c.Icons[e].Spritesheets[i]=i
end
else
warn("AddIcons: Invalid spritesheet data format for icon '"..g.."'")
end
else
warn("AddIcons: Unsupported data type for icon '"..g.."': "..type(h))
end
end
end

function c.SetIconsType(e)
c.IconsType=e
end

local e
function c.Init(f,g)
c.New=f
c.IconThemeTag=g

e=f
return c
end

function c.Icon(f,g,h)
h=h~=false
local i,j=d(f)

local k,
l=i or g or c.IconsType,j

local m=c.Icons[k]

if m and m.Icons and m.Icons[l]then
return{
m.Spritesheets[tostring(m.Icons[l].Image)],
m.Icons[l],
}
elseif m and m[l]and string.find(m[l],"rbxassetid://")then
return h and{
m[l],
{ImageRectSize=Vector2.new(0,0),ImageRectPosition=Vector2.new(0,0)}
}or m[l]
end
return nil
end

function c.GetIcon(f,g)
return c.Icon(f,g,false)
end


function c.Icon2(f,g,h)
return c.Icon(f,g,true)
end

function c.Image(f)
local g,









h,
i={Icon=f.Icon or nil,Type=f.Type,Colors=f.Colors or{(c.IconThemeTag or Color3.new(1,1,1)),Color3.new(1,1,1)},Transparency=f.Transparency or{0,0},Size=f.Size or UDim2.new(0,24,0,24),IconFrame=nil,},{},{}

for j,k in next,g.Colors do
h[j]={
ThemeTag=typeof(k)=="string"and k,
Color=typeof(k)=="Color3"and k,
}
end

for j,k in next,g.Transparency do
i[j]={
ThemeTag=typeof(k)=="string"and k,
Value=typeof(k)=="number"and k,
}
end


local j=c.Icon2(g.Icon,g.Type)
local k=typeof(j)=="string"and string.find(j,'rbxassetid://')

if c.New then
local l=e or c.New



local m=l("ImageLabel",{
Size=g.Size,
BackgroundTransparency=1,
ImageColor3=h[1].Color or nil,
ImageTransparency=i[1].Value or nil,
ThemeTag=h[1].ThemeTag and{
ImageColor3=h[1].ThemeTag,
ImageTransparency=i[1].ThemeTag,
},
Image=k and j or j[1],
ImageRectSize=k and nil or j[2].ImageRectSize,
ImageRectOffset=k and nil or j[2].ImageRectPosition,
})


if not k and j[2].Parts then
for n,o in next,j[2].Parts do
local p=c.Icon(o,g.Type)

l("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ImageColor3=h[1+n].Color or nil,
ImageTransparency=i[1+n].Value or nil,
ThemeTag=h[1+n].ThemeTag and{
ImageColor3=h[1+n].ThemeTag,
ImageTransparency=i[1+n].ThemeTag,
},
Image=p[1],
ImageRectSize=p[2].ImageRectSize,
ImageRectOffset=p[2].ImageRectPosition,
Parent=m,
})
end
end

g.IconFrame=m
else
local l=Instance.new"ImageLabel"
l.Size=g.Size
l.BackgroundTransparency=1
l.ImageColor3=h[1].Color
l.ImageTransparency=i[1].Value or nil
l.Image=k and j or j[1]
l.ImageRectSize=k and nil or j[2].ImageRectSize
l.ImageRectOffset=k and nil or j[2].ImageRectPosition


if not k and j[2].Parts then
for m,n in next,j[2].Parts do
local o,

p=c.Icon(n,g.Type),Instance.New"ImageLabel"
p.Size=UDim2.new(1,0,1,0)
p.BackgroundTransparency=1
p.ImageColor3=h[1+m].Color
p.ImageTransparency=i[1+m].Value or nil
p.Image=o[1]
p.ImageRectSize=o[2].ImageRectSize
p.ImageRectOffset=o[2].ImageRectPosition
p.Parent=l
end
end

g.IconFrame=l
end


return g
end

return c end function a.c()
return function(b)
return{


Primary="Icon",

White=Color3.new(1,1,1),
Black=Color3.new(0,0,0),

Dialog="Accent",

Background="Accent",
BackgroundTransparency=0,
Hover="Text",

PanelBackground="White",
PanelBackgroundTransparency=0.95,

WindowBackground="Background",

WindowShadow="Black",


WindowTopbarTitle="Text",
WindowTopbarAuthor="Text",
WindowTopbarIcon="Icon",
WindowTopbarButtonIcon="Icon",


WindowSearchBarBackground="Dialog",

TabBackground="Hover",
TabBackgroundHover="Hover",
TabBackgroundHoverTransparency=0.97,
TabBackgroundActive="Hover",
TabBackgroundActiveTransparency=0.93,
TabText="Text",
TabTextTransparency=0.3,
TabTextTransparencyActive=0,
TabTitle="Text",
TabIcon="Icon",
TabIconTransparency=0.4,
TabIconTransparencyActive=0.1,
TabBorderTransparency=1,
TabBorderTransparencyActive=0.75,
TabBorder="White",

ElementBackground="Text",
ElementBackgroundTransparency=0.93,
ElementBackgroundHover=b:AddColor("ElementBackground","#ffffff",0.1),
ElementTitle="Text",
ElementDesc="Text",
ElementIcon="Icon",

PopupBackground="Background",
PopupBackgroundTransparency="BackgroundTransparency",
PopupTitle="Text",
PopupContent="Text",
PopupIcon="Icon",

DialogBackground="Dialog",
DialogBackgroundTransparency="BackgroundTransparency",
DialogTitle="Text",
DialogContent="Text",
DialogIcon="Icon",

Toggle="Button",
ToggleBar="White",

Checkbox="Primary",
CheckboxIcon="White",
CheckboxBorder="White",
CheckboxBorderTransparency=0.75,

SliderIcon="Icon",

Slider="Primary",
SliderThumb="White",
SliderIconFrom="SliderIcon",
SliderIconTo="SliderIcon",

ProgressBar="Primary",
ProgressBarTrack="Text",
ProgressBarTrackTransparency=0.9,
ProgressBarText="Text",

Tooltip=Color3.fromHex"4C4C4C",
TooltipText="White",
TooltipSecondary="Primary",
TooltipSecondaryText="White",

TabSectionIcon="Icon",

SectionIcon="Icon",

SectionExpandIcon="Icon",
SectionExpandIconTransparency=0.4,
SectionBox="Text",
SectionBoxTransparency=0.95,
SectionBoxBorder="White",
SectionBoxBorderTransparency=0.75,
SectionBoxBackground="Text",
SectionBoxBackgroundTransparency=0.97,

SearchBarBorder="White",
SearchBarBorderTransparency=0.75,

Notification="Background",
Notification2="White",
Notification2Transparency=0.92,
NotificationTitle="Text",
NotificationTitleTransparency=0,
NotificationContent="Text",
NotificationContentTransparency=0.4,
NotificationDuration="White",
NotificationDurationTransparency=0.95,
NotificationBorder="White",
NotificationBorderTransparency=0.75,

DropdownTabBorder="White",
DropdownTabBackground="ElementBackground",
DropdownBackground="Background",

LabelBackground="White",
LabelBackgroundTransparency=0.95,

ViewportBackground="ElementBackground",
ViewportBackgroundTransparency="ElementBackgroundTransparency",
}
end end function a.d()

local b=(cloneref or clonereference or function(b)
return b
end)

local c,
d,
e,
f,
g,

h=b(game:GetService"RunService"),b(game:GetService"UserInputService"),b(game:GetService"TweenService"),b(game:GetService"LocalizationService"),b(game:GetService"HttpService"),a.load'a'local i, 



j, 

k=c.Heartbeat, "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua", nil
if c:IsStudio()or not writefile then
k=a.load'b'
else
k=loadstring(
game.HttpGet and game:HttpGet(j)or g:GetAsync(j)
)()
end

k.SetIconsType"lucide"

local l,

m
m={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=k,
Signals={},
Objects={},
LocalizationObjects={},
UIScale=1,
FontObjects={},
Language=string.match(f.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
ThemeFallbacks=nil,





















ThemeChangeCallbacks={},
}

function m.Init(n)
l=n

m.ThemeFallbacks=a.load'c'(m)

m.UIScale=n.UIScale

h:Init(m)
end

function m.AddSignal(n,o)
local p=n:Connect(o)
table.insert(m.Signals,p)
return p
end

function m.DisconnectAll()
for n,o in next,m.Signals do
local p=table.remove(m.Signals,n)
p:Disconnect()
end
end

function m.SafeCallback(n,...)
if not n then
return
end

local o,p=pcall(n,...)
if not o then
if l and l.Window and l.Window.Debug then local
q, r=p:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..p)

return l:Notify{
Title="DEBUG Mode: Error",
Content=not r and p or p:sub(r+1),
Duration=8,
}
end
end
end

function m.Gradient(n,o)
if l and l.Gradient then
return l:Gradient(n,o)
end

local p,
q={},{}

for r,s in next,n do
local t=tonumber(r)
if t then
t=math.clamp(t/100,0,1)
table.insert(p,ColorSequenceKeypoint.new(t,s.Color))
table.insert(q,NumberSequenceKeypoint.new(t,s.Transparency or 0))
end
end

table.sort(p,function(r,s)
return r.Time<s.Time
end)
table.sort(q,function(r,s)
return r.Time<s.Time
end)

if#p<2 then
error"ColorSequence requires at least 2 keypoints"
end

local r={
Color=ColorSequence.new(p),
Transparency=NumberSequence.new(q),
}

if o then
for s,t in pairs(o)do
r[s]=t
end
end

return r
end

function m.SetTheme(n)
local o=m.Theme
m.Theme=n
m.UpdateTheme(nil,false)

for p,q in next,m.ThemeChangeCallbacks do
m.SafeCallback(q,n,o)
end
end

function m.AddFontObject(n)
table.insert(m.FontObjects,n)
m.UpdateFont(m.Font)
end

function m.UpdateFont(n)
m.Font=n
for o,p in next,m.FontObjects do
p.FontFace=Font.new(n,p.FontFace.Weight,p.FontFace.Style)
end
end

function m.GetThemeProperty(n,o)local p=function(
p, q)
local r=q[p]

if r==nil then
return nil
end

if typeof(r)=="string"and string.sub(r,1,1)=="#"then
return Color3.fromHex(r)
end

if typeof(r)=="Color3"then
return r
end

if typeof(r)=="number"then
return r
end

if typeof(r)=="table"and r.Color and r.Transparency then
return r
end

if typeof(r)=="function"then
return r(q)
end

return r end


local q=p(n,o)
if q~=nil then
if typeof(q)=="string"and string.sub(q,1,1)~="#"then
local r=m.GetThemeProperty(q,o)
if r~=nil then
return r
end
else
return q
end
end

local r=m.ThemeFallbacks[n]
if r~=nil then
if typeof(r)=="string"and string.sub(r,1,1)~="#"then
return m.GetThemeProperty(r,o)
else
return p(n,{[n]=r})
end
end

q=p(n,m.Themes.Dark)
if q~=nil then
if typeof(q)=="string"and string.sub(q,1,1)~="#"then
local s=m.GetThemeProperty(q,m.Themes.Dark)
if s~=nil then
return s
end
else
return q
end
end

if r~=nil then
if typeof(r)=="string"and string.sub(r,1,1)~="#"then
return m.GetThemeProperty(r,m.Themes.Dark)
else
return p(n,{[n]=r})
end
end

return nil
end

function m.AddThemeObject(n,o,p)
if m.Objects[n]then
for q,r in pairs(o)do
m.Objects[n].Properties[q]=r
end
else
m.Objects[n]={Object=n,Properties=o}
end

if not p then
m.UpdateTheme(n,false)
end
return n
end

function m.AddLangObject(n)
local o=m.LocalizationObjects[n]
if not o then
return
end

local p=o.Object

m.SetLangForObject(n)

return p
end

function m.UpdateTheme(n,o,p,q,r,s)local t=function(
t)
for u,v in pairs(t.Properties or{})do
local w=m.GetThemeProperty(v,m.Theme)
if w~=nil then
if typeof(w)=="Color3"then
local x=t.Object:FindFirstChild"LibraryGradient"
if x then
x:Destroy()
end

if p then
m.Tween(
t.Object,
q or 0.2,
{[u]=w},
r or Enum.EasingStyle.Quint,
s or Enum.EasingDirection.Out
):Play()
elseif o then
m.Tween(t.Object,0.08,{[u]=w}):Play()
else
t.Object[u]=w
end
elseif typeof(w)=="table"and w.Color and w.Transparency then
t.Object[u]=Color3.new(1,1,1)

local x=t.Object:FindFirstChild"LibraryGradient"
if not x then
x=Instance.new"UIGradient"
x.Name="LibraryGradient"
x.Parent=t.Object
end

x.Color=w.Color
x.Transparency=w.Transparency

for y,z in pairs(w)do
if y~="Color"and y~="Transparency"and x[y]~=nil then
x[y]=z
end
end
elseif typeof(w)=="number"then
if p then
m.Tween(
t.Object,
q or 0.2,
{[u]=w},
r or Enum.EasingStyle.Quint,
s or Enum.EasingDirection.Out
):Play()
elseif o then
m.Tween(t.Object,0.08,{[u]=w}):Play()
else
t.Object[u]=w
end
end
else
local x=t.Object:FindFirstChild"LibraryGradient"
if x then
x:Destroy()
end
end
end end


if n then
local u=m.Objects[n]
if u then
t(u)
end
else
for u,v in pairs(m.Objects)do
t(v)
end
end
end

function m.SetThemeTag(n,o,p,q,r)
m.AddThemeObject(n,o)
m.UpdateTheme(n,false,true,p,q,r)
end

function m.SetLangForObject(n)
if m.Localization and m.Localization.Enabled then
local o=m.LocalizationObjects[n]
if not o then
return
end

local p,
q,

r=o.Object,o.TranslationId,m.Localization.Translations[m.Language]
if r and r[q]then
p.Text=r[q]
else
local s=m.Localization
and m.Localization.Translations
and m.Localization.Translations.en
or nil
if s and s[q]then
p.Text=s[q]
else
p.Text="["..q.."]"
end
end
end
end

function m.ChangeTranslationKey(n,o,p)
if m.Localization and m.Localization.Enabled then
local q=string.match(p,"^"..m.Localization.Prefix.."(.+)")
if q then
for r,s in ipairs(m.LocalizationObjects)do
if s.Object==o then
s.TranslationId=q
m.SetLangForObject(r)
return
end
end

table.insert(m.LocalizationObjects,{
TranslationId=q,
Object=o,
})
m.SetLangForObject(#m.LocalizationObjects)
end
end
end

function m.UpdateLang(n)
if n then
m.Language=n
end

for o=1,#m.LocalizationObjects do
local p=m.LocalizationObjects[o]
if p.Object and p.Object.Parent~=nil then
m.SetLangForObject(o)
else
m.LocalizationObjects[o]=nil
end
end
end

function m.SetLanguage(n)
m.Language=n
m.UpdateLang()
end

function m.Icon(n,o)
return k.Icon2(n,nil,o~=false)
end

function m.AddIcons(n,o)
return k.AddIcons(n,o)
end

function m.New(n,o,p)
local q=Instance.new(n)

for r,s in next,m.DefaultProperties[n]or{}do
q[r]=s
end

for r,s in next,o or{}do
if r~="ThemeTag"then
q[r]=s
end
if m.Localization and m.Localization.Enabled and r=="Text"then
local t=string.match(s,"^"..m.Localization.Prefix.."(.+)")
if t then
local u=#m.LocalizationObjects+1
m.LocalizationObjects[u]={TranslationId=t,Object=q}

m.SetLangForObject(u)
end
end
end

for r,s in next,p or{}do
s.Parent=q
end

if o and o.ThemeTag then
m.AddThemeObject(q,o.ThemeTag)
end
if o and o.FontFace then
m.AddFontObject(q)
end
return q
end

function m.Tween(n,o,p,...)
return e:Create(n,TweenInfo.new(o,...),p)
end








































































function m.NewRoundFrame(n,o,p,q,r,s)
return h:New(n,o,p,q,r,nil)
end

local n,o=m.New,
m.Tween

function m.SetDraggable(p)
m.CanDraggable=p
end

function m.Drag(p,q,r)
local s,

t,
u,
v,w,
x,

y=l.GenerateGUID(),nil,false,nil,nil,nil,{
CanDraggable=true,
}

if not q or typeof(q)~="table"then
q={p}
end local z=function(

z)
if not u or not y.CanDraggable then
return
end

local A=z.Position-v
m.Tween(p,0.02,{
Position=UDim2.new(
w.X.Scale,
w.X.Offset+A.X,
w.Y.Scale,
w.Y.Offset+A.Y
),
}):Play()end


for A,B in pairs(q)do
B.InputBegan:Connect(function(C)
if not y.CanDraggable or u then
return
end

if
C.UserInputType==Enum.UserInputType.MouseButton1
or C.UserInputType==Enum.UserInputType.Touch
then
if l and l.CurrentInput and l.CurrentInput~=s then
return
end

l.CurrentInput=s

u=true
x=C
t=B
v=C.Position
w=p.Position

if r and typeof(r)=="function"then
r(true,t)
end
end
end)
end

d.InputChanged:Connect(function(A)
if not u then
return
end
if l.CurrentInput and l.CurrentInput~=s then
return
end

if x.UserInputType==Enum.UserInputType.MouseButton1 then
if A.UserInputType==Enum.UserInputType.MouseMovement then
z(A)
end
elseif x.UserInputType==Enum.UserInputType.Touch then
if A==x then
z(A)
end
end
end)

d.InputEnded:Connect(function(A)
if not u or l.CurrentInput~=s then
return
end

if
A==x
or(
x.UserInputType==Enum.UserInputType.MouseButton1
and A.UserInputType==Enum.UserInputType.MouseButton1
)
then
l.CurrentInput=nil
u=false
x=nil
t=nil

if r and typeof(r)=="function"then
r(false,nil)
end
end
end)

function y.Set(A,B)
y.CanDraggable=B
end

return y
end

k.Init(n,"Icon")

function m.SanitizeFilename(p)
local q=p:match"([^/]+)$"or p

q=q:gsub("%.[^%.]+$","")

q=q:gsub("[^%w%-_]","_")

if#q>50 then
q=q:sub(1,50)
end

return q
end

function m.Image(p,q,r,s,t,u,v,w)
s=s or"Temp"
q=m.SanitizeFilename(q)

local x=n("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
n("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(m.Icon(p)or v)and{
ImageColor3=u and(w or"Icon")or nil,
}or nil,
},{
n("UICorner",{
CornerRadius=UDim.new(0,r),
}),
}),
})
if m.Icon(p)then
x.ImageLabel:Destroy()

local y=k.Image{
Icon=p,
Size=UDim2.new(1,0,1,0),
Colors={
(u and(w or"Icon")or false),
"Button",
},
}.IconFrame
y.Parent=x
elseif string.find(p,"http")and not string.find(p,"roblox.com")then
local y="WindUI/"..s.."/assets/."..t.."-"..q..".png"
local z,A=pcall(function()
task.spawn(function()
local z=m.Request
and m.Request{
Url=p,
Method="GET",
}.Body
or{}

if not c:IsStudio()and writefile then
writefile(y,z)
end


local A,B=pcall(getcustomasset,y)
if A then
x.ImageLabel.Image=B
else
warn(
string.format(
"[ WindUI.Creator ] Failed to load custom asset '%s': %s",
y,
tostring(B)
)
)
x:Destroy()

return
end
end)
end)
if not z then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor()
or"Studio".."' doesnt support the URL Images. Error: "..A
)

x:Destroy()
end
elseif p==""then
x.Visible=false
else
x.ImageLabel.Image=p
end

return x
end

function m.Color3ToHSB(p)
local q,r,s=p.R,p.G,p.B
local t,
u=math.max(q,r,s),math.min(q,r,s)
local v,

w=t-u,0
if v~=0 then
if t==q then
w=(r-s)/v%6
elseif t==r then
w=(s-q)/v+2
else
w=(q-r)/v+4
end
w=w*60
else
w=0
end

local x,
y=(t==0)and 0 or(v/t),t

return{
h=math.floor(w+0.5),
s=x,
b=y,
}
end

function m.GetPerceivedBrightness(p)
local q,
r,
s=p.R,p.G,p.B
return 0.299*q+0.587*r+0.114*s
end

function m.GetTextColorForHSB(p,q)
local r=m.Color3ToHSB(p)local
s, t, u=r.h, r.s, r.b
if m.GetPerceivedBrightness(p)>(q or 0.5)then
return Color3.fromHSV(s/360,0,0.05)
else
return Color3.fromHSV(s/360,0,0.98)
end
end

function m.GetAverageColor(p)
local q,r,s,
t=0,0,0,p.Color.Keypoints
for u,v in ipairs(t)do

q=q+v.Value.R
r=r+v.Value.G
s=s+v.Value.B
end
local u=#t
return Color3.new(q/u,r/u,s/u)
end

function m.GenerateUniqueID(p)
return g:GenerateGUID(false)
end

function m.OnThemeChange(p,q)
if typeof(q)~="function"then
return
end

local r=g:GenerateGUID(false)
m.ThemeChangeCallbacks[r]=q

return{
Disconnect=function()
m.ThemeChangeCallbacks[r]=nil
end,
}
end

function m.AddColor(p,q,r,s)
s=math.clamp(s or 1,0,1)
if typeof(r)=="string"then
r=Color3.fromHex(r)
end

return function(t)
local u
if typeof(q)=="string"and string.sub(q,1,1)~="#"then
u=m.GetThemeProperty(q,t)
elseif typeof(q)=="string"then
u=Color3.fromHex(q)
else
u=q
end

if not u or typeof(u)~="Color3"then
return nil
end

return Color3.new(
math.clamp(u.R+r.R*s,0,1),
math.clamp(u.G+r.G*s,0,1),
math.clamp(u.B+r.B*s,0,1)
)
end
end

function m.GetElementPosition(p,q,r,s)
if type(r)~="number"or r~=math.floor(r)then
return nil,1
end






local t=#q


if t==0 or r<1 or r>t then
return nil,2
end local u=function(

u)
if u==nil then
return true
end
local v=u.__type
return v=="Divider"or v=="Space"or v=="Section"end


if u(q[r])then
return nil,3
end local v, 














w, 
x=function(v, w)if w==1 then return"Squircle"end if v==1 then return s and"SquircleH-TL-TR"or"Squircle-TL-TR"end if v==w then return s and"SquircleH-BL-BR"or"Squircle-BL-BR"end return"Square"end, 1, 0

for y=1,t do
local z=q[y]
if u(z)then
if r>=w and r<=y-1 then
local A=r-w+1
return v(A,x)
end
w=y+1
x=0
else
x=x+1
end
end

if r>=w and r<=t then
local y=r-w+1
return v(y,x)
end

return nil,4
end

return m end function a.e()

local b={}







function b.New(c,d,e)
local f={
Enabled=d.Enabled or false,
Translations=d.Translations or{},
Prefix=d.Prefix or"loc:",
DefaultLanguage=d.DefaultLanguage or"en"
}

e.Localization=f

return f
end



return b end function a.f()
local b=a.load'd'
local c,
d,

e=b.New,b.Tween,{
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=18,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function e.Init(f)
local g={
Lower=false,
}

function g.SetLower(h)
g.Lower=h
g.Frame.Size=h and e.SizeLower or e.Size
end

g.Frame=c("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=e.Size,
Parent=f,
BackgroundTransparency=1,




},{
c("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
c("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return g
end

function e.New(f)
local g={
Title=f.Title or"Notification",
Content=f.Content or nil,
Icon=f.Icon or nil,
IconThemed=f.IconThemed,
Background=f.Background,
BackgroundImageTransparency=f.BackgroundImageTransparency,
Duration=f.Duration or 5,
Buttons=f.Buttons or{},
CanClose=f.CanClose~=false,
UIElements={},
Closed=false,
}



e.NotificationIndex=e.NotificationIndex+1
e.Notifications[e.NotificationIndex]=g









local h

if g.Icon then





















h=b.Image(
g.Icon,
g.Title..":"..g.Icon,
0,
f.Window,
"Notification",
g.IconThemed
)
h.Size=UDim2.new(0,26,0,26)
h.Position=UDim2.new(0,e.UIPadding,0,e.UIPadding)

end

local j
if g.CanClose then
j=c("ImageButton",{
Image=b.Icon"x"[1],
ImageRectSize=b.Icon"x"[2].ImageRectSize,
ImageRectOffset=b.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-e.UIPadding,0,e.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
c("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local k,








l=b.NewRoundFrame(e.UICorner,"Squircle",{Size=UDim2.new(0,0,1,0),ThemeTag={ImageTransparency="NotificationDurationTransparency",ImageColor3="NotificationDuration",},}),c("Frame",{
Size=UDim2.new(1,g.Icon and-28-e.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
c("UIPadding",{
PaddingTop=UDim.new(0,e.UIPadding),
PaddingLeft=UDim.new(0,e.UIPadding),
PaddingRight=UDim.new(0,e.UIPadding),
PaddingBottom=UDim.new(0,e.UIPadding),
}),
c("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-e.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=18,
ThemeTag={
TextColor3="NotificationTitle",
TextTransparency="NotificationTitleTransparency",
},
Text=g.Title,
FontFace=Font.new(b.Font,Enum.FontWeight.SemiBold),
}),
c("UIListLayout",{
Padding=UDim.new(0,e.UIPadding/3),
}),
})

if g.Content then
c("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,

TextSize=15,
ThemeTag={
TextColor3="NotificationContent",
TextTransparency="NotificationContentTransparency",
},
Text=g.Content,
FontFace=Font.new(b.Font,Enum.FontWeight.Medium),
Parent=l,
})
end

local m=b.NewRoundFrame(e.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Notification",
},

},{
b.NewRoundFrame(e.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Notification2",
ImageTransparency="Notification2Transparency",
},
}),
c("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="DurationFrame",
},{






c("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ClipsDescendants=true,
},{
k,
}),




}),
c("ImageLabel",{
Name="Background",
Image=g.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=g.BackgroundImageTransparency,

},{
c("UICorner",{
CornerRadius=UDim.new(0,e.UICorner),
}),
}),

l,
h,
j,
})

local n=c("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=f.Holder,
},{
m,
})

function g.Close(o)
if not g.Closed then
g.Closed=true
d(
n,
0.45,
{Size=UDim2.new(1,0,0,-8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d(m,0.55,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
n:Destroy()
end
end

task.spawn(function()
task.wait()
d(
n,
0.45,
{Size=UDim2.new(1,0,0,m.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
d(m,0.45,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if g.Duration then
k.Size=UDim2.new(0,m.DurationFrame.AbsoluteSize.X,1,0)
d(
m.DurationFrame.Frame,
g.Duration,
{Size=UDim2.new(0,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(g.Duration)
g:Close()
end
end)

if j then
b.AddSignal(j.TextButton.MouseButton1Click,function()
g:Close()
end)
end


return g
end

return e end function a.g()












local b=4294967296 local c,d=b-1,function(c, d)local e,f=0,1 while c~=0 or d~=0 do local g,h=c%2,d%2 local j=(g+h)%2 e=e+j*f c=math.floor(c/2)d=math.floor(d/2)f=f*2 end return e%b end local function e(f,g,h,...)local j if g then f=f%b g=g%b j=d(f,g)if h then j=e(j,h,...)end return j elseif f then return f%b else return 0 end end local function f(g,h,j,...)local k if h then g=g%b h=h%b k=(g+h-d(g,h))/2 if j then k=f(k,j,...)end return k elseif g then return g%b else return c end end local g, h=function(g)return c-g end, function(g, h)if h<0 then return lshift(g,-h)end return math.floor(g%4294967296/2^h)end local j=function(j, k)if k>31 or k<-31 then return 0 end return h(j%b,k)end local k=function(k, l)if l<0 then return j(k,-l)end return k*2^l%4294967296 end local l, m, n, o, p=function(l, m)l=l%b m=m%32 local n=f(l,2^m-1)return j(l,m)+k(n,32-m)end, {0x428a2f98,0x71374491,0xb5c0fbcf,0xe9b5dba5,0x3956c25b,0x59f111f1,0x923f82a4,0xab1c5ed5,0xd807aa98,0x12835b01,0x243185be,0x550c7dc3,0x72be5d74,0x80deb1fe,0x9bdc06a7,0xc19bf174,0xe49b69c1,0xefbe4786,0x0fc19dc6,0x240ca1cc,0x2de92c6f,0x4a7484aa,0x5cb0a9dc,0x76f988da,0x983e5152,0xa831c66d,0xb00327c8,0xbf597fc7,0xc6e00bf3,0xd5a79147,0x06ca6351,0x14292967,0x27b70a85,0x2e1b2138,0x4d2c6dfc,0x53380d13,0x650a7354,0x766a0abb,0x81c2c92e,0x92722c85,0xa2bfe8a1,0xa81a664b,0xc24b8b70,0xc76c51a3,0xd192e819,0xd6990624,0xf40e3585,0x106aa070,0x19a4c116,0x1e376c08,0x2748774c,0x34b0bcb5,0x391c0cb3,0x4ed8aa4a,0x5b9cca4f,0x682e6ff3,0x748f82ee,0x78a5636f,0x84c87814,0x8cc70208,0x90befffa,0xa4506ceb,0xbef9a3f7,0xc67178f2}, function(l)return string.gsub(l,".",function(m)return string.format("%02x",string.byte(m))end)end, function(l, m)local n=""for o=1,m do local p=l%256 n=string.char(p)..n l=(l-p)/256 end return n end, function(l, m)local n=0 for o=m,m+3 do n=n*256+string.byte(l,o)end return n end local q, r, s=function(q, r)local s=64-(r+9)%64 r=o(8*r,8)q=q.."\128"..string.rep("\0",s)..r assert(#q%64==0)return q end, function(q)q[1]=0x6a09e667 q[2]=0xbb67ae85 q[3]=0x3c6ef372 q[4]=0xa54ff53a q[5]=0x510e527f q[6]=0x9b05688c q[7]=0x1f83d9ab q[8]=0x5be0cd19 return q end, function(q, r, s)local t={}for u=1,16 do t[u]=p(q,r+(u-1)*4)end for u=17,64 do local v=t[u-15]local w=e(l(v,7),l(v,18),j(v,3))v=t[u-2]t[u]=(t[u-16]+w+t[u-7]+e(l(v,17),l(v,19),j(v,10)))%b end local u,v,w,x,y,z,A,B=s[1],s[2],s[3],s[4],s[5],s[6],s[7],s[8]for C=1,64 do local D,E=e(l(u,2),l(u,13),l(u,22)),e(f(u,v),f(u,w),f(v,w))local F,G,H=(D+E)%b,e(l(y,6),l(y,11),l(y,25)),e(f(y,z),f(g(y),A))local I=(B+G+H+m[C]+t[C])%b B=A A=z z=y y=(x+I)%b x=w w=v v=u u=(I+F)%b end s[1]=(s[1]+u)%b s[2]=(s[2]+v)%b s[3]=(s[3]+w)%b s[4]=(s[4]+x)%b s[5]=(s[5]+y)%b s[6]=(s[6]+z)%b s[7]=(s[7]+A)%b s[8]=(s[8]+B)%b end local t, u, v, w=function(t)t=q(t,#t)local u=r{}for v=1,#t,64 do s(t,v,u)end return n(o(u[1],4)..o(u[2],4)..o(u[3],4)..o(u[4],4)..o(u[5],4)..o(u[6],4)..o(u[7],4)..o(u[8],4))end, nil, {["\\"]="\\",["\""]="\"",["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}, {["/"]="/"}for x,y in pairs(v)do w[y]=x end local x,y,z=function(x)return"\\"..(v[x]or string.format("u%04x",x:byte()))end,function(x)return"null"end,function(x,y)local z={}y=y or{}if y[x]then error"circular reference"end y[x]=true if rawget(x,1)~=nil or next(x)==nil then local A=0 for B in pairs(x)do if type(B)~="number"then error"invalid table: mixed or invalid key types"end A=A+1 end if A~=#x then error"invalid table: sparse array"end for B,C in ipairs(x)do table.insert(z,u(C,y))end y[x]=nil return"["..table.concat(z,",").."]"else for A,B in pairs(x)do if type(A)~="string"then error"invalid table: mixed or invalid key types"end table.insert(z,u(A,y)..":"..u(B,y))end y[x]=nil return"{"..table.concat(z,",").."}"end end local A,B=function(A)return'"'..A:gsub('[%z\1-\31\\"]',x)..'"'end,function(A)if A~=A or A<=-math.huge or A>=math.huge then error("unexpected number value '"..tostring(A).."'")end return string.format("%.14g",A)end local C={["nil"]=y,table=z,string=A,number=B,boolean=tostring}u=function(D,E)local F=type(D)local G=C[F]if G then return G(D,E)end error("unexpected type '"..F.."'")end local D,E,F=function(D)return u(D)end,nil,function(...)local D={}for E=1,select("#",...)do D[select(E,...)]=true end return D end local G,H,I,J,K,L,M,N=F(" ","\t","\r","\n"),F(" ","\t","\r","\n","]","}",","),F("\\","/",'"',"b","f","n","r","t","u"),F("true","false","null"),{["true"]=true,["false"]=false,null=nil},function(G,H,I,J)for K=H,#G do if I[G:sub(K,K)]~=J then return K end end return#G+1 end,function(G,H,I)local J,K=1,1 for L=1,H-1 do K=K+1 if G:sub(L,L)=="\n"then J=J+1 K=1 end end error(string.format("%s at line %d col %d",I,J,K))end,function(G)local H=math.floor if G<=0x7f then return string.char(G)elseif G<=0x7ff then return string.char(H(G/64)+192,G%64+128)elseif G<=0xffff then return string.char(H(G/4096)+224,H(G%4096/64)+128,G%64+128)elseif G<=0x10ffff then return string.char(H(G/262144)+240,H(G%262144/4096)+128,H(G%4096/64)+128,G%64+128)end error(string.format("invalid unicode codepoint '%x'",G))end local O=function(O)local P,Q=tonumber(O:sub(1,4),16),tonumber(O:sub(7,10),16)if Q then return N((P-0xd800)*0x400+Q-0xdc00+0x10000)else return N(P)end end local P,Q,R,S,T=function(P,Q)local R,S="",Q+1 local T=S while S<=#P do local U=P:byte(S)if U<32 then M(P,S,"control character in string")elseif U==92 then R=R..P:sub(T,S-1)S=S+1 local V=P:sub(S,S)if V=="u"then local W=P:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",S+1)or P:match("^%x%x%x%x",S+1)or M(P,S-1,"invalid unicode escape in string")R=R..O(W)S=S+#W else if not I[V]then M(P,S-1,"invalid escape char '"..V.."' in string")end R=R..w[V]end T=S+1 elseif U==34 then R=R..P:sub(T,S-1)return R,S+1 end S=S+1 end M(P,Q,"expected closing quote for string")end,function(P,Q)local R=L(P,Q,H)local S=P:sub(Q,R-1)local T=tonumber(S)if not T then M(P,Q,"invalid number '"..S.."'")end return T,R end,function(P,Q)local R=L(P,Q,H)local S=P:sub(Q,R-1)if not J[S]then M(P,Q,"invalid literal '"..S.."'")end return K[S],R end,function(P,Q)local R,S={},1 Q=Q+1 while 1 do local T Q=L(P,Q,G,true)if P:sub(Q,Q)=="]"then Q=Q+1 break end T,Q=E(P,Q)R[S]=T S=S+1 Q=L(P,Q,G,true)local U=P:sub(Q,Q)Q=Q+1 if U=="]"then break end if U~=","then M(P,Q,"expected ']' or ','")end end return R,Q end,function(P,Q)local R={}Q=Q+1 while 1 do local S,T Q=L(P,Q,G,true)if P:sub(Q,Q)=="}"then Q=Q+1 break end if P:sub(Q,Q)~='"'then M(P,Q,"expected string for key")end S,Q=E(P,Q)Q=L(P,Q,G,true)if P:sub(Q,Q)~=":"then M(P,Q,"expected ':' after key")end Q=L(P,Q+1,G,true)T,Q=E(P,Q)R[S]=T Q=L(P,Q,G,true)local U=P:sub(Q,Q)Q=Q+1 if U=="}"then break end if U~=","then M(P,Q,"expected '}' or ','")end end return R,Q end local U={['"']=P,["0"]=Q,["1"]=Q,["2"]=Q,["3"]=Q,["4"]=Q,["5"]=Q,["6"]=Q,["7"]=Q,["8"]=Q,["9"]=Q,["-"]=Q,t=R,f=R,n=R,["["]=S,["{"]=T}E=function(V,W)local X=V:sub(W,W)local Y=U[X]if Y then return Y(V,W)end M(V,W,"unexpected character '"..X.."'")end local V=function(V)if type(V)~="string"then error("expected argument of type string, got "..type(V))end local W,X=E(V,L(V,1,G,true))X=L(V,X,G,true)if X<=#V then M(V,X,"trailing garbage")end return W end
local W,X,Y,





Z,

_=D,V,t,{},(cloneref or clonereference or function(W)return W end)


function Z.New(aa,ab)

local ac,
ad,
ae,


af=aa,ab,true,function(ac)end


repeat task.wait(1)until game:IsLoaded()


local ag,
ah,ai,aj,ak,al,am,an,ao,ap,
aq,ar,


as=false,setclipboard or toclipboard,request or http_request or syn_request,string.char,tostring,string.sub,os.time,math.random,math.floor,gethwid or function()return _(game:GetService"Players").LocalPlayer.UserId end,"",0,"https://api.platoboost.app"
local at=ai{
Url=as.."/public/connectivity",
Method="GET"
}
if at.StatusCode~=200 and at.StatusCode~=429 then
as="https://api.platoboost.net"
end


function cacheLink()
if ar+(600)<am()then
local au=ai{
Url=as.."/public/start",
Method="POST",
Body=W{
service=ac,
identifier=Y(ap())
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit"
}
}

if au.StatusCode==200 then
local av=X(au.Body)

if av.success==true then
aq=av.data.url
ar=am()
return true,aq
else
af(av.message)
return false,av.message
end
elseif au.StatusCode==429 then
local av="you are being rate limited, please wait 20 seconds and try again."
af(av)
return false,av
end

local av="Failed to cache link."
af(av)
return false,av
else
return true,aq
end
end

cacheLink()


local au=function()
local au=""
for av=1,16 do
au=au..aj(ao(an()*(26))+97)
end
return au
end


for av=1,5 do
local aw=au()
task.wait(0.2)
if au()==aw then
local ax="platoboost nonce error."
af(ax)
error(ax)
end
end


local av,








aw=function()local av,aw=cacheLink()if av then ah(aw)end end,function(av)
local aw,
ax,

ay=au(),as.."/public/redeem/"..ak(ac),{
identifier=Y(ap()),
key=av
}

if ae then
ay.nonce=aw
end

local az=ai{
Url=ax,
Method="POST",
Body=W(ay),
Headers={
["Content-Type"]="application/json"
}
}

if az.StatusCode==200 then
local aA=X(az.Body)

if aA.success==true then
if aA.data.valid==true then
if ae then
if aA.data.hash==Y("true".."-"..aw.."-"..ad)then
return true
else
af"failed to verify integrity."
return false
end
else
return true
end
else
af"key is invalid."
return false
end
else
if al(aA.message,1,27)=="unique constraint violation"then
af"you already have an active key, please wait for it to expire before redeeming it."
return false
else
af(aA.message)
return false
end
end
elseif az.StatusCode==429 then
af"you are being rate limited, please wait 20 seconds and try again."
return false
else
af"server returned an invalid status code, please try again later."
return false
end
end


local ax,




















































ay=function(ax)if ag==true then return false,("A request is already being sent, please slow down.")else ag=true end local ay,az=au(),as.."/public/whitelist/"..ak(ac).."?identifier="..Y(ap()).."&key="..ax if ae then az=az.."&nonce="..ay end local aA=ai{Url=az,Method="GET",}ag=false if aA.StatusCode==200 then local aB=X(aA.Body)if aB.success==true then if aB.data.valid==true then if ae then if aB.data.hash==Y("true".."-"..ay.."-"..ad)then return true,""else return false,("failed to verify integrity.")end else return true end else if al(ax,1,4)=="KEY_"then return true,aw(ax)else return false,("Key is invalid.")end end else return false,(aB.message)end elseif aA.StatusCode==429 then return false,("You are being rate limited, please wait 20 seconds and try again.")else return false,("Server returned an invalid status code, please try again later.")end end,function(ax)
local ay,
az=au(),as.."/public/flag/"..ak(ac).."?name="..ax

if ae then
az=az.."&nonce="..ay
end

local aA=ai{
Url=az,
Method="GET",
}

if aA.StatusCode==200 then
local aB=X(aA.Body)

if aB.success==true then
if ae then
if aB.data.hash==Y(ak(aB.data.value).."-"..ay.."-"..ad)then
return aB.data.value
else
af"failed to verify integrity."
return nil
end
else
return aB.data.value
end
else
af(aB.message)
return nil
end
else
return nil
end
end


return{
Verify=ax,
GetFlag=ay,
Copy=av,
}
end


return Z end function a.h()






local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ab,
ac=aa(game:GetService"HttpService"),{}

function ac.New(ad)
local ae,


af,ag=gethwid or function()return aa(game:GetService"Players").LocalPlayer.UserId end,request or http_request or syn_request,setclipboard or toclipboard

function ValidateKey(ah)
local ai,

aj="https://api.pandauth.com/api/v1/keys/validate",{
ServiceID=ad,
HWID=tostring(ae()),
Key=tostring(ah),
}

local ak=ab:JSONEncode(aj)
local al,am=pcall(function()
return af{
Url=ai,
Method="POST",
Headers={
["User-Agent"]="Roblox/Exploit",
["Content-Type"]="application/json",
},
Body=ak,
}
end)

if al and am then
if am.Success then
local an,ao=pcall(function()
return ab:JSONDecode(am.Body)
end)

if an and ao then
if ao.Authenticated_Status and ao.Authenticated_Status=="Success"then
return true,"Authenticated"
else
local ap=ao.Note or"Unknown reason"
return false,"Authentication failed: "..ap
end
else
return false,"JSON decode error"
end
else
warn(
" HTTP request was not successful. Code: "
..tostring(am.StatusCode)
.." Message: "
..am.StatusMessage
)
return false,"HTTP request failed: "..am.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://new.pandadevelopment.net/getkey/"..tostring(ad).."?hwid="..tostring(ae())
end

function CopyLink()
return ag(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ac end function a.i()







local aa={}

function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae,
af=loadstring(game.HttpGet and game:HttpGet(ad)or HttpService:GetAsync(ad))(),setclipboard or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag)


if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return aa end function a.j()









local aa={}

function aa.New(ab,ac,ad)
JunkieProtected.API_KEY=ac
JunkieProtected.PROVIDER=ad
JunkieProtected.SERVICE_ID=ab local ae, af=function(

ae)
if not ae or ae==""then
print"No key provided!"

return false,"No key provided. Please get a key."
end

local af=JunkieProtected.IsKeylessMode()
if af and af.keyless_mode then
print"Keyless mode enabled. Starting script..."
return true,"Keyless mode enabled. Starting script..."
end

local ag=JunkieProtected.ValidateKey{Key=ae}
if ag=="valid"then
print"Key is valid! Starting script..."
load()
if _G.JD_IsPremium then
print"Premium user detected!"
else
print"Standard user"
end

return true,"Key is valid!"
else
local ah=JunkieProtected.GetKeyLink()
print"Invalid key!"

return false,"Invalid key. Get one from:"..ah
end end, function()



local ae=JunkieProtected.GetKeyLink()

if setclipboard then
setclipboard(ae)
end end

return{
Verify=ae,
Copy=af
}
end

return aa end function a.k()



return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=a.load'g'.New
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=a.load'h'.New
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=a.load'i'.New
},
junkiedevelopment={
Name="Junkie Development",
Icon="rbxassetid://106310347705078",
Args={"ServiceId","ApiKey","Provider"},

New=a.load'j'.New
},


}end function a.l()



return[[
{
    "name": "windui",
    "version": "1.6.65",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "bash build/build.sh dev $INPUT_FILE",
        "build": "bash build/build.sh build $INPUT_FILE",
        "live": "python3 -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "example-live-build": "INPUT_FILE=main_example.lua npm run live-build",
        "updater": "python3 updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}

]]end function a.m()

local aa,

ab={},a.load'd'
local ac,
ad=ab.New,ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Primary"
local am,
an=al or(not ak and 10 or 999),nil
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local ao=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3=ah~="White"and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 0.9,
}),

ab.NewRoundFrame(am,"Squircle",{



ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(am,"Shadow-sm",{



ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not ak,
}),

ab.NewRoundFrame(am,"SquircleGlass",{
ThemeTag={
ImageColor3="White",
},
Size=UDim2.new(1,1,1,1),

ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Outline",
},{













}),

ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
an,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

ab.AddSignal(ao.MouseEnter,function()
ad(ao.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(ao.MouseLeave,function()
ad(ao.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(ao.MouseButton1Click,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return ao
end

return aa end function a.n()

local aa,

ab={},a.load'd'
local ac,ad=ab.New,
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al,am)
ah=ah or"Input"
local an,
ao=ak or 10,nil
if af and af~=""then
ao=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ap=ah=="Textarea"

local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,ao and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ap,
MultiLine=ap,
TextXAlignment="Left",
TextYAlignment=ah~="Textarea"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local ar=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(an,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not am and ab.NewRoundFrame(an-1,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=0.8,
})or nil,
ab.NewRoundFrame(an,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah~="Textarea"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah~="Textarea"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah~="Textarea"and"Center"or"Top",
HorizontalAlignment="Left",
}),
ao,
aq,
}),
}),
})










if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end

return ar
end

return aa end function a.o()

local aa=a.load'd'
local ab,
ac,




ad=aa.New,aa.Tween,{
Holder=nil,

Parent=nil,
}

function ad.Create(ae,af,ag,ah,ai)
local aj={
UICorner=28,
UIPadding=12,

Window=ag,
WindUI=ah,

UIElements={},
}

if ae then
aj.UIPadding=0
end
if ae then
aj.UICorner=26
end

af=af or"Dialog"

if not ae then
aj.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(ag and ag.UIElements and ag.UIElements.Main and ag.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ag.UICorner),
}),
})
end

ab("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

aj.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3=af.."Background",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,aj.UIPadding),
PaddingLeft=UDim.new(0,aj.UIPadding),
PaddingRight=UDim.new(0,aj.UIPadding),
PaddingBottom=UDim.new(0,aj.UIPadding),
}),
})

aj.UIElements.MainContainer=aa.NewRoundFrame(aj.UICorner,"Squircle",{
Visible=false,

ImageTransparency=ae and 0.15 or 0,
Parent=ai or aj.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3=af.."Background",
ImageTransparency=af.."BackgroundTransparency",
},
ZIndex=9999,
},{






aj.UIElements.Main,




















})

function aj.Open(ak)
if not ae then
aj.UIElements.FullScreen.Visible=true
aj.UIElements.FullScreen.Active=true
end

task.spawn(function()
aj.UIElements.MainContainer.Visible=true

if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=0.65}):Play()
end
ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()


task.spawn(function()
task.wait(0.05)
aj.UIElements.Main.Visible=true
end)
end)
end
function aj.Close(ak)
if not ae then
ac(aj.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
aj.UIElements.FullScreen.Active=false
task.spawn(function()
task.wait(0.1)
aj.UIElements.FullScreen.Visible=false
end)
end
aj.UIElements.Main.Visible=false

ac(aj.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()



task.spawn(function()
task.wait(0.1)
if not ae then
aj.UIElements.FullScreen:Destroy()
else
aj.UIElements.MainContainer:Destroy()
end
end)

return function()end
end


return aj
end

return ad end function a.p()

local aa,

ab={},a.load'd'
local ac,
ad,

ae,
af=ab.New,ab.Tween,a.load'm'.New,a.load'n'.New

function aa.new(ag,ah,ai,aj)
local ak=a.load'o'
local al,

am,

an,

ao,

ap=ak.Create(true,"Popup",ag.Window,ag.WindUI,ag.WindUI.ScreenGui.KeySystem),{},nil,(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200,430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ap=430+(ao/2)
end

al.UIElements.Main.AutomaticSize="Y"
al.UIElements.Main.Size=UDim2.new(0,ap,0,0)

local aq

if ag.Icon then
aq=
ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar,










as=ac("TextLabel",{AutomaticSize="XY",BackgroundTransparency=1,Text=ag.KeySystem.Title or ag.Title,FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),ThemeTag={TextColor3="Text",},TextSize=20,}),ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="密钥系统",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au,













av,



aw=ac("Frame",{AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,},{at,as,}),af("输入密钥","key",nil,"Input",function(au)an=au end),nil
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax,















ay=ac("Frame",{Size=UDim2.new(1,0,0,42),BackgroundTransparency=1,},{ac("Frame",{BackgroundTransparency=1,AutomaticSize="X",Size=UDim2.new(0,0,1,0),},{ac("UIListLayout",{Padding=UDim.new(0,9),FillDirection="Horizontal",}),}),}),nil
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ao,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=al.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-ao or 0,1,0),
Position=UDim2.new(0,ay and ao or 0,0,0),
BackgroundTransparency=1,
Parent=al.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})





local az=ae("退出","log-out",function()
al:Close()()
end,"Tertiary",ax.Frame)

if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("获取密钥","key",function()
setclipboard(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then








local aA,
aB,
b,

c=240,false,ae("获取密钥","key",nil,"Secondary",ax.Frame),ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=b.Frame,
},{
c,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local d=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

d.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=b.Frame,
BackgroundTransparency=1,
},{
d,
})

local e=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local f=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=b,
Position=UDim2.new(1,0,1,15),
},{
e,
})

ac("TextLabel",{
Text="选择服务",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=e,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for g,h in next,ag.KeySystem.API do
local j=ag.WindUI.Services[h.Type]
if j then
local k={}
for l,n in next,j.Args do
table.insert(k,h[n])
end

local l=j.New(table.unpack(k))
l.Type=h.Type
table.insert(am,l)

local n=ab.Image(
h.Icon or j.Icon or Icons[h.Type]or"user",
h.Icon or j.Icon or Icons[h.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
n.Size=UDim2.new(0,24,0,24)

local o=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=e,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
n,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=h.Title or j.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=h.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=h.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(o.MouseEnter,function()
ad(o,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(o.InputEnded,function()
ad(o,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(o.MouseButton1Click,function()
l.Copy()
ag.WindUI:Notify{
Title="密钥系统",
Content="密钥链接已复制到剪贴板。",
Image="key",
}
end)
end
end

ab.AddSignal(b.MouseButton1Click,function()
if not aB then
ad(
f,
0.3,
{Size=UDim2.new(0,aA,0,e.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(d,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(
f,
0.25,
{Size=UDim2.new(0,aA,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(d,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end local aA=function(

aA)
al:Close()()
writefile((ag.Folder or"Temp").."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)end


local aB=ae("提交","arrow-right",function()
local aB,b=tostring(an or"empty"),
ag.Folder or ag.Title

if ag.KeySystem.KeyValidator then
local c=ag.KeySystem.KeyValidator(aB)

if c then
if ag.KeySystem.SaveKey then
aA(aB)
else
al:Close()()
task.wait(0.4)
ai(true)
end
else
ag.WindUI:Notify{
Title="密钥系统错误",
Content="Invalid key.",
Icon="triangle-alert",
}
end
elseif not ag.KeySystem.API then
local c=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aB)
or ag.KeySystem.Key==aB

if c then
if ag.KeySystem.SaveKey then
aA(aB)
else
al:Close()()
task.wait(0.4)
ai(true)
end
end
else
local c,d
for e,f in next,am do
local g,h=f.Verify(aB)
if g then
c,d=true,h
break
end
d=h
end

if c then
aA(aB)
else
ag.WindUI:Notify{
Title="密钥系统错误",
Content=d,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)

aB.AnchorPoint=Vector2.new(1,0.5)
aB.Position=UDim2.new(1,0,0.5,0)










al:Open()
end

return aa end function a.q()




local aa,ab=(cloneref or clonereference or function(aa)return aa end),function(


aa, ab, ac, ad, ae)
return(aa-ab)*(ae-ad)/(ac-ab)+ad end local ac, ad=function(


ac, ad)
local ae=aa(game:GetService"Workspace").CurrentCamera:ScreenPointToRay(ac.X,ac.Y)
return ae.Origin+ae.Direction*ad end, function()



local ac=aa(game:GetService"Workspace").CurrentCamera.ViewportSize.Y
return ab(ac,0,2560,8,56)end


return{ac,ad}end function a.r()



local aa,


ab=(cloneref or clonereference or function(aa)return aa end),a.load'd'
local ac,


ad,ae=ab.New,unpack(a.load'q')
local af,ag=Instance.new("Folder",aa(game:GetService"Workspace").CurrentCamera),function()



local af=ac("Part",{
Name="Body",
Color=Color3.new(0,0,0),
Material=Enum.Material.Glass,
Size=Vector3.new(1,1,0),
Anchored=true,
CanCollide=false,
Locked=true,
CastShadow=false,
Transparency=0.98,
},{
ac("SpecialMesh",{
MeshType=Enum.MeshType.Brick,
Offset=Vector3.new(0,0,-1E-6),
}),
})

return af end local ah=function(



ah)
local ai={}

ah=ah or 0.001
local aj,




ak={topLeft=Vector2.new(),topRight=Vector2.new(),bottomRight=Vector2.new(),},ag()
ak.Parent=af local al, am=function(

al, am)
aj.topLeft=am
aj.topRight=am+Vector2.new(al.X,0)
aj.bottomRight=am+al end, function()



local al=aa(game:GetService"Workspace").CurrentCamera
if al then
al=al.CFrame
end
local am=al
if not am then
am=CFrame.new()
end

local an,
ao,
ap,
aq=am,aj.topLeft,aj.topRight,aj.bottomRight

local ar,
as,
at=ad(ao,ah),ad(ap,ah),ad(aq,ah)

local au,
av=(as-ar).Magnitude,(as-at).Magnitude

ak.CFrame=
CFrame.fromMatrix((ar+at)/2,an.XVector,an.YVector,an.ZVector)
ak.Mesh.Scale=Vector3.new(au,av,0)end local an, ao=function(


an)
local ao=ae()
local ap,
aq=an.AbsoluteSize-Vector2.new(ao,ao),an.AbsolutePosition+Vector2.new(ao/2,ao/2)

al(ap,aq)
task.spawn(am)end, function()



local an=aa(game:GetService"Workspace").CurrentCamera
if not an then
return
end

table.insert(ai,an:GetPropertyChangedSignal"CFrame":Connect(am))
table.insert(ai,an:GetPropertyChangedSignal"ViewportSize":Connect(am))
table.insert(ai,an:GetPropertyChangedSignal"FieldOfView":Connect(am))
task.spawn(am)end


ak.Destroying:Connect(function()
for ap,aq in ai do
pcall(function()
aq:Disconnect()
end)
end
end)

ao()

return an,ak end


return function(ai)
local aj,
ak,al={},ah(ai)

local am=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
})

ab.AddSignal(am:GetPropertyChangedSignal"AbsolutePosition",function()
ak(am)
end)

ab.AddSignal(am:GetPropertyChangedSignal"AbsoluteSize",function()
ak(am)
end)

aj.AddParent=function(an)
ab.AddSignal(an:GetPropertyChangedSignal"Visible",function()

end)
end

aj.SetVisibility=function(an)
al.Transparency=an and 0.98 or 1
end

aj.Frame=am
aj.Model=al

return aj
end end function a.s()


local aa,
ab=a.load'd',a.load'r'

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{












ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{










}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{










}),
})


local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end end function a.t()



local aa,


ab=(cloneref or clonereference or function(aa)return aa end),{
AcrylicBlur=a.load'r',

AcrylicPaint=a.load's',
}

function ab.init()
local ac=Instance.new"DepthOfFieldEffect"
ac.FarIntensity=0
ac.InFocusRadius=0.1
ac.NearIntensity=1

local ad={}

function ab.Enable()
for ae,af in pairs(ad)do
af.Enabled=false
end
ac.Parent=aa(game:GetService"Lighting")
end

function ab.Disable()
for ae,af in pairs(ad)do
af.Enabled=af.enabled
end
ac.Parent=nil
end local ae=function()local ae=function(


ae)
if ae:IsA"DepthOfFieldEffect"then
ad[ae]={enabled=ae.Enabled}
end end


for af,ag in pairs(aa(game:GetService"Lighting"):GetChildren())do
ae(ag)
end

if aa(game:GetService"Workspace").CurrentCamera then
for af,ag in pairs(aa(game:GetService"Workspace").CurrentCamera:GetChildren())do
ae(ag)
end
end end


ae()
ab.Enable()
end

return ab end function a.u()

local aa,

ab={},a.load'd'
local ac,ad=ab.New,
ab.Tween


function aa.new(ae,af)
local ag,










ah={Title=ae.Title or"对话框",Content=ae.Content,Icon=ae.Icon,IconThemed=ae.IconThemed,Thumbnail=ae.Thumbnail,Buttons=ae.Buttons,IconSize=22,},a.load'o'
local ai,

aj,

ak=ah.Create(true,"Popup",ae.WindUI.Window,ae.WindUI,af),200,430
if ag.Thumbnail and ag.Thumbnail.Image then
ak=430+(aj/2)
end

ai.UIElements.Main.AutomaticSize="Y"
ai.UIElements.Main.Size=UDim2.new(0,ak,0,0)



local al

if ag.Icon then
al=ab.Image(
ag.Icon,
ag.Title..":"..ag.Icon,
0,
ae.WindUI.Window,
"Popup",
true,
ae.IconThemed,
"PopupIcon"
)
al.Size=UDim2.new(0,ag.IconSize,0,ag.IconSize)
al.LayoutOrder=-1
end


local am=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=ag.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="PopupTitle",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,al and-ag.IconSize-14 or 0,0,0)
})

local an=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),
al,am
})

local ao,












ap=ac("Frame",{AutomaticSize="Y",Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,},{an,}),nil
if ag.Content and ag.Content~=""then
ap=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.Content,
TextSize=18,
TextTransparency=.2,
ThemeTag={
TextColor3="PopupContent",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local aq,










ar=ac("Frame",{Size=UDim2.new(1,0,0,42),BackgroundTransparency=1,},{ac("UIListLayout",{Padding=UDim.new(0,9),FillDirection="Horizontal",HorizontalAlignment="Right"})}),nil
if ag.Thumbnail and ag.Thumbnail.Image then
local as
if ag.Thumbnail.Title then
as=ac("TextLabel",{
Text=ag.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=ag.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,aj,1,0),
Parent=ai.UIElements.Main,
ScaleType="Crop"
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
})
})
end

ac("Frame",{

Size=UDim2.new(1,ar and-aj or 0,1,0),
Position=UDim2.new(0,ar and aj or 0,0,0),
BackgroundTransparency=1,
Parent=ai.UIElements.Main
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
ao,
ap,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
})
}),
})

local as=a.load'm'.New

for at,au in next,ag.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ai)
end

ai:Open()


return ag
end

return aa end function a.v()
return function(aa,ab)
return{
Dark={
Name="Dark",

Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#1a1a1a",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#a1a1a1",
Background=Color3.fromHex"#101010",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

SliderIcon=Color3.fromHex"#908F95",
Primary=Color3.fromHex"#0091FF",


LabelBackground=Color3.fromHex"#000000",
LabelBackgroundTransparency=0.83,

ElementBackground=Color3.fromHex"#2A2A2C",
ElementBackgroundTransparency=0,
},

Light={
Name="Light",

Accent=Color3.fromHex"#efefef",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#ffffff",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#555555",
Background=Color3.fromHex"#FFFFFF",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
Toggle=Color3.fromHex"#33C759",
Slider=Color3.fromHex"#0091FF",
Checkbox=Color3.fromHex"#0091FF",

DropdownTabBackground=Color3.fromHex"#bebebe",
DropdownBackground=Color3.fromHex"#ffffff",

TabBackground=Color3.fromHex"#ffffff",
TabBackgroundHover=Color3.fromHex"#f3f3f3",
TabBackgroundHoverTransparency=0,
TabBackgroundActive=Color3.fromHex"#efefef",
TabBackgroundActiveTransparency=0,

PanelBackground=Color3.fromHex"#efefef",
PanelBackgroundTransparency=0,

LabelBackground=Color3.fromHex"#efefef",
LabelBackgroundTransparency=0,

ElementBackground=Color3.fromHex"#ffffff",
ElementBackgroundTransparency=0,
},

Rose={
Name="Rose",

Accent=Color3.fromHex"#be185d",
Dialog=Color3.fromHex"#4c0519",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#d67aa6",
Background=Color3.fromHex"#1f0308",
Button=Color3.fromHex"#e95f74",
Icon=Color3.fromHex"#fb7185",

ElementBackground=Color3.fromHex"#381E23",
ElementBackgroundTransparency=0,
},

Plant={
Name="Plant",

Accent=Color3.fromHex"#166534",
Dialog=Color3.fromHex"#052e16",

Text=Color3.fromHex"#f0fdf4",
Placeholder=Color3.fromHex"#4fbf7a",
Background=Color3.fromHex"#0a1b0f",
Button=Color3.fromHex"#16a34a",
Icon=Color3.fromHex"#4ade80",

ElementBackground=Color3.fromHex"#28342A",
ElementBackgroundTransparency=0,
},

Red={
Name="Red",

Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",

ElementBackground=Color3.fromHex"#322221",
ElementBackgroundTransparency=0,
},

Indigo={
Name="Indigo",

Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",

Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",

ElementBackground=Color3.fromHex"#282543",
ElementBackgroundTransparency=0,
},

Sky={
Name="Sky",

Accent=Color3.fromHex"#00d4ff",
Dialog=Color3.fromHex"#0a4d66",

Text=Color3.fromHex"#e6f7ff",
Placeholder=Color3.fromHex"#66b3cc",
Background=Color3.fromHex"#051a26",
Button=Color3.fromHex"#00a8cc",
Icon=Color3.fromHex"#2db8d9",

Toggle=Color3.fromHex"#00d9d9",
Slider=Color3.fromHex"#00d4ff",
Checkbox=Color3.fromHex"#00d4ff",

PanelBackground=Color3.fromHex"#0d3a47",
PanelBackgroundTransparency=0.8,

ElementBackground=Color3.fromHex"#172E3B",
ElementBackgroundTransparency=0,
},

Violet={
Name="Violet",

Accent=Color3.fromHex"#6d28d9",
Dialog=Color3.fromHex"#3c1361",

Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#8f7ee0",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#8b5cf6",

ElementBackground=Color3.fromHex"#342650",
ElementBackgroundTransparency=0,
},

Amber={
Name="Amber",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#b45309",Transparency=0},
["100"]={Color=Color3.fromHex"#d97706",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#451a03",Transparency=0},
["100"]={Color=Color3.fromHex"#6b2e05",Transparency=0},
},{Rotation=90}),






Text=aa:Gradient({
["0"]={Color=Color3.fromHex"#fffbeb",Transparency=0},
["100"]={Color=Color3.fromHex"#fff7ed",Transparency=0},
},{Rotation=45}),

Placeholder=aa:Gradient({
["0"]={Color=Color3.fromHex"#d1a326",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#1c1003",Transparency=0},
["100"]={Color=Color3.fromHex"#3f210d",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Icon=Color3.fromHex"#f59e0b",

Toggle=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#f59e0b",Transparency=0},
},{Rotation=45}),

Slider=Color3.fromHex"#d97706",

Checkbox=aa:Gradient({
["0"]={Color=Color3.fromHex"#d97706",Transparency=0},
["100"]={Color=Color3.fromHex"#fbbf24",Transparency=0},
},{Rotation=45}),

PanelBackground=Color3.fromHex"#FFFFFF",
PanelBackgroundTransparency=0.95,

ElementBackground=Color3.fromHex"#3A2E22",
ElementBackgroundTransparency=0,
},

Emerald={
Name="Emerald",

Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",

Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",

ElementBackground=Color3.fromHex"#202E2A",
ElementBackgroundTransparency=0,
},

Midnight={
Name="Midnight",

Accent=Color3.fromHex"#1e3a8a",
Dialog=Color3.fromHex"#0c1e42",

Text=Color3.fromHex"#dbeafe",
Placeholder=Color3.fromHex"#2f74d1",
Background=Color3.fromHex"#0a0f1e",
Button=Color3.fromHex"#2563eb",
Primary=Color3.fromHex"#2563eb",
Icon=Color3.fromHex"#5591f4",

ElementBackground=Color3.fromHex"#242836",
ElementBackgroundTransparency=0,
},

Crimson={
Name="Crimson",

Accent=Color3.fromHex"#b91c1c",
Dialog=Color3.fromHex"#450a0a",

Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#6f757b",
Background=Color3.fromHex"#0c0404",
Button=Color3.fromHex"#991b1b",
Icon=Color3.fromHex"#dc2626",

ElementBackground=Color3.fromHex"#251F1F",
ElementBackgroundTransparency=0,
},

MonokaiPro={
Name="Monokai Pro",

Accent=Color3.fromHex"#fc9867",
Dialog=Color3.fromHex"#1e1e1e",

Text=Color3.fromHex"#fcfcfa",
Placeholder=Color3.fromHex"#afafaf",
Background=Color3.fromHex"#191622",
Button=Color3.fromHex"#ab9df2",
Icon=Color3.fromHex"#a9dc76",

ElementBackground=Color3.fromHex"#323039",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=23,
},
},

CottonCandy={
Name="Cotton Candy",

Accent=Color3.fromHex"#ec4899",
Dialog=Color3.fromHex"#2d1b3d",

Text=Color3.fromHex"#fdf2f8",
Placeholder=Color3.fromHex"#8a5fd3",
Background=Color3.fromHex"#1a0b2e",
Button=Color3.fromHex"#d946ef",
Slider=Color3.fromHex"#d946ef",
Icon=Color3.fromHex"#06b6d4",

ElementBackground=Color3.fromHex"#312643",
ElementBackgroundTransparency=0,
},

Mellowsi={
Name="Mellowsi",

Accent=Color3.fromHex"#342A1E",
Dialog=Color3.fromHex"#291C13",

Text=Color3.fromHex"#F5EBDD",
Placeholder=Color3.fromHex"#9C8A73",
Background=Color3.fromHex"#1C1002",
Button=Color3.fromHex"#342A1E",
Icon=Color3.fromHex"#C9B79C",

Toggle=Color3.fromHex"#a9873f",
Slider=Color3.fromHex"#C9A24D",
Checkbox=Color3.fromHex"#C9A24D",

ElementBackground=Color3.fromHex"#33291E",
ElementBackgroundTransparency=0,

Metadata={
PullRequest=52,
},
},

Rainbow={
Name="Rainbow",

Accent=aa:Gradient({
["0"]={Color=Color3.fromHex"#00ff41",Transparency=0},
["33"]={Color=Color3.fromHex"#00ffff",Transparency=0},
["66"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["100"]={Color=Color3.fromHex"#8000ff",Transparency=0},
},{Rotation=45}),

Dialog=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#8000ff",Transparency=0},
["50"]={Color=Color3.fromHex"#0080ff",Transparency=0},
["75"]={Color=Color3.fromHex"#00ff80",Transparency=0},
["100"]={Color=Color3.fromHex"#ff8000",Transparency=0},
},{Rotation=135}),


Text=Color3.fromHex"#ffffff",
Placeholder=Color3.fromHex"#00ff80",

Background=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0040",Transparency=0},
["20"]={Color=Color3.fromHex"#ff4000",Transparency=0},
["40"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["60"]={Color=Color3.fromHex"#00ff40",Transparency=0},
["80"]={Color=Color3.fromHex"#0040ff",Transparency=0},
["100"]={Color=Color3.fromHex"#4000ff",Transparency=0},
},{Rotation=90}),

Button=aa:Gradient({
["0"]={Color=Color3.fromHex"#ff0080",Transparency=0},
["25"]={Color=Color3.fromHex"#ff8000",Transparency=0},
["50"]={Color=Color3.fromHex"#ffff00",Transparency=0},
["75"]={Color=Color3.fromHex"#80ff00",Transparency=0},
["100"]={Color=Color3.fromHex"#00ffff",Transparency=0},
},{Rotation=60}),

Icon=Color3.fromHex"#ffffff",
},
}
end end function a.w()

local aa,

ab={},a.load'd'
local ac,ad=ab.New,
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj)
local ak,
al=ai or 10,nil
if af and af~=""then
al=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local am=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,al and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local an=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ak,"Squircle",{
ThemeTag={
ImageColor3="Placeholder",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
}),
not aj and ab.NewRoundFrame(ak,"SquircleGlass",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,1,1,1),
ImageTransparency=0.9,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})or nil,
ab.NewRoundFrame(ak,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3="LabelBackground",
ImageTransparency="LabelBackgroundTransparency",
},


},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
al,
am,
}),
}),
})

return an
end

return aa end function a.x()

local aa,

ab={},cloneref or clonereference or function(aa)
return aa
end
local ac,

ad=ab(game:GetService"UserInputService"),a.load'd'
local ae=ad.New

function aa.New(af,ag,ah,ai,aj)
local ak=ae("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})

local al=ad.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=ak,
})

local am,









an,
ao,
ap,aq,ar=ae("Frame",{Size=UDim2.new(1,12,1,12),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Active=true,ZIndex=999,Parent=al,}),ad:GenerateUniqueID(),false,nil,nil,function()


local am,
an=af.AbsoluteCanvasSize.Y,af.AbsoluteWindowSize.Y

if am<=an then
al.Visible=false
return
end

al.Visible=true

local ao=math.clamp(an/am,0.05,1)
al.Size=UDim2.new(1,0,ao,0)

local ap,
aq=am-an,1-ao

if ap>0 then
local ar=af.CanvasPosition.Y/ap
al.Position=UDim2.new(0,0,math.clamp(ar*aq,0,aq),0)
else
al.Position=UDim2.new(0,0,0,0)
end end local as=function()



if aj.CurrentInput==an then
aj.CurrentInput=nil
end
ao=false
af.ScrollingEnabled=true
if ap then
ap:Disconnect()
end
if aq then
aq:Disconnect()
end end


ad.AddSignal(am.InputBegan,function(at)
if
at.UserInputType~=Enum.UserInputType.MouseButton1
and at.UserInputType~=Enum.UserInputType.Touch
then
return
end
if ao then
return
end
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=an

ao=true
af.ScrollingEnabled=false

local au,
av=at.Position.Y,af.CanvasPosition.Y

ap=ac.InputChanged:Connect(function(aw)
if
aw.UserInputType==Enum.UserInputType.MouseMovement
or aw.UserInputType==Enum.UserInputType.Touch
then
local ax,

ay,
az=aw.Position.Y-au,af.AbsoluteCanvasSize.Y,af.AbsoluteWindowSize.Y
local aA,

aB,
b=math.max(ay-az,0),ak.AbsoluteSize.Y,al.AbsoluteSize.Y
local c=math.max(aB-b,1)

local d=ax*(aA/c)

af.CanvasPosition=
Vector2.new(af.CanvasPosition.X,math.clamp(av+d,0,aA))
end
end)

aq=ac.InputEnded:Connect(function(aw)
if aw.UserInputType==at.UserInputType then
if aj.CurrentInput and aj.CurrentInput~=an then
return
end

aj.CurrentInput=nil

as()
end
end)
end)

ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",ar)
ad.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",ar)
ad.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",ar)

ar()

return ak
end

return aa end function a.y()

local aa,

ab={},a.load'd'
local ac,
ad=ab.New,ab.Tween

function aa.New(ae,af,ag)
local ah,













ai={Title=af.Title or"Tag",Icon=af.Icon,Color=af.Color or Color3.fromHex"#315dff",Radius=af.Radius or 999,Border=af.Border or false,TagFrame=nil,Height=26,Padding=10,TextSize=14,IconSize=16,},nil
if ah.Icon then
ai=ab.Image(ah.Icon,ah.Icon,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.ImageLabel.ImageColor3=typeof(ah.Color)=="Color3"
and ab.GetTextColorForHSB(ah.Color)
or typeof(ah.Color)=="string"
and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme)))
end

local aj,










ak=ac("TextLabel",{BackgroundTransparency=1,AutomaticSize="XY",TextSize=ah.TextSize,FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),Text=ah.Title,TextColor3=typeof(ah.Color)=="Color3"and ab.GetTextColorForHSB(ah.Color)or typeof(ah.Color)=="string"and(ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))),}),nil

if typeof(ah.Color)=="table"then
ak=ac"UIGradient"
for al,am in next,ah.Color do
ak[al]=am
end

aj.TextColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
if ai then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
end

local al=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color
or typeof(ah.Color)=="table"and Color3.new(1,1,1)
or nil,
ThemeTag=typeof(ah.Color)=="string"and{
ImageColor3=ah.Color,
},
},{
ak,
ab.NewRoundFrame(ah.Radius+1,"SquircleGlass",{
Size=UDim2.new(1,1,1,1),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0.75,
}),
ac("Frame",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Name="Content",
BackgroundTransparency=1,
},{
ai,
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,ah.Padding/1.5),
}),
}),
})

function ah.SetTitle(am,an)
ah.Title=an
aj.Text=an

return ah
end

function ah.SetColor(am,an)
ah.Color=an
if typeof(an)=="table"then
local ao=ab.GetAverageColor(an)
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(ao)}):Play()
local ap=al:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=al})
for aq,ar in next,an do
ap[aq]=ar
end
ad(al,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if ak then
ak:Destroy()
end
ad(aj,0.06,{TextColor3=ab.GetTextColorForHSB(an)}):Play()
if ai then
ad(ai.ImageLabel,0.06,{ImageColor3=ab.GetTextColorForHSB(an)}):Play()
end
ad(al,0.06,{ImageColor3=an}):Play()
end

return ah
end

function ah.SetIcon(am,an)
ah.Icon=an

if an then
ai=ab.Image(an,an,0,af.Window,"Tag",false)

ai.Size=UDim2.new(0,ah.IconSize,0,ah.IconSize)
ai.Parent=al

if typeof(ah.Color)=="Color3"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ah.Color)
elseif typeof(ah.Color)=="table"then
ai.ImageLabel.ImageColor3=ab.GetTextColorForHSB(ab.GetAverageColor(ak))
end
else
if ai then
ai:Destroy()
ai=nil
end
end
return ah
end

function ah.Destroy(am)
al:Destroy()
return ah
end

ab:OnThemeChange(function(am,an)
aj.TextColor3=ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
ai.ImageLabel.ImageColor3=
ab.GetTextColorForHSB(ab.GetThemeProperty(ah.Color,ab.Theme))
end)

return ah
end

return aa end function a.z()

local aa=(cloneref or clonereference or function(aa)return aa end)


local ab,
ac,

ad,

ae=aa(game:GetService"RunService"),aa(game:GetService"HttpService"),nil,nil
ae={
Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(af)
return{
__type=af.__type,
value=af.Default:ToHex(),
transparency=af.Transparency or nil,
}
end,
Load=function(af,ag)
if af and af.Update then
af:Update(Color3.fromHex(ag.value),ag.transparency or nil)
end
end
},
Dropdown={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Select then
af:Select(ag.value)
end
end
},
Input={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Keybind={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
Slider={
Save=function(af)
return{
__type=af.__type,
value=af.Value.Default,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(tonumber(ag.value))
end
end
},
Toggle={
Save=function(af)
return{
__type=af.__type,
value=af.Value,
}
end,
Load=function(af,ag)
if af and af.Set then
af:Set(ag.value)
end
end
},
}
}

function ae.Init(af,ag)
if not ag.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end
if ab:IsStudio()or not writefile then
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return false
end

ad=ag
ae.Folder=ad.Folder
ae.Path="WindUI/"..tostring(ae.Folder).."/config/"

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

local ah=ae:AllConfigs()

for ai,aj in next,ah do
if isfile and readfile and isfile(aj..".json")then
ae.Configs[aj]=readfile(aj..".json")
end
end

return ae
end

function ae.SetPath(af,ag)
if not ag then
warn"[ WindUI.ConfigManager ] Custom path is not specified."
return false
end

ae.Path=ag
if not ag:match"/$"then
ae.Path=ag.."/"
end

if not isfolder(ae.Path)then
makefolder(ae.Path)
end

return true
end

function ae.CreateConfig(af,ag,ah)
local ai={
Path=ae.Path..ag..".json",
Elements={},
CustomData={},
AutoLoad=ah or false,
Version=1.2,
}

if not ag then
return false,"No config file is selected"
end

function ai.SetAsCurrent(aj)
ad:SetCurrentConfig(ai)
end

function ai.Register(aj,ak,al)
ai.Elements[ak]=al
end

function ai.Set(aj,ak,al)
ai.CustomData[ak]=al
end

function ai.Get(aj,ak)
return ai.CustomData[ak]
end

function ai.SetAutoLoad(aj,ak)
ai.AutoLoad=ak
end

function ai.Save(aj)
if ad.PendingFlags then
for ak,al in next,ad.PendingFlags do
ai:Register(ak,al)
end
end

local ak={
__version=ai.Version,
__elements={},
__autoload=ai.AutoLoad,
__custom=ai.CustomData
}

for al,am in next,ai.Elements do
if ae.Parser[am.__type]then
ak.__elements[tostring(al)]=ae.Parser[am.__type].Save(am)
end
end

local al=ac:JSONEncode(ak)
if writefile then
writefile(ai.Path,al)
end

return ak
end

function ai.Load(aj)
if isfile and not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
local ak=readfile or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return ac:JSONDecode(ak(ai.Path))
end)

if not ak then
return false,"Failed to parse config file"
end

if not al.__version then
local am={
__version=ai.Version,
__elements=al,
__custom={}
}
al=am
end

if ad.PendingFlags then
for am,an in next,ad.PendingFlags do
ai:Register(am,an)
end
end

for am,an in next,(al.__elements or{})do
if ai.Elements[am]and ae.Parser[an.__type]then
task.spawn(function()
ae.Parser[an.__type].Load(ai.Elements[am],an)
end)
end
end

ai.CustomData=al.__custom or{}

return ai.CustomData
end

function ai.Delete(aj)
if not delfile then
return false,"delfile function is not available"
end

if not isfile(ai.Path)then
return false,"Config file does not exist"
end

local ak,al=pcall(function()
delfile(ai.Path)
end)

if not ak then
return false,"Failed to delete config file: "..tostring(al)
end

ae.Configs[ag]=nil

if ad.CurrentConfig==ai then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ai.GetData(aj)
return{
elements=ai.Elements,
custom=ai.CustomData,
autoload=ai.AutoLoad
}
end


if isfile(ai.Path)then
local aj,ak=pcall(function()
return ac:JSONDecode(readfile(ai.Path))
end)

if aj and ak and ak.__autoload then
ai.AutoLoad=true

task.spawn(function()
task.wait(0.5)
local al,am=pcall(function()
return ai:Load()
end)
if al then
if ad.Debug then print("[ WindUI.ConfigManager ] AutoLoaded config: "..ag)end
else
warn("[ WindUI.ConfigManager ] Failed to AutoLoad config: "..ag.." - "..tostring(am))
end
end)
end
end


ai:SetAsCurrent()
ae.Configs[ag]=ai
return ai
end

function ae.Config(af,ag,ah)
return ae:CreateConfig(ag,ah)
end

function ae.GetAutoLoadConfigs(af)
local ag={}

for ah,ai in pairs(ae.Configs)do
if ai.AutoLoad then
table.insert(ag,ah)
end
end

return ag
end

function ae.DeleteConfig(af,ag)
if not delfile then
return false,"delfile function is not available"
end

local ah=ae.Path..ag..".json"

if not isfile(ah)then
return false,"Config file does not exist"
end

local ai,aj=pcall(function()
delfile(ah)
end)

if not ai then
return false,"Failed to delete config file: "..tostring(aj)
end

ae.Configs[ag]=nil

if ad.CurrentConfig and ad.CurrentConfig.Path==ah then
ad.CurrentConfig=nil
end

return true,"Config deleted successfully"
end

function ae.AllConfigs(af)
if not listfiles then return{}end

local ag={}
if not isfolder(ae.Path)then
makefolder(ae.Path)
return ag
end

for ah,ai in next,listfiles(ae.Path)do
local aj=ai:match"([^\\/]+)%.json$"
if aj then
table.insert(ag,aj)
end
end

return ag
end

function ae.GetConfig(af,ag)
return ae.Configs[ag]
end

return ae end function a.A()
local aa,

ab={},a.load'd'
local ac,
ad,


ae=ab.New,ab.Tween,(cloneref or clonereference or function(ac)return ac end)


local af=ae(game:GetService"UserInputService")


function aa.New(ag)
local ah,



ai,













aj,







ak,


















al,







am,










an={Button=nil},nil,ac("TextLabel",{Text=ag.Title,TextSize=17,FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),BackgroundTransparency=1,AutomaticSize="XY",}),ac("Frame",{Size=UDim2.new(0,36,0,36),BackgroundTransparency=1,Name="Drag",},{ac("ImageLabel",{Image=ab.Icon"move"[1],ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,ImageRectSize=ab.Icon"move"[2].ImageRectSize,Size=UDim2.new(0,18,0,18),BackgroundTransparency=1,Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),ThemeTag={ImageColor3="Icon",},ImageTransparency=.3,})}),ac("Frame",{Size=UDim2.new(0,1,1,0),Position=UDim2.new(0,36,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=.9,}),ac("Frame",{Size=UDim2.new(0,0,0,0),Position=UDim2.new(0.5,0,0,28),AnchorPoint=Vector2.new(0.5,0.5),Parent=ag.Parent,BackgroundTransparency=1,Active=true,Visible=false,}),ac("UIScale",{
Scale=1,
})

local ao=ac("Frame",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=am,
Active=false,
BackgroundTransparency=.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{
an,
ac("UICorner",{
CornerRadius=UDim.new(1,0)
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff")
})
}),
ak,
al,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4)
}),
ai,
ac("UIListLayout",{
Padding=UDim.new(0,ag.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
})
})

ah.Button=ao



function ah.SetIcon(ap,aq)
if ai then
ai:Destroy()
end
if aq then
ai=ab.Image(
aq,
ag.Title,
0,
ag.Folder,
"OpenButton",
true,
ag.IconThemed
)
ai.Size=UDim2.new(0,22,0,22)
ai.LayoutOrder=-1
ai.Parent=ah.Button.TextButton
end
end

if ag.Icon then
ah:SetIcon(ag.Icon)
end



ab.AddSignal(ao:GetPropertyChangedSignal"AbsoluteSize",function()
am.Size=UDim2.new(
0,ao.AbsoluteSize.X,
0,ao.AbsoluteSize.Y
)
end)

ab.AddSignal(ao.TextButton.MouseEnter,function()
ad(ao.TextButton,.1,{BackgroundTransparency=.93}):Play()
end)
ab.AddSignal(ao.TextButton.MouseLeave,function()
ad(ao.TextButton,.1,{BackgroundTransparency=1}):Play()
end)

local ap,
aq,

ar=false,nil,ab.Drag(am,{ao.TextButton})

ab.AddSignal(ao.TextButton.InputBegan,function(as)
if as.UserInputType==Enum.UserInputType.MouseButton1 or as.UserInputType==Enum.UserInputType.Touch then
ap=false
aq=as.Position
end
end)
ab.AddSignal(af.InputChanged,function(as)
if not aq then return end
if as.UserInputType==Enum.UserInputType.MouseMovement or as.UserInputType==Enum.UserInputType.Touch then
if(as.Position-aq).Magnitude>8 then
ap=true
end
end
end)
ab.AddSignal(af.InputEnded,function(as)
if as.UserInputType==Enum.UserInputType.MouseButton1 or as.UserInputType==Enum.UserInputType.Touch then
aq=nil
end
end)

function ah.WasDragged(as)
return ap
end


function ah.Visible(as,at)
am.Visible=at
end

function ah.SetScale(as,at)
an.Scale=at
end

function ah.Edit(as,at)
local au={
Title=at.Title,
Icon=at.Icon,
Enabled=at.Enabled,
Position=at.Position,
OnlyIcon=at.OnlyIcon or false,
Draggable=at.Draggable or nil,
OnlyMobile=at.OnlyMobile,
CornerRadius=at.CornerRadius or UDim.new(1,0),
StrokeThickness=at.StrokeThickness or 2,
Scale=at.Scale or 1,
Color=at.Color
or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}



if au.Enabled==false then
ag.IsOpenButtonEnabled=false
end

if au.OnlyMobile~=false then
au.OnlyMobile=true
else
ag.IsPC=false
end


if au.Draggable==false and ak and al then
ak.Visible=au.Draggable
al.Visible=au.Draggable

if ar then
ar:Set(au.Draggable)
end
end

if au.Position and am then
am.Position=au.Position
end

if au.OnlyIcon==true and aj then
aj.Visible=false

if ak then ak.Visible=false end
if al then al.Visible=false end
ao.AutomaticSize="None"
ao.Size=UDim2.new(0,48,0,48)
ao.TextButton.AutomaticSize="None"
ao.TextButton.Size=UDim2.new(1,0,1,0)
ao.TextButton.UIPadding.PaddingLeft=UDim.new(0,0)
ao.TextButton.UIPadding.PaddingRight=UDim.new(0,0)
local av=ao.TextButton:FindFirstChildWhichIsA"UIListLayout"
if av then
av.HorizontalAlignment="Center"
av.VerticalAlignment="Center"
av.Padding=UDim.new(0,0)
end
elseif au.OnlyIcon==false then
aj.Visible=true
ao.TextButton.UIPadding.PaddingLeft=UDim.new(0,11)
ao.TextButton.UIPadding.PaddingRight=UDim.new(0,11)
end





if aj then
if au.Title then
aj.Text=au.Title
ab:ChangeTranslationKey(aj,au.Title)
elseif au.Title==nil then

end
end

if au.Icon then
ah:SetIcon(au.Icon)
end

ao.UIStroke.UIGradient.Color=au.Color
if Glow then
Glow.UIGradient.Color=au.Color
end

ao.UICorner.CornerRadius=au.CornerRadius
ao.TextButton.UICorner.CornerRadius=UDim.new(au.CornerRadius.Scale,au.CornerRadius.Offset-4)
ao.UIStroke.Thickness=au.StrokeThickness

ah:SetScale(au.Scale)
end

return ah
end



return aa end function a.B()
local aa,

ab={},a.load'd'
local ac,
ad=ab.New,ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={
Container=nil,
TooltipSize=16,

TooltipArrowSizeX=ai=="Small"and 16 or 24,
TooltipArrowSizeY=ai=="Small"and 6 or 9,

PaddingX=ai=="Small"and 12 or 14,
PaddingY=ai=="Small"and 7 or 9,

Radius=999,

TitleFrame=nil,
}

ah=ah or""
aj=aj~=false

local al=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=aj,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=ai=="Small"and 15 or 17,
TextTransparency=1,
ThemeTag={
TextColor3="Tooltip"..ah.."Text",
}
})

ak.TitleFrame=al

local am=ac("UIScale",{
Scale=.9
})

local an=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge)
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=ag,
Name="Arrow",
},{
ac("ImageLabel",{
Size=UDim2.new(0,ak.TooltipArrowSizeX,0,ak.TooltipArrowSizeY),
BackgroundTransparency=1,

Image="rbxassetid://105854070513330",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
},{










}),
}),
ab.NewRoundFrame(ak.Radius,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Tooltip"..ah,
},
ImageTransparency=1,
Name="Background",
},{



ac("Frame",{



AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center"
}),

al,
ac("UIPadding",{
PaddingTop=UDim.new(0,ak.PaddingY),
PaddingLeft=UDim.new(0,ak.PaddingX),
PaddingRight=UDim.new(0,ak.PaddingX),
PaddingBottom=UDim.new(0,ak.PaddingY),
}),
})
}),
am,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ak.Container=an

function ak.Open(ao)
an.Visible=true


ad(an.Background,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.22,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ak.Close(ao,ap)

ad(an.Background,.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(an.Arrow.ImageLabel,.2,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al,.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(am,.35,{Scale=.9},Enum.EasingStyle.Quint,Enum.EasingDirection.In):Play()

ap=ap~=false
if ap then
task.wait(.35)

an.Visible=false
an:Destroy()
end
end

return ak
end



return aa end function a.C()
game:GetService"ReplicatedStorage"
local aa=a.load'd'
local ab,
ac,
ad,

ae=aa.New,aa.NewRoundFrame,aa.Tween,(cloneref or clonereference or function(ab)
return ab
end)

ae(game:GetService"UserInputService")

local af,ag,ah=a.load'y',function(

af)
local ag,ah,ai=af.R,af.G,af.B
local aj,
ak=math.max(ag,ah,ai),math.min(ag,ah,ai)
local al,

am=aj-ak,0
if al~=0 then
if aj==ag then
am=(ah-ai)/al%6
elseif aj==ah then
am=(ai-ag)/al+2
else
am=(ag-ah)/al+4
end
am=am*60
else
am=0
end

local an,
ao=(aj==0)and 0 or(al/aj),aj

return{
h=math.floor(am+0.5),
s=an,
b=ao,
}end,function(


af)
local ag,
ah,
ai=af.R,af.G,af.B
return 0.299*ag+0.587*ah+0.114*ai end local ai=function(


ai)
local aj=ag(ai)local
ak, al, am=aj.h, aj.s, aj.b
if ah(ai)>0.5 then
return Color3.fromHSV(ak/360,0,0.05)
else
return Color3.fromHSV(ak/360,0,0.98)
end end


return function(aj)
local ak={
Title=aj.Title,
Desc=aj.Desc or nil,
Hover=aj.Hover,
Thumbnail=aj.Thumbnail,
ThumbnailSize=aj.ThumbnailSize or 80,
Image=aj.Image,
IconThemed=aj.IconThemed or false,
ImageSize=aj.ImageSize or 30,
Color=aj.Color,
Scalable=aj.Scalable,
Parent=aj.Parent,
Justify=aj.Justify or"Between",
UIPadding=aj.Window.ElementConfig.UIPadding,
UICorner=aj.Window.ElementConfig.UICorner,
Size=aj.Size or"Default",
Tags=aj.Tags or{},
UIElements={},

Index=aj.Index,
}

local al,
am,

an,
ao,
ap,


aq,

ar,
as=ak.Size=="Small"and-4 or ak.Size=="Large"and 4 or 0,ak.Size=="Small"and-4 or ak.Size=="Large"and 4 or 0,ak.ImageSize,ak.ThumbnailSize,true,0,nil,nil
if ak.Thumbnail then
ar=aa.Image(
ak.Thumbnail,
ak.Title,
aj.Window.NewElements and ak.UICorner-11 or(ak.UICorner-4),
aj.Window.Folder,
"Thumbnail",
false,
ak.IconThemed
)
ar.Size=UDim2.new(1,0,0,ao)
end
if ak.Image then
as=aa.Image(
ak.Image,
ak.Title,
aj.Window.NewElements and ak.UICorner-11 or(ak.UICorner-4),
aj.Window.Folder,
"Image",
ak.IconThemed,
not ak.Color and true or false,
"ElementIcon"
)

if typeof(ak.Color)=="string"and not string.find(ak.Image,"rbxthumb")then
as.ImageLabel.ImageColor3=ai(Color3.fromHex(aa.Colors[ak.Color]))
elseif typeof(ak.Color)=="Color3"and not string.find(ak.Image,"rbxthumb")then
as.ImageLabel.ImageColor3=ai(ak.Color)
end

as.Size=UDim2.new(0,an,0,an)

aq=an
end local at=function(

at, au)
local av=typeof(ak.Color)=="string"
and ai(Color3.fromHex(aa.Colors[ak.Color]))
or typeof(ak.Color)=="Color3"and ai(ak.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=at or"",
TextSize=au=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not ak.Color and("Element"..au)or nil,
},
TextColor3=ak.Color and av or nil,
TextTransparency=au=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(ak.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=ak.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,au=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})end


local au,
av=at(ak.Title,"Title"),at(ak.Desc,"Desc")
if not ak.Title or ak.Title==""then
av.Visible=false
end
if not ak.Desc or ak.Desc==""then
av.Visible=false
end

ak.UIElements.Title=au
ak.UIElements.Desc=av

ak.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,ak.UIPadding),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment=ak.Justify=="Between"and"Left"or"Center",
}),
ar,
ab("Frame",{
Size=UDim2.new(
ak.Justify=="Between"and 1 or 0,
ak.Justify=="Between"and-aj.TextOffset or 0,
0,
0
),
AutomaticSize=ak.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,ak.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=aj.Window.NewElements and(ak.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=ak.Justify~="Between"and ak.Justify or"Center",
}),
as,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=ak.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
ak.Justify=="Between"and 1 or 0,
ak.Justify=="Between"and(as and-aq-ak.UIPadding or-aq)
or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,(aj.Window.NewElements and ak.UIPadding/2 or 0)+am),
PaddingLeft=UDim.new(0,(aj.Window.NewElements and ak.UIPadding/2 or 0)+al),
PaddingRight=UDim.new(
0,
(aj.Window.NewElements and ak.UIPadding/2 or 0)+al
),
PaddingBottom=UDim.new(
0,
(aj.Window.NewElements and ak.UIPadding/2 or 0)+am
),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ab("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=-99,
BackgroundTransparency=1,
ScrollingDirection="X",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
Visible=false,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aj.Window.UIPadding/2),
}),
}),
ab("Frame",{
Name="Space",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Visible=false,
}),
au,
av,
}),
}),
})

for aw,ax in next,aj.Tags or{}do
if not ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible then
ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Visible=true
ak.UIElements.Container.TitleFrame.TitleFrame.Space.Visible=true
end
af:New(ax,ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame)
end

aa.AddSignal(
ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout:GetPropertyChangedSignal
"AbsoluteContentSize"
,
function()
ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.Size=UDim2.new(
1,
0,
0,
ak.UIElements.Container.TitleFrame.TitleFrame.ScrollingFrame.UIListLayout.AbsoluteContentSize.Y
/aj.ParentConfig.UIScale
)
end
)





local aw=aa.Image("lock","lock",0,aj.Window.Folder,"Lock",false)
aw.Size=UDim2.new(0,20,0,20)
aw.ImageLabel.ImageColor3=Color3.new(1,1,1)
aw.ImageLabel.ImageTransparency=0.4

local ax,









ay=ab("TextLabel",{Text="Locked",TextSize=18,FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),AutomaticSize="XY",BackgroundTransparency=1,TextColor3=Color3.new(1,1,1),TextTransparency=0.05,}),ab("Frame",{
Size=UDim2.new(1,ak.UIPadding*2,1,ak.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local az,aA=ac(ak.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=ay,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
aw,
ax,
},nil,true)local

aB, 
















b, c=ac(ak.UICorner,"Squircle-Outline",{Size=UDim2.new(1,0,1,0),ImageTransparency=1,Active=false,ThemeTag={ImageColor3="Text",},Parent=ay,},{ab("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",HorizontalAlignment="Center",Padding=UDim.new(0,8),}),},nil,true), ac(ak.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=ay,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)local

d, 
































e, f=ac(ak.UICorner,"Squircle-Outline",{Size=UDim2.new(1,0,1,0),ImageTransparency=1,Visible=false,Active=false,ThemeTag={ImageColor3="Text",},Parent=ay,},{ab("UIListLayout",{FillDirection="Horizontal",VerticalAlignment="Center",HorizontalAlignment="Center",Padding=UDim.new(0,8),}),ab("UIGradient",{Name="HoverGradient",Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),},Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.25,0.9),NumberSequenceKeypoint.new(0.5,0.3),NumberSequenceKeypoint.new(0.75,0.9),NumberSequenceKeypoint.new(1,1),},}),},nil,true), ac(ak.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=ay,
},{
ab("UIGradient",{
Name="HoverGradient",
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.25,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.75,0.9),
NumberSequenceKeypoint.new(1,1),
},
}),
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local g,h=ac(ak.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=ak.Color and 0.05 or(not aj.Window.NewElements and 0.93 or nil),



Parent=aj.Parent,
ThemeTag={
ImageColor3=not ak.Color and(aj.Window.NewElements and"ElementBackground"or"Text")or nil,
ImageTransparency=not ak.Color
and(aj.Window.NewElements and"ElementBackgroundTransparency"or nil)
or nil,
},
ImageColor3=ak.Color and(typeof(ak.Color)=="string"and Color3.fromHex(
aa.Colors[ak.Color]
)or typeof(ak.Color)=="Color3"and ak.Color)or nil,
},{
ak.UIElements.Container,
ay,
ab("UIPadding",{
PaddingTop=UDim.new(0,ak.UIPadding),
PaddingLeft=UDim.new(0,ak.UIPadding),
PaddingRight=UDim.new(0,ak.UIPadding),
PaddingBottom=UDim.new(0,ak.UIPadding),
}),
},true,true)

ak.UIElements.Main=g
ak.UIElements.Locked=az

if ak.Hover then
aa.AddSignal(g.MouseEnter,function()
if ap then

ad(e,0.12,{ImageTransparency=0.9}):Play()
ad(d,0.12,{ImageTransparency=0.8}):Play()
aa.AddSignal(g.MouseMoved,function(j,k)
e.HoverGradient.Offset=
Vector2.new(((j-g.AbsolutePosition.X)/g.AbsoluteSize.X)-0.5,0)
d.HoverGradient.Offset=
Vector2.new(((j-g.AbsolutePosition.X)/g.AbsoluteSize.X)-0.5,0)
end)
end
end)
aa.AddSignal(g.InputEnded,function()
if ap then

ad(e,0.12,{ImageTransparency=1}):Play()
ad(d,0.12,{ImageTransparency=1}):Play()
end
end)
end

function ak.SetTitle(j,k)
ak.Title=k
au.Text=k
end

function ak.SetDesc(j,k)
ak.Desc=k
av.Text=k or""
if not k then
av.Visible=false
elseif not av.Visible then
av.Visible=true
end
end

function ak.Colorize(j,k,l)
if ak.Color then
k[l]=typeof(ak.Color)=="string"
and ai(Color3.fromHex(aa.Colors[ak.Color]))
or typeof(ak.Color)=="Color3"and ai(ak.Color)
or nil
end
end

if aj.ElementTable then
aa.AddSignal(au:GetPropertyChangedSignal"Text",function()
if ak.Title~=au.Text then
ak:SetTitle(au.Text)
aj.ElementTable.Title=au.Text
end
end)
aa.AddSignal(av:GetPropertyChangedSignal"Text",function()
if ak.Desc~=av.Text then
ak:SetDesc(av.Text)
aj.ElementTable.Desc=av.Text
end
end)
end





function ak.SetThumbnail(j,k,l)
ak.Thumbnail=k
if l then
ak.ThumbnailSize=l
ao=l
end

if ar then
if k then
ar:Destroy()
ar=aa.Image(
k,
ak.Title,
ak.UICorner-3,
aj.Window.Folder,
"Thumbnail",
false,
ak.IconThemed
)
if ar then
ar.Size=UDim2.new(1,0,0,ao)
ar.Parent=ak.UIElements.Container
local n=ak.UIElements.Container:FindFirstChild"UIListLayout"
if n then
ar.LayoutOrder=-1
end
end
else
ar.Visible=false
end
else
if k then
ar=aa.Image(
k,
ak.Title,
ak.UICorner-3,
aj.Window.Folder,
"Thumbnail",
false,
ak.IconThemed
)
if ar then
ar.Size=UDim2.new(1,0,0,ao)
ar.Parent=ak.UIElements.Container
local n=ak.UIElements.Container:FindFirstChild"UIListLayout"
if n then
ar.LayoutOrder=-1
end
end
end
end
end

function ak.SetImage(j,k,l)
ak.Image=k
if l then
ak.ImageSize=l
an=l
end

if k then
local n=as and as.Parent or ak.UIElements.Container.TitleFrame
if as then
as:Destroy()
end

as=aa.Image(
k,
k,
ak.UICorner-3,
aj.Window.Folder,
"Image",
not ak.Color and true or false
)
if as then
if typeof(ak.Color)=="string"and not string.find(ak.Image,"rbxthumb")then
as.ImageLabel.ImageColor3=
ai(Color3.fromHex(aa.Colors[ak.Color]))
elseif typeof(ak.Color)=="Color3"and not string.find(ak.Image,"rbxthumb")then
as.ImageLabel.ImageColor3=ai(ak.Color)
end

as.Visible=true
as.Parent=n
as.LayoutOrder=-99

as.Size=UDim2.new(0,an,0,an)
aq=ak.ImageSize+ak.UIPadding
end
else
if as then
as.Visible=true
end
aq=0
end

ak.UIElements.Container.TitleFrame.TitleFrame.Size=UDim2.new(1,-aq,1,0)
end

function ak.Destroy(j)
g:Destroy()
end

function ak.Lock(j,k)
ap=false
az.Active=true
az.Visible=true
ax.Text=k or"Locked"
end

function ak.Unlock(j)
ap=true
az.Active=false
az.Visible=false
end

function ak.Highlight(j)
local k,

















l=ab("UIGradient",{Color=ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),},Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.1,0.9),NumberSequenceKeypoint.new(0.5,0.3),NumberSequenceKeypoint.new(0.9,0.9),NumberSequenceKeypoint.new(1,1),},Rotation=0,Offset=Vector2.new(-1,0),Parent=aB,}),ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=b,
})

aB.ImageTransparency=0.65
b.ImageTransparency=0.88

ad(k,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(l,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
aB.ImageTransparency=1
b.ImageTransparency=1
k:Destroy()
l:Destroy()
end)
end

function ak.UpdateShape(j)
if aj.Window.NewElements then
local k=aa:GetElementPosition(
j.Elements,
ak.Index,
aj.ParentConfig.ParentTable.__type=="HStack"or aj.ParentConfig.ParentTable.__type=="Group"
)

if k and g then
h:SetType(k)
aA:SetType(k)
c:SetType(k)

f:SetType(k)

end
end
end





return ak
end end function a.D()

local aa=a.load'd'
local ab,

ac,

ad=aa.New,{},a.load'm'.New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.ParentConfig=af
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag,






ah={__type="Paragraph",Title=af.Title or"Paragraph",Desc=af.Desc or nil,Locked=af.Locked or false,},a.load'C'(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for aj,ak in next,af.Buttons do
local al=ad(
ak.Title,
ak.Icon,
ak.Callback,
ak.Variant or"White",
ai,
nil,
nil,
af.Window.NewElements and 999 or 10
)
al.Size=UDim2.new(1,0,0,38)

end
end

return ag.__type,ag
end

return ac end function a.E()

local aa=a.load'd'local ab, 


ac=aa.New, {}

function ac.New(ad,ae)
local af,















ag={__type="Button",Title=ae.Title or"Button",Desc=ae.Desc or nil,Icon=ae.Icon or"mouse-pointer-click",IconThemed=ae.IconThemed or false,IconColor=ae.IconColor or nil,Color=ae.Color,Justify=ae.Justify or"Between",IconAlign=ae.IconAlign or"Right",Locked=ae.Locked or false,LockedTitle=ae.LockedTitle,Callback=ae.Callback or function()end,UIElements={},},true

af.ButtonFrame=a.load'C'{
Title=af.Title,
Desc=af.Desc,
Parent=ae.Parent,




Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
ParentConfig=ae,
Size=ae.Size,
Tags=ae.Tags,
}














af.UIElements.ButtonIcon=aa.Image(
af.Icon,
af.Icon,
0,
ae.Window.Folder,
"Button",
not(af.Color or af.IconColor)and true or nil,
af.IconThemed
)

if af.IconColor then
af.UIElements.ButtonIcon.ImageLabel.ImageColor3=af.IconColor
end

af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock(af.LockedTitle)
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end

if af.Locked then
af:Lock()
end

aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end

return ac end function a.F()

local aa,

ab={},a.load'd'
local ac,
ad,

ae=ab.New,ab.Tween,game:GetService"UserInputService"

function aa.New(af,ag,ah,ai,aj,ak,al)
local am={
GlassSpritesheet={
Id="rbxassetid://77297718671545",
MirroredId="rbxassetid://92258969882244",
Size=Vector2.new(102,128),
Total=80,
Cols=10,
},
}

function am.GetGlassFrame(an,ao)
local ap,
aq=am.GlassSpritesheet,nil

if ao<=0.4 then
aq=math.floor((ao/0.4)*(ap.Total-1))
elseif ao<0.6 then
aq=ap.Total-1
else
aq=math.floor(((ao-0.6)/0.4)*(ap.Total-1))
end

aq=math.clamp(aq,0,ap.Total-1)

local ar=ao>=0.6
if ar then
aq=(ap.Total-1)-aq
end

local as=ar and ap.MirroredId or ap.Id

return as,ap.Size,Vector2.new((aq%ap.Cols)*ap.Size.X,math.floor(aq/ap.Cols)*ap.Size.Y)
end

local an,
ao=12,nil
if ag and ag~=""then
ao=ac("ImageLabel",{
Size=UDim2.new(0,13,0,13),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(ag)[1],
ImageRectOffset=ab.Icon(ag)[2].ImageRectPosition,
ImageRectSize=ab.Icon(ag)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local ap=ac("Frame",{
Size=UDim2.new(0,2,0,26),
BackgroundTransparency=1,
Parent=ai,
})

local aq,
















































































































ar,
as,

at=ab.NewRoundFrame(an,"Squircle",{ImageTransparency=0.85,ThemeTag={ImageColor3="Text",},Parent=ap,Size=UDim2.new(0,ak and(52)or(40.8),0,24),AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(0,0,0.5,0),Name="ToggleFrame",},{ab.NewRoundFrame(an,"Squircle",{Size=UDim2.new(1,0,1,0),Name="Layer",ThemeTag={ImageColor3="Toggle",},ImageTransparency=1,}),ab.NewRoundFrame(an,"SquircleOutline",{Size=UDim2.new(1,0,1,0),Name="Stroke",ImageColor3=Color3.new(1,1,1),ImageTransparency=1,},{ac("UIGradient",{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1),},}),}),ab.NewRoundFrame(an,"Squircle",{Size=UDim2.new(0,ak and 30 or 20,0,20),Position=UDim2.new(0,2,0.5,0),AnchorPoint=Vector2.new(0,0.5),ImageTransparency=1,Name="Frame",},{ab.NewRoundFrame(an,"Squircle",{Size=UDim2.new(1,0,1,0),ImageTransparency=0,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Name="Bar",},{ab.New("Frame",{Size=UDim2.new(1,0,1,0),BackgroundColor3=Color3.new(1,1,1),Name="Highlight",BackgroundTransparency=1,},{ab.NewRoundFrame(9999,"SquircleGlass",{Size=UDim2.new(1,1,1,1),ImageColor3=Color3.new(1,1,1),Name="SquircleGlass",ImageTransparency=0.5,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),}),ab.NewRoundFrame(an,"Squircle",{Size=UDim2.new(1,0,1,0),Name="GlassBackground",ImageTransparency=0,ThemeTag={ImageColor3="ElementBackground",},ZIndex=-1,}),ac("ImageLabel",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Name="Glass",ImageTransparency=0,},{ac("UICorner",{CornerRadius=UDim.new(1,0),}),}),ab.NewRoundFrame(an,"Squircle",{Size=UDim2.new(1,0,1,0),Name="BarOverlay",ThemeTag={ImageColor3="ToggleBar",},ZIndex=999,}),}),ao,ac("UIScale",{Scale=1,}),}),}),ac("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),Name="Hitbox",Text="",}),}),nil,nil,ak and 30 or 20
local au=aq.Size.X.Offset

function am.Set(av,aw,ax,ay)
if not ay then
if aw then
ad(aq.Frame,0.35,{
Position=UDim2.new(0,au-at-2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.15)

ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
else
ad(aq.Frame,0.35,{
Position=UDim2.new(0,2,0.5,0),
},Enum.EasingStyle.Back,Enum.EasingDirection.Out):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.15)
ad(
aq.Frame.Bar.Highlight.Glass,
0.15,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
else
if aw then
aq.Frame.Position=UDim2.new(0,au-at-2,0.5,0)
else
aq.Frame.Position=UDim2.new(0,2,0.5,0)
end
end

if aw then
ad(aq.Layer,0.1,{
ImageTransparency=0,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Toggle"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=0,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(1)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
else
ad(aq.Layer,0.1,{
ImageTransparency=1,
}):Play()
ab.SetThemeTag(aq.Frame.Bar.Highlight.Glass,{ImageColor3="Text"},0.1)
ad(
aq.Frame.Bar.Highlight.Glass,
0.1,
{ImageTransparency=0.85},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ao then
ad(ao,0.1,{
ImageTransparency=1,
}):Play()
end

local az,aA,aB=am:GetGlassFrame(0)

aq.Frame.Bar.Highlight.Glass.Image=az
aq.Frame.Bar.Highlight.Glass.ImageRectSize=aA
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=aB
end

ax=ax~=false

task.spawn(function()
if aj and ax then
ab.SafeCallback(aj,aw)
end
end)
end

function am.Animate(av,aw,ax)
if not al.Window.IsToggleDragging then
al.Window.IsToggleDragging=true

local ay,
az,
aA,
aB,
b=aw.Position.X,aw.Position.Y,aq.Frame.Position.X.Offset,false,false

ad(
aq.Frame.Bar.UIScale,
0.28,
{Scale=1.5},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.28,
{ImageTransparency=0.86},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

if ar then
ar:Disconnect()
end

ar=ae.InputChanged:Connect(function(c)
if not al.Window.IsToggleDragging then
return
end
if
c.UserInputType~=Enum.UserInputType.MouseMovement
and c.UserInputType~=Enum.UserInputType.Touch
then
return
end
if aB then
return
end

local d=math.abs(c.Position.X-ay)
math.abs(c.Position.Y-az)

if not b and d>8 then
b=true
end

local e=c.Position.X-ay
local f=math.max(2,math.min(aA+e,au-at-2))

local g=math.clamp((f-2)/(au-at-4),0,1)

local h,j,k=am:GetGlassFrame(g)
aq.Frame.Bar.Highlight.Glass.Image=h
aq.Frame.Bar.Highlight.Glass.ImageRectSize=j
aq.Frame.Bar.Highlight.Glass.ImageRectOffset=k

ad(aq.Frame,0.12,{
Position=UDim2.new(0,f,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

if as then
as:Disconnect()
end

as=ae.InputEnded:Connect(function(c)
if not al.Window.IsToggleDragging then
return
end
if
c.UserInputType~=Enum.UserInputType.MouseButton1
and c.UserInputType~=Enum.UserInputType.Touch
then
return
end

al.Window.IsToggleDragging=false

if ar then
ar:Disconnect()
ar=nil
end
if as then
as:Disconnect()
as=nil
end

al.WindUI.CurrentInput=nil

if aB then
return
end

if not b then
ax:Set(not ax.Value,true,false)
else
local d=aq.Frame.Position.X.Offset
local e=d+at/2
local f=e>au/2
ax:Set(f,true,false)
end

ad(
aq.Frame.Bar.UIScale,
0.23,
{Scale=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(
aq.Frame.Bar.Highlight.BarOverlay,
0.23,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end)
end
end

return ap,am
end

return aa end function a.G()

local aa,

ab={},a.load'd'local ac, 

ad=ab.New, ab.Tween


function aa.New(ae,af,ag,ah,ai,aj)
local ak={}

af=af or"sfsymbols:checkmark"

local al,

am=9,ab.Image(
af,
af,
0,
(aj and aj.Window.Folder or"Temp"),
"Checkbox",
true,
false,
"CheckboxIcon"
)
am.Size=UDim2.new(1,-26+ag,1,-26+ag)
am.AnchorPoint=Vector2.new(0.5,0.5)
am.Position=UDim2.new(0.5,0,0.5,0)


local an=ab.NewRoundFrame(al,"Squircle",{
ImageTransparency=.85,
ThemeTag={
ImageColor3="Text"
},
Parent=ah,
Size=UDim2.new(0,26,0,26),
},{
ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Checkbox",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(al,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ThemeTag={
ImageColor3="CheckboxBorder",
ImageTransparency="CheckboxBorderTransparency",
},
},{







}),

am,
},true)

function ak.Set(ao,ap)
if ap then
ad(an.Layer,0.06,{
ImageTransparency=0,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=0,
}):Play()
else
ad(an.Layer,0.05,{
ImageTransparency=1,
}):Play()



ad(am.ImageLabel,0.06,{
ImageTransparency=1,
}):Play()
end

task.spawn(function()
if ai then
ab.SafeCallback(ai,ap)
end
end)
end

return an,ak
end


return aa end function a.H()
local aa=a.load'd'local ab, ac, 



ad, 
ae, 

af=aa.New, aa.Tween, a.load'F'.New, a.load'G'.New, {}

function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
LockedTitle=ah.LockedTitle,
Value=ah.Value,
Icon=ah.Icon or nil,
IconSize=ah.IconSize or 23,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
ai.ToggleFrame=a.load'C'{
Title=ai.Title,
Desc=ai.Desc,




Window=ah.Window,
Parent=ah.Parent,
TextOffset=(52),
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
ParentConfig=ah,
Tags=ah.Tags,
}

local aj=true

if ai.Value==nil then
ai.Value=false
end

function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock(ai.LockedTitle)
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local ak,

al,am=ai.Value,nil,nil
if ai.Type=="Toggle"then
al,am=ad(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah.Window.NewElements,
ah
)
elseif ai.Type=="Checkbox"then
al,am=ae(
ak,
ai.Icon,
ai.IconSize,
ai.ToggleFrame.UIElements.Main,
ai.Callback,
ah
)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end

al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)

function ai.Set(an,ao,ap,aq)
if aj then
am:Set(ao,ap,aq or false)
ak=ao
ai.Value=ao
end
end

ai:Set(ak,false,ah.Window.NewElements)

local an=ah.WindUI.GenerateGUID()

if ah.Window.NewElements and am.Animate then
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.InputBegan,function(ao)
if
not ah.Window.IsToggleDragging
and(
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
)
then
if ah.WindUI.CurrentInput and ah.WindUI.CurrentInput~=an then
return
end

ah.WindUI.CurrentInput=an
am:Animate(ao,ai)
end
end)
end





else
if ai.Type=="Toggle"then
aa.AddSignal(al.ToggleFrame.Hitbox.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
elseif ai.Type=="Checkbox"then
aa.AddSignal(al.MouseButton1Click,function()
ai:Set(not ai.Value,nil,ah.Window.NewElements)
end)
end
end

return ai.__type,ai
end

return af end function a.I()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac,
ad,

ae=aa(game:GetService"UserInputService"),aa(game:GetService"RunService"),a.load'd'
local af,
ag,

ah,

ai=ae.New,ae.Tween,{},false

function ah.New(aj,ak)
local al={
__type="Slider",
Title=ak.Title or nil,
Desc=ak.Desc or nil,
Locked=ak.Locked or nil,
LockedTitle=ak.LockedTitle,
Value=ak.Value or{},
Icons=ak.Icons or nil,
IsTooltip=ak.IsTooltip or false,
IsTextbox=ak.IsTextbox,
Step=ak.Step or 1,
Callback=ak.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=ak.Width or 130,
TextBoxWidth=ak.Window.NewElements and 40 or 30,
ThumbSize=13,
IconSize=26,
}
if al.Icons=={}then
al.Icons={
From="sfsymbols:sunMinFill",
To="sfsymbols:sunMaxFill",
}
end
if al.IsTextbox==nil and al.Title==nil then
al.IsTextbox=false
else
al.IsTextbox=al.IsTextbox~=false
end

local am,
an,
ao,
ap=nil,nil,nil,al.Value.Default or al.Value.Min or 0

local aq,
ar,

as,
at=ap,(ap-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),true,al.Step%1~=0 local au, av, 
















aw, ax, 
ay=function(au)if at then return tonumber(string.format("%.2f",au))end return math.floor(au+0.5)end, function(au)if at then return math.floor(au/al.Step+0.5)*al.Step else return math.floor(au/al.Step+0.5)*al.Step end end, nil, nil, 32
if al.Icons then
if al.Icons.From then
aw=ae.Image(
al.Icons.From,
al.Icons.From,
0,
ak.Window.Folder,
"SliderIconFrom",
true,
true,
"SliderIconFrom"
)
aw.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
ay=ay+al.IconSize-2
end
if al.Icons.To then
ax=ae.Image(
al.Icons.To,
al.Icons.To,
0,
ak.Window.Folder,
"SliderIconTo",
true,
true,
"SliderIconTo"
)
ax.Size=UDim2.new(0,al.IconSize,0,al.IconSize)
ay=ay+al.IconSize-2
end
end
al.SliderFrame=a.load'C'{
Title=al.Title,
Desc=al.Desc,
Parent=ak.Parent,
TextOffset=al.Width,
Hover=false,
Tab=ak.Tab,
Index=ak.Index,
Window=ak.Window,
ElementTable=al,
ParentConfig=ak,
Tags=ak.Tags,
}

al.UIElements.SliderIcon=ae.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,not al.IsTextbox and-ay or(-al.TextBoxWidth-8),0,4),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ar,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Slider",
},
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="SliderThumb",
},
Name="Thumb",
},{
ae.NewRoundFrame(999,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
Name="Highlight",
ImageTransparency=0.5,
}),
}),
}),
})

al.UIElements.SliderContainer=af("Frame",{
Size=UDim2.new(al.Title==nil and 1 or 0,al.Title==nil and 0 or al.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,al.IsTextbox and(ak.Window.NewElements and-16 or 0)or 0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=al.SliderFrame.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,al.Title~=nil and 8 or 12),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=al.Icons
and(al.Icons.From and(al.Icons.To and"Center"or"Left")or al.Icons.To and"Right")
or"Center",
}),
aw,
al.UIElements.SliderIcon,
ax,
af("TextBox",{
Size=UDim2.new(0,al.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=au(ap),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
Visible=al.IsTextbox,
}),
})

local az
if al.IsTooltip then
az=a.load'B'.New(
ap,
al.UIElements.SliderIcon.Frame.Thumb,
true,
"Secondary",
"Small",
false
)
az.Container.AnchorPoint=Vector2.new(0.5,1)
az.Container.Position=UDim2.new(0.5,0,0,-8)
end

function al.Lock(aA)
al.Locked=true
as=false
return al.SliderFrame:Lock(al.LockedTitle)
end
function al.Unlock(aA)
al.Locked=false
as=true
return al.SliderFrame:Unlock()
end

if al.Locked then
al:Lock()
end


local aA=ak.Tab.UIElements.ContainerFrame

function al.Set(aB,b,c)
if as then
if
not al.IsFocusing
and not ai
and(
not c
or(
c.UserInputType==Enum.UserInputType.MouseButton1
or c.UserInputType==Enum.UserInputType.Touch
)
)
then
if c then
am=(c.UserInputType==Enum.UserInputType.Touch)
aA.ScrollingEnabled=false
ai=true

local d=am and c.Position.X or ac:GetMouseLocation().X
local e=math.clamp(
(d-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
b=av(al.Value.Min+e*(al.Value.Max-al.Value.Min))
b=math.clamp(b,al.Value.Min or 0,al.Value.Max or 100)

if b~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(e,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=au(b)
if az then
az.TitleFrame.Text=au(b)
end
al.Value.Default=au(b)
aq=b
ae.SafeCallback(al.Callback,au(b))
end

an=ad.RenderStepped:Connect(function()
local f=am and c.Position.X or ac:GetMouseLocation().X
local g=math.clamp(
(f-al.UIElements.SliderIcon.AbsolutePosition.X)
/al.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
b=av(al.Value.Min+g*(al.Value.Max-al.Value.Min))

if b~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(g,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=au(b)
if az then
az.TitleFrame.Text=au(b)
end
al.Value.Default=au(b)
aq=b
ae.SafeCallback(al.Callback,au(b))
end
end)


ao=ac.InputEnded:Connect(function(f)
if
(
f.UserInputType==Enum.UserInputType.MouseButton1
or f.UserInputType==Enum.UserInputType.Touch
)and c==f
then
an:Disconnect()
ao:Disconnect()
ai=false
aA.ScrollingEnabled=true

ak.WindUI.CurrentInput=nil

if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.2,{
ImageTransparency=0,
Size=UDim2.new(
0,
ak.Window.NewElements and(al.ThumbSize*2)or(al.ThumbSize+2),
0,
ak.Window.NewElements and(al.ThumbSize+4)or(al.ThumbSize+2)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end
if az then
az:Close(false)
end
end
end)
else
b=math.clamp(b,al.Value.Min or 0,al.Value.Max or 100)

local d=math.clamp(
(b-(al.Value.Min or 0))/((al.Value.Max or 100)-(al.Value.Min or 0)),
0,
1
)
b=av(al.Value.Min+d*(al.Value.Max-al.Value.Min))

if b~=aq then
ag(al.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(d,0,1,0)}):Play()
al.UIElements.SliderContainer.TextBox.Text=au(b)
if az then
az.TitleFrame.Text=au(b)
end
al.Value.Default=au(b)
aq=b
ae.SafeCallback(al.Callback,au(b))
end
end
end
end
end

function al.SetMax(aB,b)
al.Value.Max=b

local c=tonumber(al.Value.Default)or aq
if c>b then
al:Set(b)
else
local d=
math.clamp((c-(al.Value.Min or 0))/(b-(al.Value.Min or 0)),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(d,0,1,0)}):Play()
end
end

function al.SetMin(aB,b)
al.Value.Min=b

local c=tonumber(al.Value.Default)or aq
if c<b then
al:Set(b)
else
local d=math.clamp((c-b)/((al.Value.Max or 100)-b),0,1)
ag(al.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(d,0,1,0)}):Play()
end
end

ae.AddSignal(al.UIElements.SliderContainer.TextBox.FocusLost,function(aB)
local b=tonumber(al.UIElements.SliderContainer.TextBox.Text)
if b then
al:Set(b)
else
al.UIElements.SliderContainer.TextBox.Text=au(aq)
if az then
az.TitleFrame.Text=au(aq)
end
end
end)

local aB=ak.WindUI.GenerateGUID()

ae.AddSignal(al.UIElements.SliderContainer.InputBegan,function(b)
if al.Locked or ai then
return
end
if
b.UserInputType==Enum.UserInputType.MouseButton1
or b.UserInputType==Enum.UserInputType.Touch
then
if ak.WindUI.CurrentInput and ak.WindUI.CurrentInput~=aB then
return
end
ak.WindUI.CurrentInput=aB

al:Set(ap,b)


if ak.Window.NewElements then
ag(al.UIElements.SliderIcon.Frame.Thumb,0.24,{
ImageTransparency=0.85,
Size=UDim2.new(
0,
(ak.Window.NewElements and(al.ThumbSize*2)or al.ThumbSize)+8,
0,
al.ThumbSize+8
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
if az then
az:Open()
end

end
end)

return al.__type,al
end

return ah end function a.J()

local aa=a.load'd'
local ac,
ad,

ae,af,ag=aa.New,aa.Tween,{},function(

ac)
local ad=tonumber(ac)
if ad==nil or ad~=ad or math.abs(ad)==math.huge then
return nil
end

return ad end,function(


ac)
if ac%1==0 then
return tostring(ac)
end

return tostring(tonumber(string.format("%.2f",ac)))end


function ae.New(ah,ai)
local aj=typeof(ai.Value)=="table"and ai.Value or{}
local ak,
al=af(aj.Min)or af(ai.Min)or 0,af(aj.Max)or af(ai.Max)or 100

if ak>al then
ak,al=al,ak
end

local am=typeof(ai.Value)=="number"and ai.Value
or af(aj.Default)
or af(ai.Default)
or ak
am=af(am)or ak

local an,

ao=ai.Indeterminate==true,ai.ShowValue
if ao==nil then
ao=not an
end

local ap=math.max(af(ai.ValueWidth)or 44,0)

local aq={
__type="ProgressBar",
Title=ai.Title or"Progress",
Desc=ai.Desc or nil,
Value={
Min=ak,
Max=al,
Default=math.clamp(am,ak,al),
},
ShowValue=ao,
DisplayMode=ai.DisplayMode or"Percent",
Format=ai.Format,
Animate=ai.Animate~=false,
AnimationDuration=math.max(af(ai.AnimationDuration)or 0.15,0),
Indeterminate=an,
IndeterminateText=ai.IndeterminateText or"",
Speed=math.max(af(ai.Speed)or 1,0.01),
ControlGap=math.max(af(ai.ControlGap)or 16,0),
UIElements={},

Width=math.max(af(ai.Width)or 160,0),
ValueWidth=ap,
}local ar, as=function(

ar)
if aq.Value.Max==aq.Value.Min then
return ar>=aq.Value.Max and 1 or 0
end

return math.clamp((ar-aq.Value.Min)/(aq.Value.Max-aq.Value.Min),0,1)end, function(


ar, as)
if aq.Indeterminate then
return tostring(aq.IndeterminateText)
end

local at=as*100

if typeof(aq.Format)=="function"then
local au,av=
pcall(aq.Format,ar,at,aq.Value.Min,aq.Value.Max)

if au and av~=nil then
return tostring(av)
end
end

if aq.DisplayMode=="Value"then
return ag(ar)
elseif aq.DisplayMode=="Fraction"then
return ag(ar).."/"..ag(aq.Value.Max)
end

return tostring(math.floor(at+0.5)).."%"end


aq.ProgressBarFrame=a.load'C'{
Title=aq.Title,
Desc=aq.Desc,
Parent=ai.Parent,
TextOffset=aq.Width+aq.ControlGap,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aq,
ParentConfig=ai,
Tags=ai.Tags,
}

aq.UIElements.Fill=aa.NewRoundFrame(99,"Squircle",{
Name="Fill",
Size=aq.Indeterminate and UDim2.new(0.3,0,1,0)
or UDim2.new(ar(aq.Value.Default),0,1,0),
Position=aq.Indeterminate and UDim2.new(-0.3,0,0,0)or UDim2.new(0,0,0,0),
ThemeTag={
ImageColor3="ProgressBar",
},
})

aq.UIElements.Bar=aa.NewRoundFrame(99,"Squircle",{
Name="Bar",
Size=UDim2.new(1,aq.ShowValue and-(aq.ValueWidth+8)or 0,0,6),
ClipsDescendants=true,
ImageTransparency=0.9,
ThemeTag={
ImageColor3="ProgressBarTrack",
ImageTransparency="ProgressBarTrackTransparency",
},
},{
aq.UIElements.Fill,
})

aq.UIElements.Value=ac("TextLabel",{
Name="Value",
Size=UDim2.new(0,aq.ValueWidth,0,20),
BackgroundTransparency=1,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Text=as(aq.Value.Default,ar(aq.Value.Default)),
TextSize=14,
TextTransparency=0.25,
TextTruncate="AtEnd",
TextXAlignment="Right",
Visible=aq.ShowValue,
ThemeTag={
TextColor3="ProgressBarText",
},
})

aq.UIElements.Container=ac("Frame",{
Name="ProgressBarContainer",
Size=UDim2.new(0,aq.Width,0,36),
Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0),
AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5),
BackgroundTransparency=1,
Parent=aq.ProgressBarFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
HorizontalAlignment="Right",
VerticalAlignment="Center",
}),
aq.UIElements.Bar,
aq.UIElements.Value,
})

if aq.Indeterminate then
local at=ad(
aq.UIElements.Fill,
1/aq.Speed,
{Position=UDim2.new(1,0,0,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut,-1

)
aa.AddSignal(aq.UIElements.Bar.Destroying,function()
at:Cancel()
end)
at:Play()
end local at=function(

at, au)
local av=af(at)
if av==nil then
return aq.Value.Default
end

av=math.clamp(av,aq.Value.Min,aq.Value.Max)
aq.Value.Default=av

local aw=ar(av)
local ax=UDim2.new(aw,0,1,0)

if aq.UIElements.Fill and not aq.Indeterminate then
if au or not aq.Animate or aq.AnimationDuration<=0 then
aq.UIElements.Fill.Size=ax
else
ad(
aq.UIElements.Fill,
aq.AnimationDuration,
{Size=ax},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end

aq.UIElements.Value.Text=as(av,aw)

return av end


function aq.Set(au,av)
return at(av,false)
end

function aq.Get(au)
return aq.Value.Default
end

function aq.GetPercentage(au)
return ar(aq.Value.Default)*100
end

function aq.SetRange(au,av,aw)
av=af(av)
aw=af(aw)

if av==nil or aw==nil then
return aq.Value.Min,aq.Value.Max
end

if av>aw then
av,aw=aw,av
end

aq.Value.Min=av
aq.Value.Max=aw
at(aq.Value.Default,false)

return av,aw
end

function aq.SetMin(au,av)
av=af(av)
if av==nil then
return aq.Value.Min
end

aq:SetRange(av,math.max(av,aq.Value.Max))
return aq.Value.Min
end

function aq.SetMax(au,av)
av=af(av)
if av==nil then
return aq.Value.Max
end

aq:SetRange(math.min(aq.Value.Min,av),av)
return aq.Value.Max
end

at(aq.Value.Default,true)

return aq.__type,aq
end

return ae end function a.K()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

local ac,

ad=aa(game:GetService"UserInputService"),a.load'd'
local ae,af,


ag,




ah=ad.New,ad.Tween,{UICorner=6,UIPadding=8,},a.load'w'.New

function ag.New(ai,aj)local ak=function(
ak)
if typeof(ak)=="EnumItem"then
return ak.Name
elseif type(ak)=="string"then
return ak
else
return"F"
end end


local al,













am={__type="Keybind",Title=aj.Title or"Keybind",Desc=aj.Desc or nil,Locked=aj.Locked or false,LockedTitle=aj.LockedTitle,Value=ak(aj.Value)or"F",Callback=aj.Callback or function()end,CanChange=aj.CanChange~=false,Blacklist=aj.Blacklist or{},Picking=false,UIElements={},},{}

for an,ao in next,al.Blacklist do
table.insert(am,Enum.KeyCode[ak(ao)])
end
table.insert(am,Enum.KeyCode[ak"Escape"])

local an=true

al.KeybindFrame=a.load'C'{
Title=al.Title,
Desc=al.Desc,
Parent=aj.Parent,
TextOffset=85,
Hover=al.CanChange,
Tab=aj.Tab,
Index=aj.Index,
Window=aj.Window,
ElementTable=al,
ParentConfig=aj,
Tags=aj.Tags,
}

al.UIElements.Keybind=ah(
al.Value,
nil,
al.KeybindFrame.UIElements.Main,
nil,
aj.Window.NewElements and 12 or 10
)

al.UIElements.Keybind.Size=
UDim2.new(0,24+al.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
al.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
al.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)
al.UIElements.Keybind.Interactable=false

ae("UIScale",{
Parent=al.UIElements.Keybind,
Scale=0.85,
})

ad.AddSignal(
al.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",
function()
al.UIElements.Keybind.Size=
UDim2.new(0,24+al.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end
)

function al.Lock(ao)
al.Locked=true
an=false
return al.KeybindFrame:Lock(al.LockedTitle)
end
function al.Unlock(ao)
al.Locked=false
an=true
return al.KeybindFrame:Unlock()
end

function al.Set(ao,ap)
local aq=ak(ap)
al.Value=aq
al.UIElements.Keybind.Frame.Frame.TextLabel.Text=aq
end

if al.Locked then
al:Lock()
end

local ao

ad.AddSignal(al.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if an then
if al.CanChange then
al.Picking=true
al.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."



local ap
ap=ac.InputBegan:Connect(function(aq)
local ar

if aq.UserInputType==Enum.UserInputType.Keyboard then
if table.find(am,aq.KeyCode)then
ar=nil
return
else
ar=aq.KeyCode.Name
end
elseif
aq.UserInputType==Enum.UserInputType.MouseButton1
and not table.find(am,"MouseLeftButton")
then
ar="MouseLeftButton"
elseif
aq.UserInputType==Enum.UserInputType.MouseButton2
and not table.find(am,"MouseRightButton")
then
ar="MouseRightButton"
end

if ao then
ao:Disconnect()
end

ao=ac.InputEnded:Connect(function(as)
if
ar
and(
as.KeyCode.Name==ar
or ar=="MouseLeft"and as.UserInputType==Enum.UserInputType.MouseButton1
or ar=="MouseRight"and as.UserInputType==Enum.UserInputType.MouseButton2
)
then
al.Picking=false

al.UIElements.Keybind.Frame.Frame.TextLabel.Text=ar
al.Value=ar

ap:Disconnect()
ao:Disconnect()
end
end)
end)
end
end
end)

ad.AddSignal(ac.InputBegan,function(ap,aq)
if ac:GetFocusedTextBox()then
return
end
if not an then
return
end
if al.Picking then
return
end

if ap.UserInputType==Enum.UserInputType.Keyboard then
if ap.KeyCode.Name==al.Value then
ad.SafeCallback(al.Callback,ap.KeyCode.Name)
end
elseif ap.UserInputType==Enum.UserInputType.MouseButton1 and al.Value=="MouseLeft"then
ad.SafeCallback(al.Callback,"MouseLeft")
elseif ap.UserInputType==Enum.UserInputType.MouseButton2 and al.Value=="MouseRight"then
ad.SafeCallback(al.Callback,"MouseRight")
end
end)

return al.__type,al
end

return ag end function a.L()

local aa=a.load'd'local ac, ad, 



ae, af, 





ag=aa.New, aa.Tween, {UICorner=8,UIPadding=8,}, a.load'm'.New, a.load'n'.New

function ae.New(ah,ai)
local aj,
















ak={__type="Input",Title=ai.Title or"Input",Desc=ai.Desc or nil,Type=ai.Type or"Input",Locked=ai.Locked or false,LockedTitle=ai.LockedTitle,InputIcon=ai.InputIcon or false,Placeholder=ai.Placeholder or"输入文本...",Value=ai.Value or"",Callback=ai.Callback or function()end,ClearTextOnFocus=ai.ClearTextOnFocus or false,UIElements={},Width=150,},true

aj.InputFrame=a.load'C'{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
ParentConfig=ai,
Tags=ai.Tags,
}

local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al,true)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)

if aj.Type~="Textarea"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,ai.Window.NewElements and 0 or 0.5,0)
al.AnchorPoint=Vector2.new(1,ai.Window.NewElements and 0 or 0.5)
else
al.Size=UDim2.new(1,0,0,148)
end






function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock(aj.LockedTitle)
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end

function aj.Set(am,an,ao)
if ak then
aj.Value=an
aa.SafeCallback(aj.Callback,an)

if not ao then
al.Frame.Frame.TextBox.Text=an
end
end
end

function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end

aj:Set(aj.Value)

if aj.Locked then
aj:Lock()
end

return aj.__type,aj
end

return ae end function a.M()

local aa=a.load'd'
local ae,

af=aa.New,{}

function af.New(ag,ah)
local ai=ae("Frame",{
Size=ah.ParentType~="Group"and UDim2.new(1,0,0,1)or UDim2.new(0,1,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=.9,
ThemeTag={
BackgroundColor3="Text"
}
})
local aj=ae("Frame",{
Parent=ah.Parent,
Size=ah.ParentType~="Group"and UDim2.new(1,-7,0,7)or UDim2.new(0,7,1,-7),
BackgroundTransparency=1,
},{
ai
})

return"Divider",{__type="Divider",ElementFrame=aj}
end

return af end function a.N()
local aa,

ae={},(cloneref or clonereference or function(aa)
return aa
end)

local af,
ag,
ah,ai,



aj,

ak=ae(game:GetService"UserInputService"),ae(game:GetService"Players").LocalPlayer:GetMouse(),ae(game:GetService"Workspace").CurrentCamera,workspace.CurrentCamera,a.load'n'.New,a.load'd'
local al,
am,

an=ak.New,ak.Tween,0.67

function aa.New(ao,ap,aq,ar)
local as={}

if not ap.Callback then
ar="Menu"
end

ap.UIElements.UIListLayout=al("UIListLayout",{
Padding=UDim.new(0,aq.MenuPadding/1.5),
FillDirection="Vertical",
HorizontalAlignment="Center",
})

ap.UIElements.Menu=ak.NewRoundFrame(aq.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="DropdownBackground",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
al("UIPadding",{
PaddingTop=UDim.new(0,aq.MenuPadding),
PaddingLeft=UDim.new(0,aq.MenuPadding),
PaddingRight=UDim.new(0,aq.MenuPadding),
PaddingBottom=UDim.new(0,aq.MenuPadding),
}),
al("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.MenuPadding),
}),
al("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,ap.SearchBarEnabled and-aq.MenuPadding-aq.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
Name="Frame",
},{
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
al("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
ap.UIElements.UIListLayout,
}),
}),
})

ap.UIElements.MenuCanvas=al("Frame",{
Size=UDim2.new(0,ap.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=ao.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
ap.UIElements.Menu,
al("UISizeConstraint",{
MinSize=Vector2.new(170,0),
MaxSize=Vector2.new(300,400),
}),
})local at, au=function()


ap.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,ap.UIElements.UIListLayout.AbsoluteContentSize.Y)end, function()



local at,

au,
av=ao.WindUI.DropdownGui.AbsoluteSize.Y,ap.UIElements.UIListLayout.AbsoluteContentSize.Y/ao.UIScale,ap.SearchBarEnabled and(aq.SearchBarHeight+(aq.MenuPadding*3))
or(aq.MenuPadding*2)
local aw=au+av

if aw>at then
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,at)
else
ap.UIElements.MenuCanvas.Size=
UDim2.fromOffset(ap.UIElements.MenuCanvas.AbsoluteSize.X,aw)
end end


function UpdatePosition()
local av,
aw=ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main,ap.UIElements.MenuCanvas

local ax,



ay,

az=ah.ViewportSize.Y-(av.AbsolutePosition.Y+av.AbsoluteSize.Y)-aq.MenuPadding-54,aw.AbsoluteSize.Y+aq.MenuPadding,-54
if ax<ay then
az=ay-ax-54
end

aw.Position=UDim2.new(
0,
av.AbsolutePosition.X+av.AbsoluteSize.X,
0,
av.AbsolutePosition.Y+av.AbsoluteSize.Y-az+(aq.MenuPadding*2)
)
end

local av

function as.Display(aw)
local ax,
ay=ap.Values,""

if ap.Multi then
local az={}
if typeof(ap.Value)=="table"then
for aA,aB in ipairs(ap.Value)do
local b=typeof(aB)=="table"and aB.Title or aB
az[b]=true
end
end

for aA,aB in ipairs(ax)do
local b=typeof(aB)=="table"and aB.Title or aB
if az[b]then
ay=ay..b..", "
end
end

if#ay>0 then
ay=ay:sub(1,#ay-2)
end
else
ay=typeof(ap.Value)=="table"and(ap.Value.Title or ap.Value[1])
or ap.Value
or""
end

if ap.UIElements.Dropdown then
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(ay==""and"--"or ay)
end
end local aw=function(

aw)
as:Display()
if ap.Locked then
return
end

if ap.Callback then
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(ap.Callback,ap.Value)
end)
else
task.spawn(function()
if ap.Locked then
return
end
ak.SafeCallback(aw)
end)
end end


function as.LockValues(ax,ay)
if not ay then
return
end

for az,aA in next,ap.Tabs do
if aA and aA.UIElements and aA.UIElements.TabItem then
local aB,
b=aA.Name,false

for c,d in next,ay do
if aB==d then
b=true
break
end
end

if b then
am(aA.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(aA.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.6}):Play()
if aA.UIElements.TabIcon then
am(aA.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.6}):Play()
end

aA.UIElements.TabItem.Active=false
aA.Locked=true
else
if aA.Selected then
am(aA.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(aA.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if aA.UIElements.TabIcon then
am(aA.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
else
am(aA.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
aA.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=ar=="Dropdown"and 0.4 or 0.05}
):Play()
if aA.UIElements.TabIcon then
am(
aA.UIElements.TabIcon.ImageLabel,
0.1,
{ImageTransparency=ar=="Dropdown"and 0.2 or 0}
):Play()
end
end

aA.UIElements.TabItem.Active=true
aA.Locked=false
end
end
end
end

function as.Refresh(ax,ay)
if ao.Window.Destroyed then
return
end

for az,aA in next,ap.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not aA:IsA"UIListLayout"then
aA:Destroy()
end
end

ap.Tabs={}

if ap.SearchBarEnabled then
if not av then
av=aj("搜索...","search",ap.UIElements.Menu,nil,function(az)
for aA,aB in next,ap.Tabs do
if string.find(string.lower(aB.Name),string.lower(az),1,true)then
aB.UIElements.TabItem.Visible=true
else
aB.UIElements.TabItem.Visible=false
end
au()
at()
end
end,true)
av.Size=UDim2.new(1,0,0,aq.SearchBarHeight)
av.Position=UDim2.new(0,0,0,0)
av.Name="SearchBar"
end
end

for az,aA in next,ay do
if aA.Type~="Divider"then
local aB,









b={Name=typeof(aA)=="table"and aA.Title or aA,Desc=typeof(aA)=="table"and aA.Desc or nil,Icon=typeof(aA)=="table"and aA.Icon or nil,IconSize=typeof(aA)=="table"and aA.IconSize or nil,Original=aA,Selected=false,Locked=typeof(aA)=="table"and aA.Locked or false,UIElements={},},nil
if aB.Icon then
b=ak.Image(aB.Icon,aB.Icon,0,ao.Window.Folder,"Dropdown",true)
b.Size=
UDim2.new(0,aB.IconSize or aq.TabIcon,0,aB.IconSize or aq.TabIcon)
b.ImageLabel.ImageTransparency=ar=="Dropdown"and 0.2 or 0
aB.UIElements.TabIcon=b
end
aB.UIElements.TabItem=ak.NewRoundFrame(
aq.MenuCorner-aq.MenuPadding,
"Squircle",
{
Size=UDim2.new(1,0,0,36),
AutomaticSize=aB.Desc and"Y",
ImageTransparency=1,
Parent=ap.UIElements.Menu.Frame.ScrollingFrame,

ThemeTag={
ImageColor3="DropdownTabBackground",
},
Active=not aB.Locked,
},
{
ak.NewRoundFrame(aq.MenuCorner-aq.MenuPadding,"Glass-1.4",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="DropdownTabBorder",
},
ImageTransparency=1,
Name="Highlight",
},{













}),
al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,aq.TabPadding),
PaddingLeft=UDim.new(0,aq.TabPadding),
PaddingRight=UDim.new(0,aq.TabPadding),
PaddingBottom=UDim.new(0,aq.TabPadding),
}),
al("UICorner",{
CornerRadius=UDim.new(0,aq.MenuCorner-aq.MenuPadding),
}),
b,
al("Frame",{
Size=UDim2.new(1,b and-aq.TabPadding-aq.TabIcon or 0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Name="Title",
},{
al("TextLabel",{
Text=aB.Name,
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.4 or 0.05,
LayoutOrder=999,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
}),
al("TextLabel",{
Text=aB.Desc or"",
TextXAlignment="Left",
FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=ar=="Dropdown"and 0.6 or 0.35,
LayoutOrder=999,
AutomaticSize="Y",
TextWrapped=true,
Size=UDim2.new(1,0,0,0),
Visible=aB.Desc and true or false,
Name="Desc",
}),
al("UIListLayout",{
Padding=UDim.new(0,aq.TabPadding/3),
FillDirection="Vertical",
}),
}),
}),
},
true
)

if aB.Locked then
aB.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0.6
if aB.UIElements.TabIcon then
aB.UIElements.TabIcon.ImageLabel.ImageTransparency=0.6
end
end

if ap.Multi and typeof(ap.Value)=="string"then
for c,d in next,ap.Values do
if typeof(d)=="table"then
if d.Title==ap.Value then
ap.Value={d}
end
else
if d==ap.Value then
ap.Value={ap.Value}
end
end
end
end

if ap.Multi then
local c=false
if typeof(ap.Value)=="table"then
for d,e in ipairs(ap.Value)do
local f=typeof(e)=="table"and e.Title or e
if f==aB.Name then
c=true
break
end
end
end
aB.Selected=c
else
local c=typeof(ap.Value)=="table"and ap.Value.Title or ap.Value
aB.Selected=c==aB.Name
end

if aB.Selected and not aB.Locked then
aB.UIElements.TabItem.ImageTransparency=an

aB.UIElements.TabItem.Frame.Title.TextLabel.TextTransparency=0
if aB.UIElements.TabIcon then
aB.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

ap.Tabs[az]=aB

as:Display()

if ar=="Dropdown"then
ak.AddSignal(aB.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or aB.Locked then
return
end

if ap.Multi then
if not aB.Selected then
aB.Selected=true
am(
aB.UIElements.TabItem,
0.1,
{ImageTransparency=an}
):Play()

am(aB.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(ap.Value,aB.Original)
else
if not ap.AllowNone and#ap.Value==1 then
return
end
aB.Selected=false
am(aB.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(aB.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0.4}):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for c,d in next,ap.Value do
if typeof(d)=="table"and(d.Title==aB.Name)or(d==aB.Name)then
table.remove(ap.Value,c)
break
end
end
end
else
for c,d in next,ap.Tabs do
am(d.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()

am(
d.UIElements.TabItem.Frame.Title.TextLabel,
0.1,
{TextTransparency=0.4}
):Play()
if d.UIElements.TabIcon then
am(d.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
d.Selected=false
end
aB.Selected=true
am(aB.UIElements.TabItem,0.1,{ImageTransparency=an}):Play()

am(aB.UIElements.TabItem.Frame.Title.TextLabel,0.1,{TextTransparency=0}):Play()
if aB.UIElements.TabIcon then
am(aB.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
ap.Value=aB.Original
end
aw()
if not ap.Multi then as:Close()end
end)
elseif ar=="Menu"then
if not aB.Locked then
ak.AddSignal(aB.UIElements.TabItem.MouseEnter,function()
am(aB.UIElements.TabItem,0.08,{ImageTransparency=an}):Play()
end)
ak.AddSignal(aB.UIElements.TabItem.InputEnded,function()
am(aB.UIElements.TabItem,0.08,{ImageTransparency=1}):Play()
end)
end
ak.AddSignal(aB.UIElements.TabItem.MouseButton1Click,function()
if ap.Locked or aB.Locked then
return
end
aw(aA.Callback or function()end)
end)
end

at()
au()
else a.load'M'
:New{Parent=ap.UIElements.Menu.Frame.ScrollingFrame}
end
end










ap.UIElements.MenuCanvas.Size=UDim2.new(
0,
ap.MenuWidth+6+6+5+5+18+6+6,
ap.UIElements.MenuCanvas.Size.Y.Scale,
ap.UIElements.MenuCanvas.Size.Y.Offset
)
aw()

ap.Values=ay
end

as:Refresh(ap.Values)

function as.Select(ax,ay)
if ay then
ap.Value=ay
else
if ap.Multi then
ap.Value={}
else
ap.Value=nil
end
end
as:Refresh(ap.Values)
end

au()
at()

function as.Open(ax)
if not ap.Locked then
ap.UIElements.Menu.Visible=true
ap.UIElements.MenuCanvas.Visible=true
ap.UIElements.MenuCanvas.Active=true
ap.UIElements.Menu.Size=UDim2.new(1,0,0,0)
am(ap.UIElements.Menu,0.1,{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
if ap.Locked then
return
end
ap.Opened=true
end)

UpdatePosition()
end
end

function as.Close(ax)
ap.Opened=false

am(ap.UIElements.Menu,0.25,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
ap.UIElements.Menu.Visible=false
end)

task.spawn(function()
task.wait(0.25)
ap.UIElements.MenuCanvas.Visible=false
ap.UIElements.MenuCanvas.Active=false
end)
end

ak.AddSignal(
(
ap.UIElements.Dropdown and ap.UIElements.Dropdown.MouseButton1Click
or ap.DropdownFrame.UIElements.Main.MouseButton1Click
),
function()
as:Open()
end
)

ak.AddSignal(af.InputBegan,function(ax)
if
ax.UserInputType==Enum.UserInputType.MouseButton1
or ax.UserInputType==Enum.UserInputType.Touch
then
local ay=ap.UIElements.MenuCanvas
local az,aA,

aB=ay.AbsolutePosition,ay.AbsoluteSize,ap.UIElements.Dropdown or ap.DropdownFrame.UIElements.Main
local b,
c=aB.AbsolutePosition,aB.AbsoluteSize

local d,




e=ag.X>=b.X and ag.X<=b.X+c.X and ag.Y>=b.Y and ag.Y<=b.Y+c.Y,ag.X>=az.X
and ag.X<=az.X+aA.X
and ag.Y>=az.Y
and ag.Y<=az.Y+aA.Y

if ao.Window.CanDropdown and ap.Opened and not d and not e then
as:Close()
end
end
end)

ak.AddSignal(
ap.UIElements.Dropdown and ap.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition"
or ap.DropdownFrame.UIElements.Main:GetPropertyChangedSignal"AbsolutePosition",
UpdatePosition
)

return as
end

return aa end function a.O()

local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")
aa(game:GetService"Players").LocalPlayer:GetMouse()local ae, 


af=aa(game:GetService"Workspace").CurrentCamera, a.load'd'
local ag,ah,


ai,aj,

ak,al,



am=af.New,af.Tween,a.load'w'.New,a.load'n'.New,a.load'N'.New,workspace.CurrentCamera,{
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function am.New(an,ao)
local ap={
__type="Dropdown",
Title=ao.Title or"Dropdown",
Desc=ao.Desc or nil,
Locked=ao.Locked or false,
LockedTitle=ao.LockedTitle,
Values=ao.Values or{},
MenuWidth=ao.MenuWidth or 180,
Value=ao.Value,
AllowNone=ao.AllowNone,
SearchBarEnabled=ao.SearchBarEnabled or false,
Multi=ao.Multi,
Callback=ao.Callback or nil,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if ap.Multi and not ap.Value then
ap.Value={}
end
if ap.Values and typeof(ap.Value)=="number"then
ap.Value=ap.Values[ap.Value]
end

ap.DropdownFrame=a.load'C'{
Title=ap.Title,
Desc=ap.Desc,
Parent=ao.Parent,
TextOffset=ap.Callback and ap.Width or 20,
Hover=not ap.Callback and true or false,
Tab=ao.Tab,
Index=ao.Index,
Window=ao.Window,
ElementTable=ap,
ParentConfig=ao,
Tags=ao.Tags,
}

if ap.Callback then
ap.UIElements.Dropdown=
ai("",nil,ap.DropdownFrame.UIElements.Main,nil,ao.Window.NewElements and 12 or 10)

ap.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,ap.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

ap.UIElements.Dropdown.Size=UDim2.new(0,ap.Width,0,36)
ap.UIElements.Dropdown.Position=UDim2.new(1,0,ao.Window.NewElements and 0 or 0.5,0)
ap.UIElements.Dropdown.AnchorPoint=Vector2.new(1,ao.Window.NewElements and 0 or 0.5)





end

ap.DropdownMenu=ak(ao,ap,am,"Dropdown")

ap.Display=ap.DropdownMenu.Display
ap.Refresh=ap.DropdownMenu.Refresh
ap.Select=ap.DropdownMenu.Select
ap.Open=ap.DropdownMenu.Open
ap.Close=ap.DropdownMenu.Close

ag("ImageLabel",{
Image=af.Icon"chevrons-up-down"[1],
ImageRectOffset=af.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=af.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,ap.UIElements.Dropdown and-12 or 0,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=ap.UIElements.Dropdown and ap.UIElements.Dropdown.Frame
or ap.DropdownFrame.UIElements.Main,
})

function ap.Lock(aq)
ap.Locked=true
if ap.Opened or ap.UIElements.MenuCanvas.Visible then
ap:Close()
end
return ap.DropdownFrame:Lock(ap.LockedTitle)
end
function ap.Unlock(aq)
ap.Locked=false
return ap.DropdownFrame:Unlock()
end

if ap.Locked then
ap:Lock()
end

return ap.__type,ap
end

return am end function a.P()




local aa,
af,





















































































ag={},{lua={"and","break","or","else","elseif","if","then","until","repeat","while","do","for","in","end","local","return","function","export",},rbx={"game","workspace","script","math","string","table","task","wait","select","next","Enum","tick","assert","shared","loadstring","tonumber","tostring","type","typeof","unpack","Instance","CFrame","Vector3","Vector2","Color3","UDim","UDim2","Ray","BrickColor","OverlapParams","RaycastParams","Axes","Random","Region3","Rect","TweenInfo","collectgarbage","not","utf8","pcall","xpcall","_G","setmetatable","getmetatable","os","pairs","ipairs",},operators={"#","+","-","*","%","/","^","=","~","=","<",">",},},{
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}local ai=function(

ai)
local ak={}
for al,am in ipairs(ai)do
ak[am]=true
end
return ak end


local ak,
al,
am=ai(af.lua),ai(af.rbx),ai(af.operators)local an=function(

an, ao)
local ap=an[ao]

if ag[ap.."_color"]then
return ag[ap.."_color"]
end

if tonumber(ap)then
return ag.numbers
elseif ap=="nil"then
return ag.null
elseif ap:sub(1,2)=="--"then
return ag.comment
elseif am[ap]then
return ag.operator
elseif ak[ap]then
return ag.lua
elseif al[ap]then
return ag.rbx
elseif ap:sub(1,1)=='"'or ap:sub(1,1)=="'"then
return ag.str
elseif ap=="true"or ap=="false"then
return ag.boolean
end

if an[ao+1]=="("then
if an[ao-1]==":"then
return ag.self_call
end

return ag.call
end

if an[ao-1]=="."then
if an[ao-2]=="Enum"then
return ag.rbx
end

return ag.local_property
end end


function aa.run(ao,ap)
if ap~=nil then
for aq,ar in next,ap do
ag[aq]=ar
end
end

local aq,
ar,

as,
at,
au={},"",false,false,false

for av=1,#ao do
local aw=ao:sub(av,av)

if at then
if aw=="\n"and not au then
table.insert(aq,ar)
table.insert(aq,aw)
ar=""

at=false
elseif ao:sub(av-1,av)=="]]"and au then
ar=ar.."]"

table.insert(aq,ar)
ar=""

at=false
au=false
else
ar=ar..aw
end
elseif as then
if aw==as and ao:sub(av-1,av-1)~="\\"or aw=="\n"then
ar=ar..aw
as=false
else
ar=ar..aw
end
else
if ao:sub(av,av+1)=="--"then
table.insert(aq,ar)
ar="-"
at=true
au=ao:sub(av+2,av+3)=="[["
elseif aw=='"'or aw=="'"then
table.insert(aq,ar)
ar=aw
as=aw
elseif am[aw]then
table.insert(aq,ar)
table.insert(aq,aw)
ar=""
elseif aw:match"[%w_]"then
ar=ar..aw
else
table.insert(aq,ar)
table.insert(aq,aw)
ar=""
end
end
end

table.insert(aq,ar)

local av={}

for aw,ax in ipairs(aq)do
local ay=an(aq,aw)

if ay then
local az=string.format(
'<font color = "#%s">%s</font>',
ay:ToHex(),
ax:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(av,az)
else
table.insert(av,ax)
end
end

return table.concat(av)
end

return aa end function a.Q()

local aa,

af={},a.load'd'
local ag,
ai,

ak=af.New,af.Tween,a.load'P'

function aa.New(al,am,an,ao,ap)
local aq={
Radius=am.ElementConfig.UICorner,
Padding=am.NewElements and am.ElementConfig.UIPadding+4 or am.ElementConfig.UIPadding,

CodeFrame=nil,
}

local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=al.CodeSize,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"

local as,











at,







































au,av=ag("ScrollingFrame",{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,AutomaticCanvasSize=al.Height~=nil and"XY"or"X",ScrollingDirection=al.Height~=nil and"XY"or"X",ElasticBehavior="Never",CanvasSize=UDim2.new(0,0,0,0),ScrollBarThickness=0,},{ar,}),al.CanCopied and ag("TextButton",{BackgroundTransparency=1,Size=UDim2.new(0,35,0,35),Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),AnchorPoint=Vector2.new(1,0),Visible=ao and true or false,},{af.NewRoundFrame(aq.Radius-4,"Squircle",{ImageColor3=Color3.fromHex"#ffffff",ImageTransparency=1,Size=UDim2.new(1,0,1,0),AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Name="Button",},{ag("UIScale",{Scale=1,}),ag("ImageLabel",{Image=af.Icon"copy"[1],ImageRectSize=af.Icon"copy"[2].ImageRectSize,ImageRectOffset=af.Icon"copy"[2].ImageRectPosition,BackgroundTransparency=1,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.new(0,12,0,12),ImageColor3=Color3.fromHex"#ffffff",ImageTransparency=0.1,}),}),})or nil,af.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
Visible=false,
})

local aw,ax=af.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{



ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al.Title and true or false,
},{










ag("TextLabel",{
Text=al.Title,



TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=18,
AutomaticSize="Y",
FontFace=Font.new(af.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),

}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local ay,az=af.NewRoundFrame(aq.Radius,"Squircle",{



ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=al.Height~=nil
and UDim2.new(1,0,al.Height.Scale,al.Height.Offset==0 and-40 or al.Height.Offset)
or UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize=al.Height~=nil and"None"or"Y",
Parent=an,
},{
au,
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,al.Height~=nil and 1 or 0,0),
AutomaticSize=al.Height~=nil and"None"or"Y",
},{
aw,
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
},nil,true)

aq.CodeFrame=ay
aq.CodeFrameModule=az
aq.OutlineFrame=au
aq.OutlineFrameModule=av
aq.TopbarFrame=aw
aq.TopbarFrameModule=ax

af.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
if al.Height~=nil then
as.Size=UDim2.new(1,0,1,al.Title~=nil and-(20+(aq.Padding*2))or nil)
else
as.Size=
UDim2.new(1,0,0,(ar.TextBounds.Y/(ap or 1))+((aq.Padding+3)*2))
end
end)

function aq.Set(aA)
ar.Text=ak.run(aA,al.CodeTheme)
end

function aq.Destroy()
ay:Destroy()
aq=nil
end

aq.Set(al.Code)

if at then
af.AddSignal(at.InputBegan,function(aA)
if
aA.UserInputType==Enum.UserInputType.MouseButton1
or aA.UserInputType==Enum.UserInputType.Touch
then
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end
end)
af.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)
af.AddSignal(at.MouseButton1Click,function()
if ao then
ao()
local aA=af.Icon"check"
at.Button.ImageLabel.Image=aA[1]
at.Button.ImageLabel.ImageRectSize=aA[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aA[2].ImageRectPosition

task.delay(1,function()
local aB=af.Icon"copy"
at.Button.ImageLabel.Image=aB[1]
at.Button.ImageLabel.ImageRectSize=aB[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aB[2].ImageRectPosition
end)
end
end)
end

return aq
end

return aa end function a.R()

local aa=a.load'd'local af, 



ag, 

ai=aa.New, a.load'Q', {}

function ai.New(ak,al)
local am={
__type="Code",
Title=al.Title,
Code=al.Code,
CodeSize=al.CodeSize or 18,
Height=al.Height,
CodeTheme=al.CodeTheme,
Locked=false,
CanCopied=al.CanCopied~=false,
OnCopy=al.OnCopy,

Index=al.Index,
}

local an=not am.Locked











local ao=ag.New(am,al.Window,al.Parent,function()
if an then
local ao,
ap,aq=am.Title or"code",pcall(function()
if toclipboard then
toclipboard(am.Code)
end
if setclipboard then
setclipboard(am.Code)
end

if am.OnCopy then
am.OnCopy()
end
end)
if not ap then
al.WindUI:Notify{
Title="Error",
Content="The "..ao.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,al.WindUI.UIScale)

function am.SetCode(ap,aq)
ao.Set(aq)
am.Code=aq
end

function am.Set(ap,aq)
return am.SetCode(aq)
end

function am.Destroy(ap)
ao.Destroy()
am=nil
end

function am.UpdateShape(ap)
if al.Window.NewElements then
local aq=aa:GetElementPosition(
ap.Elements,
am.Index,
al.ParentType=="HStack"or al.ParentType=="Group"
)

if aq and ao.CodeFrameModule then
ao.CodeFrameModule:SetType(aq)

print(aq)
ao.TopbarFrameModule:SetType(
table.find({"Squircle-BL-BR","SquircleH-BL-BR"},aq)~=nil and"Square"or aq
)
end
end
end

am.UIElements={Main=ao.CodeFrame}
am.ElementFrame=ao.CodeFrame

return am.__type,am
end

return ai end function a.S()

local aa=a.load'd'
local af,ag,


ai=aa.New,aa.Tween,(cloneref or clonereference or function(af)
return af
end)

local ak=ai(game:GetService"UserInputService")
ai(game:GetService"TouchInputService")
local al,
am=ai(game:GetService"RunService"),ai(game:GetService"Players")local an, 


ao=al.RenderStepped, am.LocalPlayer
local ap,

aq,
ar,

as,




at=ao:GetMouse(),a.load'm'.New,a.load'n'.New,{UICorner=9,},nil

function as.Colorpicker(au,av,aw,ax,ay)
local az,











aA={__type="Colorpicker",Title=av.Title,Desc=av.Desc,Default=av.Value or av.Default,Callback=av.Callback,Transparency=av.Transparency,UIElements=av.UIElements,TextPadding=10,},{}
local aB=az.Transparency~=nil

function az.SetHSVFromRGB(b,c)
local d,e,f=Color3.toHSV(c)
az.Hue=d
az.Sat=e
az.Vib=f
end

az:SetHSVFromRGB(az.Default)

local b=a.load'o'
local c=b.Create(nil,"Dialog",aw,ax,aw.UIElements.Main.Main)

az.ColorpickerFrame=c

c.UIElements.Main.Size=UDim2.new(1,0,0,0)



local d,e,f=az.Hue,az.Sat,az.Vib

az.UIElements.Title=af("TextLabel",{
Text=az.Title,
TextSize=20,
FontFace=Font.new(aa.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=c.UIElements.Main,
},{
af("UIPadding",{
PaddingTop=UDim.new(0,az.TextPadding/2),
PaddingLeft=UDim.new(0,az.TextPadding/2),
PaddingRight=UDim.new(0,az.TextPadding/2),
PaddingBottom=UDim.new(0,az.TextPadding/2),
}),
})





local g=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local h=af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=g,
BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

az.UIElements.SatVibMap=af("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+az.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(d,1,1),
BackgroundTransparency=0,
Parent=c.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

h,
})

az.UIElements.Inputs=af("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(
aB and 240 or 210,
40+az.TextPadding
),
BackgroundTransparency=1,
Parent=c.UIElements.Main,
},{
af("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})





local j=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=az.Transparency,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=c.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),







j,
})

local k=af("Frame",{
BackgroundColor3=az.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

af("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+az.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=c.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(0,8),
}),







aa.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
af("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
k,
})

local l={}

for n=0,1,0.1 do
table.insert(l,ColorSequenceKeypoint.new(n,Color3.fromHSV(n,1,1)))
end

local n,




o=af("UIGradient",{Color=ColorSequence.new(l),Rotation=90,}),af("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=g,


BackgroundColor3=az.Default,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local p,q,r=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+az.TextPadding),
Parent=c.UIElements.Main,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
n,
g,
}),function(

p, q)
local r=ar(p,nil,az.UIElements.Inputs,nil,nil,nil,nil,nil,true)

af("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(aa.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=r.Frame,
Text=p,
})

af("UIScale",{
Parent=r,
Scale=0.85,
})

r.Frame.Frame.TextBox.Text=q
r.Size=UDim2.new(0,150,0,42)

return r end,function(


p)
return{
R=math.floor(p.R*255),
G=math.floor(p.G*255),
B=math.floor(p.B*255),
}end


local s,

t,
u,
v,
w=q("Hex","#"..az.Default:ToHex()),q("Red",r(az.Default).R),q("Green",r(az.Default).G),q("Blue",r(az.Default).B),nil
if aB then
w=q("Alpha",((1-az.Transparency)*100).."%")
end

local x=af("Frame",{
Size=UDim2.new(0,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+az.TextPadding),
BackgroundTransparency=1,
Parent=c.UIElements.Main,
LayoutOrder=4,
},{
af("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),






})

aa.AddSignal(c.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",function()
az.UIElements.Title.Size=UDim2.new(
0,
c.UIElements.Main.AbsoluteSize.X/av.UIScale-(c.UIPadding*2),
0,
0
)
x.Size=UDim2.new(
0,
c.UIElements.Main.AbsoluteSize.X/av.UIScale-c.UIPadding*2,
0,
40
)
end)

local y={
{
Title="取消",
Variant="Secondary",
Callback=function()
av.IsShowed=false
for y,z in next,aA do
z:Disconnect()
end
aA={}
end,
},
{
Title="应用",

Variant="Primary",
Callback=function()
av.IsShowed=false
for y,z in next,aA do
z:Disconnect()
end
aA={}

ay(Color3.fromHSV(az.Hue,az.Sat,az.Vib),az.Transparency)
end,
},
}

for z,A in next,y do
local B=aq(
A.Title,
A.Icon,
A.Callback,
A.Variant,
x,
c,
true
)
B.Size=UDim2.new(0.5,-3,0,40)
B.AutomaticSize="None"
end

local z,A,B
if aB then
local C=af("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

A=af("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=C,
},{
af("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

B=af("Frame",{
Size=UDim2.fromScale(1,1),
},{
af("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
af("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

z=af("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+az.TextPadding),
Parent=c.UIElements.Main,
BackgroundTransparency=1,
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
af("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
af("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
B,
C,
})
end

function az.Round(C,D,E)
if E==0 then
return math.floor(D)
end
D=tostring(D)
return D:find"%."and tonumber(D:sub(1,D:find"%."+E))or D
end

function az.Update(C,D,E)
if D then
d,e,f=Color3.toHSV(D)
else
d,e,f=az.Hue,az.Sat,az.Vib
end

az.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(d,1,1)
h.Position=UDim2.new(e,0,1-f,0)
h.BackgroundColor3=Color3.fromHSV(d,e,f)
k.BackgroundColor3=Color3.fromHSV(d,e,f)
o.BackgroundColor3=Color3.fromHSV(d,1,1)
o.Position=UDim2.new(0.5,0,d,0)

s.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(d,e,f):ToHex()
t.Frame.Frame.TextBox.Text=r(Color3.fromHSV(d,e,f)).R
u.Frame.Frame.TextBox.Text=r(Color3.fromHSV(d,e,f)).G
v.Frame.Frame.TextBox.Text=r(Color3.fromHSV(d,e,f)).B

if E or aB then
k.BackgroundTransparency=az.Transparency or E
B.BackgroundColor3=Color3.fromHSV(d,e,f)
A.BackgroundColor3=Color3.fromHSV(d,e,f)
A.BackgroundTransparency=az.Transparency or E
A.Position=UDim2.new(0.5,0,1-az.Transparency or E,0)
w.Frame.Frame.TextBox.Text=az:Round(
(1-az.Transparency or E)*100,
0
).."%"
end
end

az:Update(az.Default,az.Transparency)local C, D=function()


local C=Color3.fromHSV(az.Hue,az.Sat,az.Vib)
return{R=math.floor(C.r*255),G=math.floor(C.g*255),B=math.floor(C.b*255)}end, function(




C, D, E)
return math.clamp(tonumber(C)or 0,D,E)end


table.insert(
aA,
aa.AddSignal(s.Frame.Frame.TextBox.FocusLost,function(E)
if E then
local F=s.Frame.Frame.TextBox.Text:gsub("#","")
local G,H=pcall(Color3.fromHex,F)
if G and typeof(H)=="Color3"then
az.Hue,az.Sat,az.Vib=Color3.toHSV(H)
az:Update()
az.Default=H
end
end
end)
)local E=function(

E, F)
aa.AddSignal(E.Frame.Frame.TextBox.FocusLost,function(G)
if G then
local H,
I=E.Frame.Frame.TextBox,C()
local J=D(H.Text,0,255)
H.Text=tostring(J)

I[F]=J
local K=Color3.fromRGB(I.R,I.G,I.B)
az.Hue,az.Sat,az.Vib=Color3.toHSV(K)
az:Update()
end
end)end


E(t,"R")
E(u,"G")
E(v,"B")

if aB then
aa.AddSignal(w.Frame.Frame.TextBox.FocusLost,function(F)
if F then
local G=w.Frame.Frame.TextBox
local H=D(G.Text,0,100)
G.Text=tostring(H)

az.Transparency=1-H*0.01
az:Update(nil,az.Transparency)
end
end)
end local F, G, H, 








































I=function(F, G)local H=F.AbsolutePosition.X local I,J=H+F.AbsoluteSize.X,F.AbsolutePosition.Y local K,L=J+F.AbsoluteSize.Y,math.clamp(ap.X,H,I)local M=math.clamp(ap.Y,J,K)G.Sat=(L-H)/(I-H)G.Vib=1-((M-J)/(K-J))G:Update()end, function(F, G)local H=F.AbsolutePosition.Y local I=H+F.AbsoluteSize.Y local J=math.clamp(ap.Y,H,I)G.Hue=(J-H)/(I-H)G:Update()end, function(F, G)local H=F.AbsolutePosition.Y local I=H+F.AbsoluteSize.Y local J=math.clamp(ap.Y,H,I)G.Transparency=1-((J-H)/(I-H))G:Update()end, ax.GenerateGUID()

table.insert(
aA,
ak.InputChanged:Connect(function(J)
if
J.UserInputType~=Enum.UserInputType.MouseMovement
and J.UserInputType~=Enum.UserInputType.Touch
then
return
end

if at=="SatVib"then
F(az.UIElements.SatVibMap,az)
elseif at=="Hue"then
G(p,az)
elseif at=="Transparency"then
H(z,az)
end
end)
)

table.insert(
aA,
az.UIElements.SatVibMap.InputBegan:Connect(function(J)
if
J.UserInputType~=Enum.UserInputType.MouseButton1
and J.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=I then
return
end
ax.CurrentInput=I

if at and at~="SatVib"then
return
end

at="SatVib"

F(az.UIElements.SatVibMap,az)
end)
)

table.insert(
aA,
p.InputBegan:Connect(function(J)
if
J.UserInputType~=Enum.UserInputType.MouseButton1
and J.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=I then
return
end
ax.CurrentInput=I

if at and at~="Hue"then
return
end

at="Hue"

G(p,az)
end)
)

if z then
table.insert(
aA,
z.InputBegan:Connect(function(J)
if
J.UserInputType~=Enum.UserInputType.MouseButton1
and J.UserInputType~=Enum.UserInputType.Touch
then
return
end

if ax.CurrentInput and ax.CurrentInput~=I then
return
end
ax.CurrentInput=I

if at and at~="Transparency"then
return
end

at="Transparency"

H(z,az)
end)
)
end

table.insert(
aA,
ak.InputEnded:Connect(function(J)
at=nil

if ax.CurrentInput and ax.CurrentInput~=I then
return
end
ax.CurrentInput=nil
end)
)

return az
end

function as.New(au,av)
local aw,















ax={__type="Colorpicker",Title=av.Title or"Colorpicker",Desc=av.Desc or nil,Locked=av.Locked or false,LockedTitle=av.LockedTitle,Default=av.Default or Color3.new(1,1,1),Callback=av.Callback or function()end,UIScale=av.UIScale,Transparency=av.Transparency,UIElements={},IsShowed=false,},true



aw.ColorpickerFrame=a.load'C'{
Title=aw.Title,
Desc=aw.Desc,
Parent=av.Parent,
TextOffset=40,
Hover=false,
Tab=av.Tab,
Index=av.Index,
Window=av.Window,
ElementTable=aw,
ParentConfig=av,
Tags=av.Tags,
}

aw.UIElements.Colorpicker=aa.NewRoundFrame(as.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=aw.Default,
Parent=aw.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,26,0,26),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},{
aa.NewRoundFrame(as.UICorner,"SquircleGlass",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=0.55,
}),
},true)

function aw.Lock(ay)
aw.Locked=true
ax=false
return aw.ColorpickerFrame:Lock(aw.LockedTitle)
end
function aw.Unlock(ay)
aw.Locked=false
ax=true
return aw.ColorpickerFrame:Unlock()
end

if aw.Locked then
aw:Lock()
end

function aw.Update(ay,az,aA)
aw.UIElements.Colorpicker.ImageTransparency=aA or 0
aw.UIElements.Colorpicker.ImageColor3=az
aw.Default=az
if aA then
aw.Transparency=aA
end
end

function aw.Set(ay,az,aA)
return aw:Update(az,aA)
end

aa.AddSignal(aw.UIElements.Colorpicker.MouseButton1Click,function()
if ax and not aw.IsShowed then
aw.IsShowed=true

as:Colorpicker(aw,av.Window,av.WindUI,function(ay,az)
aw:Update(ay,az)
aw.Default=ay
aw.Transparency=az
aa.SafeCallback(aw.Callback,ay,az)
end).ColorpickerFrame
:Open()
end
end)

return aw.__type,aw
end

return as end function a.T()

local aa=a.load'd'
local af,
ai,

ak=aa.New,aa.Tween,{}

function ak.New(al,am)
local an,


























ao={__type="Section",Title=am.Title or"Section",Desc=am.Desc,Icon=am.Icon,IconThemed=am.IconThemed,TextXAlignment=am.TextXAlignment or"Left",TextSize=am.TextSize or 19,DescTextSize=am.DescTextSize or 16,Box=am.Box or false,BoxBorder=am.BoxBorder or false,FontWeight=am.FontWeight or Enum.FontWeight.SemiBold,DescFontWeight=am.DescFontWeight or Enum.FontWeight.Medium,TextTransparency=am.TextTransparency or 0.05,DescTextTransparency=am.DescTextTransparency or 0.4,Opened=true,UIElements={},HeaderSize=48,IconSize=20,Padding=10,Elements={},Expandable=false,},nil

function an.SetIcon(ap,aq)
an.Icon=aq or nil
if ao then
ao:Destroy()
end
if aq then
ao=aa.Image(
aq,
aq..":"..an.Title,
0,
am.Window.Folder,
an.__type,
true,
an.IconThemed,
"SectionIcon"
)
ao.Size=UDim2.new(0,an.IconSize,0,an.IconSize)
end
end

local ap=af("Frame",{
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
af("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=aa.Icon"chevron-down"[1],
ImageRectSize=aa.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=aa.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageTransparency="SectionExpandIconTransparency",
ImageColor3="SectionExpandIcon",
},
}),
})

if an.Icon then
an:SetIcon(an.Icon)
end

local aq,











ar,as=af("Frame",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,},{af("UIListLayout",{FillDirection="Vertical",HorizontalAlignment=an.TextXAlignment,VerticalAlignment="Center",Padding=UDim.new(0,4),}),}),nil,nil local at=function(

at, au)
return af("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=an.TextXAlignment,
AutomaticSize="Y",
TextSize=au=="Title"and an.TextSize or an.DescTextSize,
TextTransparency=au=="Title"and an.TextTransparency or an.DescTextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(aa.Font,au=="Title"and an.FontWeight or an.DescFontWeight),


Text=at,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
Parent=aq,
})end


ar=at(an.Title,"Title")
if an.Desc then
as=at(an.Desc,"Desc")
end local au, 












av=function()local au=0 if ao then au=au-(an.IconSize+8)end if ap.Visible then au=au-(an.IconSize+8)end aq.Size=UDim2.new(1,au,0,0)end, aa.NewRoundFrame(am.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=am.Parent,

AutomaticSize="Y",
ThemeTag={
ImageTransparency=an.Box and"SectionBoxBackgroundTransparency"or nil,
ImageColor3="SectionBoxBackground",
},
ImageTransparency=not an.Box and 1 or nil,
},{
aa.NewRoundFrame(am.Window.ElementConfig.UICorner-1,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),



ThemeTag={

ImageColor3="SectionBoxBorder",
},
ImageTransparency=an.Box and an.BoxBorder and 0.92 or 1,
Name="Outline",
ClipsDescendants=true,
},{
af("TextButton",{
Size=UDim2.new(1,0,0,an.Expandable and 0 or(not as and an.HeaderSize or 0)),
BackgroundTransparency=1,
AutomaticSize=(not an.Expandable or as)and"Y"or nil,
Text="",
Name="Top",
},{
an.Box and af("UIPadding",{
PaddingTop=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingLeft=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingRight=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
PaddingBottom=UDim.new(
0,
am.Window.ElementConfig.UIPadding+(am.Window.NewElements and 4 or 0)
),
})or nil,
ao,
aq,
af("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
ap,
}),
af("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,an.HeaderSize+10),
},{
an.Box and af("UIPadding",{
PaddingLeft=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingRight=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
PaddingBottom=UDim.new(0,am.Window.ElementConfig.UIPadding/1.5),
})or nil,
af("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,am.Tab.Gap),
VerticalAlignment="Top",
}),
}),
}),
})





an.ElementFrame=av

av.Outline.Top:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
av.Outline.Content.Position=UDim2.new(0,0,0,(av.Outline.Top.AbsoluteSize.Y/am.UIScale)+10)

if an.Opened then
an:Open(true)
else
an.Close(true)
end
end)

local aw=am.ElementsModule

aw.Load(an,av.Outline.Content,aw.Elements,am.Window,am.WindUI,function()
if not an.Expandable then
an.Expandable=true

au()
end
end,aw,am.UIScale,am.Tab)

au()

function an.SetTitle(ax,ay)
an.Title=ay
ar.Text=ay
end

function an.SetDesc(ax,ay)
an.Desc=ay
if not as then
as=at(ay,"Desc")
end
as.Text=ay
end

function an.Destroy(ax)
for ay,az in next,an.Elements do
az:Destroy()
end








av:Destroy()
end

function an.Open(ax,ay)
if an.Expandable then
an.Opened=true
if ay then
av.Size=UDim2.new(
av.Size.X.Scale,
av.Size.X.Offset,
0,
av.Outline.Top.AbsoluteSize.Y/am.UIScale
+(av.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
)
ap.ImageLabel.Rotation=180
else
ai(av,0.33,{
Size=UDim2.new(
av.Size.X.Scale,
av.Size.X.Offset,
0,
av.Outline.Top.AbsoluteSize.Y/am.UIScale
+(av.Outline.Content.AbsoluteSize.Y/am.UIScale)
+10
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(
ap.ImageLabel,
0.2,
{Rotation=180},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end
end
function an.Close(ax,ay)end

aa.AddSignal(av.Outline.Top.MouseButton1Click,function()
if an.Expandable then
if an.Opened then
an:Close()
else
an:Open()
end
end
end)

aa.AddSignal(av.Outline.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if an.Opened then
an:Open(true)
else
an:Close(true)
end
end)

task.defer(function()
if an.Expandable then








av.Size=
UDim2.new(av.Size.X.Scale,av.Size.X.Offset,0,av.Outline.Top.AbsoluteSize.Y/am.UIScale)
av.AutomaticSize="None"
av.Outline.Top.Size=UDim2.new(1,0,0,(not as and an.HeaderSize or 0))
av.Outline.Top.AutomaticSize=(not an.Expandable or as)and"Y"or"None"
av.Outline.Content.Visible=true
end
if an.Opened then
an:Open()
else
an:Close(true)
end
end)

return an.__type,an
end

return ak end function a.U()

local aa=a.load'd'
local af,

ai=aa.New,{}

function ai.New(ak,al)
local am=af("Frame",{
Parent=al.Parent,
Size=not table.find({"Group","HStack"},al.ParentType)and UDim2.new(1,-7,0,7*(al.Columns or 1))or UDim2.new(0,7*(al.Columns or 1),0,0),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=am}
end

return ai end function a.V()
local aa=a.load'd'
local af,

ai,ak=aa.New,{},function(

af)
if type(af)=="string"then
local ai,ak=af:match"(%d+):(%d+)"
if ai and ak then
return tonumber(ai)/tonumber(ak)
end
elseif type(af)=="number"then
return af
end
return nil end


function ai.New(al,am)
local an={
__type="Image",
Image=am.Image or"",
AspectRatio=am.AspectRatio or"16:9",
Radius=am.Radius or am.Window.ElementConfig.UICorner,
}
local ao=aa.Image(
an.Image,
an.Image,
an.Radius,
am.Window.Folder,
"Image",
false
)
if ao and ao.Parent then
ao.Parent=am.Parent
ao.Size=UDim2.new(1,0,0,0)
ao.BackgroundTransparency=1












local ap,
aq=ak(an.AspectRatio),nil

if ap then
aq=af("UIAspectRatioConstraint",{
Parent=ao,
AspectRatio=ap,
AspectType="ScaleWithParentSize",
DominantAxis="Width"
})
end

function an.Destroy(ar)
ao:Destroy()
end
end

return an.__type,an
end

return ai end function a.W()
local aa=a.load'd'
local af,

ai=aa.New,{}

function ai.New(ak,al)
local am,





an={__type="Group",Elements={},ElementFrame=nil,},af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar,

as,
at=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6),{},0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then return end

local av,

aw=1/au,ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.X()
local aa=a.load'd'
local af,

ai=aa.New,{}

function ai.New(ak,al)
local am,






an={__type="HStack",AutoSpace=al.AutoSpace or false,Elements={},ElementFrame=nil,},af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Horizontal",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6)),
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,
function(ap,aq)
local ar,

as,
at=al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6),{},0

for au,av in next,aq do
if av.__type=="Space"then
at=at+(av.ElementFrame.Size.X.Offset or 6)
elseif av.__type=="Divider"then
at=at+(av.ElementFrame.Size.X.Offset or 1)
else
table.insert(as,av)
end
end

local au=#as
if au==0 then
return
end

local av,

aw=1/au,ar*(au-1)

local ax=-(aw+at)

local ay=math.floor(ax/au)
local az=ax-(ay*au)

for aA,aB in next,as do
local b=ay
if aA<=math.abs(az)then
b=b-1
end

if aB.ElementFrame then
aB.ElementFrame.Size=UDim2.new(av,b,1,0)
end
end
end,
ao,
al.UIScale,
al.Tab
)

if am.AutoSpace then
for ap in next,ao.Elements do
if ap~="Space"and ap~="Divider"then
local aq=am[ap]
am[ap]=function(ar,as)
if#am.Elements>0 then
am:Space()
end
return aq(ar,as)
end
end
end
end

return am.__type,am
end

return ai end function a.Y()

local aa=a.load'd'
local af,

ai=aa.New,{}

function ai.New(ak,al)
local am,





an={__type="VStack",Elements={},ElementFrame=nil,},af("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=al.Parent,
},{
af("UIListLayout",{
FillDirection="Vertical",
HorizontalAlignment="Center",

Padding=UDim.new(0,al.Tab and al.Tab.Gap or(al.Window.NewElements and 1 or 6))
}),
})

am.ElementFrame=an

local ao=al.ElementsModule
ao.Load(
am,
an,
ao.Elements,
al.Window,
al.WindUI,







































nil,
ao,
al.UIScale,
al.Tab
)



return am.__type,am
end

return ai end function a.Z()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af,

ai=aa(game:GetService"UserInputService"),a.load'd'
local ak,

al=ai.New,{}














function al.New(am,an)
local ao,








ap,
aq,
ar,as={__type="Viewport",Object=an.Object,Camera=an.Camera or Instance.new"Camera",Interactive=an.Interactive or false,Height=an.Height or 200,Focused=an.Focused~=false,},false,false,0

local at=ai.NewRoundFrame(an.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,ao.Height),
Parent=an.Parent,
ThemeTag={
ImageColor3="ViewportBackground",
ImageTransparency="ViewportBackgroundTransparency",
},
},{
ak("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("UICorner",{
CornerRadius=UDim.new(0,an.Window.ElementConfig.UICorner),
}),
ak("ViewportFrame",{
Name="Viewport",
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
CurrentCamera=ao.Camera,
Active=ao.Interactive,
},{
ao.Object,
}),
}),
})local au, 











av=function(au)local av,aw=at.CanvasGroup.Viewport.AbsolutePosition,at.CanvasGroup.Viewport.AbsoluteSize return au.X>=av.X and au.X<=av.X+aw.X and au.Y>=av.Y and au.Y<=av.Y+aw.Y end, an.WindUI.GenerateGUID()

ai.AddSignal(at.CanvasGroup.Viewport.MouseEnter,function()
if ao.Interactive then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=false
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputEnded,function(aw)
if
aw.UserInputType==Enum.UserInputType.MouseMovement
or aw.UserInputType==Enum.UserInputType.Touch
then
an.Tab.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputBegan,function(aw)
if ao.Interactive then
if
(aw.UserInputType==Enum.UserInputType.MouseButton1)
or(aw.UserInputType==Enum.UserInputType.Touch and not aq)
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=av then
return
end

an.WindUI.CurrentInput=av

ap=true
as=aw.Position
end
end
end)

ai.AddSignal(af.InputEnded,function(aw)
if ao.Interactive then
if
aw.UserInputType==Enum.UserInputType.MouseButton1
or aw.UserInputType==Enum.UserInputType.Touch
then
if an.WindUI.CurrentInput and an.WindUI.CurrentInput~=av then
return
end

an.WindUI.CurrentInput=nil

ap=false
end
end
end)

ai.AddSignal(af.InputChanged,function(aw)
if ao.Interactive and ap and not aq then
if
aw.UserInputType==Enum.UserInputType.MouseMovement
or aw.UserInputType==Enum.UserInputType.Touch
then
local ax=aw.Position-as
as=aw.Position

local ay,
az,

aA=ao.Object:GetPivot().Position,ao.Camera,CFrame.fromAxisAngle(Vector3.new(0,1,0),-ax.X*0.02)
az.CFrame=CFrame.new(ay)*aA*CFrame.new(-ay)*az.CFrame

local aB=CFrame.fromAxisAngle(az.CFrame.RightVector,-ax.Y*0.02)
local b=CFrame.new(ay)*aB*CFrame.new(-ay)*az.CFrame

if b.UpVector.Y>0.1 then
az.CFrame=b
end
end
end
end)

ai.AddSignal(at.CanvasGroup.Viewport.InputChanged,function(aw)
if ao.Interactive then
if aw.UserInputType==Enum.UserInputType.MouseWheel then
local ax=aw.Position.Z*2
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*ax
end
end
end)

ai.AddSignal(af.TouchPinch,function(aw,ax,ay,az)
if not au(aw[1])or not au(aw[2])then
return
end
if ao.Interactive then
if az==Enum.UserInputState.Begin then
aq=true
ap=false
ar=(aw[1]-aw[2]).Magnitude
elseif az==Enum.UserInputState.Change then
if aq then
local aA=(aw[1]-aw[2]).Magnitude
local aB=(aA-ar)*0.03
ar=aA
ao.Camera.CFrame+=ao.Camera.CFrame.LookVector*aB
end
elseif az==Enum.UserInputState.End or az==Enum.UserInputState.Cancel then
aq=false
end
end
end)local aw=function()


local aw=ao.Object:IsA"BasePart"and ao.Object.Size
or select(2,ao.Object:GetBoundingBox(0))
local ax=math.max(aw.X,aw.Y,aw.Z)
local ay,
az=ax*2,ao.Object:GetPivot().Position

ao.Camera.CFrame=
CFrame.new(az+Vector3.new(0,ax/2,ay),az)end


if ao.Focused then
aw()
end

function ao.SetObject(ax,ay,az)
if az then
ay=ay:Clone()
end
if ao.Object then
ao.Object:Destroy()
end

ao.Object=ay
ao.Object.Parent=at.CanvasGroup.Viewport
end

function ao.SetHeight(ax,ay)
at.Size=UDim2.new(1,0,0,ay)
end

function ao.Focus(ax)
if ao.Object then
aw()
end
end

function ao.SetCamera(ax,ay)
ao.Camera=ay
at.CanvasGroup.Viewport.CurrentCamera=ay
end

function ao.SetInteractive(ax,ay)
ao.Interactive=ay
at.CanvasGroup.Viewport.Active=ay
end

ao.Main=at

return ao.__type,ao
end

return al end function a._()

return{
Elements={
Paragraph=a.load'D',
Button=a.load'E',
Toggle=a.load'H',
Slider=a.load'I',
ProgressBar=a.load'J',
Keybind=a.load'K',
Input=a.load'L',
Dropdown=a.load'O',
Code=a.load'R',
Colorpicker=a.load'S',
Section=a.load'T',
Divider=a.load'M',
Space=a.load'U',
Image=a.load'V',
Group=a.load'W',
HStack=a.load'X',
VStack=a.load'Y',
Viewport=a.load'Z',

},
Load=function(aa,af,ai,ak,al,am,an,ao,ap)
for aq,ar in next,ai do
aa[aq]=function(as,at)
at=at or{}
at.Tab=ap or aa
at.ParentType=aa.__type
at.ParentTable=aa
at.Index=#aa.Elements+1
at.GlobalIndex=#ak.AllElements+1
at.Parent=af
at.Window=ak
at.WindUI=al
at.UIScale=ao
at.ElementsModule=an local

au, av=ar:New(at)

if at.Flag and typeof(at.Flag)=="string"then
if ak.CurrentConfig then
ak.CurrentConfig:Register(at.Flag,av)

if ak.PendingConfigData and ak.PendingConfigData[at.Flag]then
local aw,

ax=ak.PendingConfigData[at.Flag],ak.ConfigManager
if ax.Parser[aw.__type]then
task.defer(function()
local ay,az=pcall(function()
ax.Parser[aw.__type].Load(av,aw)
end)

if ay then
ak.PendingConfigData[at.Flag]=nil
else
warn(
"[ WindUI ] Failed to apply pending config for '"
..at.Flag
.."': "
..tostring(az)
)
end
end)
end
end
else
ak.PendingFlags=ak.PendingFlags or{}
ak.PendingFlags[at.Flag]=av
end
end

local aw
for ax,ay in next,av do
if typeof(ay)=="table"and ax~="ElementFrame"and ax:match"Frame$"then
aw=ay
break
end
end

if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
return aw.SetTitle and aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
return aw.SetDesc and aw:SetDesc(ay)
end
function av.SetImage(ax,ay,az)
return aw.SetImage and aw:SetImage(ay,az)
end
function av.SetThumbnail(ax,ay,az)
return aw.SetThumbnail and aw:SetThumbnail(ay,az)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
aw:Destroy()

table.remove(ak.AllElements,at.GlobalIndex)
table.remove(aa.Elements,at.Index)
table.remove(ap.Elements,at.Index)
aa:UpdateAllElementShapes(aa)
end
end

ak.AllElements[at.Index]=av
aa.Elements[at.Index]=av
if ap then
ap.Elements[at.Index]=av
end

if ak.NewElements then
aa:UpdateAllElementShapes(aa)
end

if am then
am(av,aa.Elements)
end
return av
end
end
function aa.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end

if not au and at.UpdateShape then
au=at
end

if au then

au.Index=as
if au.UpdateShape then

au.UpdateShape(ar)
end
end
end
end
end,
}end function a.aa()

local aa,



af=(cloneref or clonereference or function(aa)return aa end),game:GetService"Players"

aa(game:GetService"UserInputService")
local ai,

ak=af.LocalPlayer:GetMouse(),a.load'd'
local al,

am,
an,



ao=ak.New,a.load'B'.New,a.load'x'.New,{


Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(al)end,
}

function ao.Init(ap,aq,ar,as)
Window=ap
WindUI=aq
ao.ToolTipParent=ar
ao.TabHighlight=as
return ao
end

function ao.New(ap,aq)
local ar={
__type="Tab",
Title=ap.Title or"Tab",
Desc=ap.Desc,
Icon=ap.Icon,
IconColor=ap.IconColor,
IconShape=ap.IconShape,
IconThemed=ap.IconThemed,
Locked=ap.Locked,
ShowTabTitle=ap.ShowTabTitle,
TabTitleAlign=ap.TabTitleAlign or"Left",
CustomEmptyPage=(ap.CustomEmptyPage and next(ap.CustomEmptyPage)~=nil)and ap.CustomEmptyPage
or{Icon="lucide:frown",IconSize=48,Title="This tab is Empty",Desc=nil},
Border=ap.Border,
Selected=false,
Index=nil,
Parent=ap.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,

TabPaddingX=4+(Window.UIPadding/2),
TabPaddingY=3+(Window.UIPadding/2),
TitlePaddingY=0,
}









if ar.IconShape then
ar.TabPaddingX=2+(Window.UIPadding/4)
ar.TabPaddingY=2+(Window.UIPadding/4)
ar.TitlePaddingY=2+(Window.UIPadding/4)
end

ao.TabCount=ao.TabCount+1

local as=ao.TabCount
ar.Index=as

ar.UIElements.Main=ak.NewRoundFrame(ar.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=ap.Parent,
ThemeTag={
ImageColor3="TabBackground",
},
ImageTransparency=1,
},{
ak.NewRoundFrame(ar.UICorner-1,"Glass-1.4",{
Size=UDim2.new(1,1,1,1),
ThemeTag={
ImageColor3="TabBorder",
},
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageTransparency=1,
Name="Outline",
},{













}),
ak.NewRoundFrame(ar.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,2+(Window.UIPadding/2)),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="TabTitle",
},
TextTransparency=not ar.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
},{
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TitlePaddingY),


PaddingBottom=UDim.new(0,ar.TitlePaddingY),
}),
}),
al("UIPadding",{
PaddingTop=UDim.new(0,ar.TabPaddingY),
PaddingLeft=UDim.new(0,ar.TabPaddingX),
PaddingRight=UDim.new(0,ar.TabPaddingX),
PaddingBottom=UDim.new(0,ar.TabPaddingY),
}),
}),
},true)

local at,
au,
av=0,nil,nil

if ar.Icon then
au=ak.Image(
ar.Icon,
ar.Icon..":"..ar.Title,
0,
Window.Folder,
ar.__type,
ar.IconColor and false or true,
ar.IconThemed,
"TabIcon"
)
au.Size=UDim2.new(0,16,0,16)
if ar.IconColor then
au.ImageLabel.ImageColor3=ar.IconColor
end
if not ar.IconShape then
au.Parent=ar.UIElements.Main.Frame
ar.UIElements.Icon=au
au.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-18-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
elseif ar.IconColor then
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Squircle",
{
Size=UDim2.new(0,26,0,26),
ImageColor3=ar.IconColor,
Parent=ar.UIElements.Main.Frame,
},
{
au,
ak.NewRoundFrame(
ar.IconShape~="Circle"and(ar.UICorner+5-(2+(Window.UIPadding/4)))or 9999,
"Glass-1.4",
{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=0,
Name="Outline",
},
{













}
),
}
)
au.AnchorPoint=Vector2.new(0.5,0.5)
au.Position=UDim2.new(0.5,0,0.5,0)
au.ImageLabel.ImageTransparency=0
au.ImageLabel.ImageColor3=ak.GetTextColorForHSB(ar.IconColor,0.68)
at=-28-(Window.UIPadding/2)
ar.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,at,0,0)
end

av=
ak.Image(ar.Icon,ar.Icon..":"..ar.Title,0,Window.Folder,ar.__type,true,ar.IconThemed)
av.Size=UDim2.new(0,16,0,16)
av.ImageLabel.ImageTransparency=not ar.Locked and 0 or 0.7
at=-30




end

ar.UIElements.ContainerFrame=al("ScrollingFrame",{
Size=UDim2.new(1,0,1,ar.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
al("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,ar.Gap),
HorizontalAlignment="Center",
}),
})





ar.UIElements.ContainerFrameCanvas=al("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
ar.UIElements.ContainerFrame,
al("Frame",{
Size=UDim2.new(1,-14,1,-14),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Name="ScrollSliderHolder",
}),
al("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=ar.ShowTabTitle or false,
Name="TabTitle",
},{
av,
al("TextLabel",{
Text=ar.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(0,0,1,0),
FontFace=Font.new(ak.Font,Enum.FontWeight.SemiBold),

RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
AutomaticSize="X",
}),
al("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
al("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment=ar.TabTitleAlign,
}),
}),
al("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=ar.ShowTabTitle or false,
}),
})

ao.Containers[as]=ar.UIElements.ContainerFrameCanvas
ao.Tabs[as]=ar

ar.ContainerFrame=ar.UIElements.ContainerFrameCanvas

ak.AddSignal(ar.UIElements.Main.MouseButton1Click,function()
if not ar.Locked then
ao:SelectTab(as)
end
end)

if Window.ScrollBarEnabled then
an(
ar.UIElements.ContainerFrame,
ar.UIElements.ContainerFrameCanvas.ScrollSliderHolder,
Window,
4,
WindUI
)
end

local aw,
ax,
ay,
az=nil,nil,nil,false


if ar.Desc then
ak.AddSignal(ar.UIElements.Main.InputBegan,function()
az=true
ax=task.spawn(function()
task.wait(0.35)
if az and not aw then
aw=am(ar.Desc,ao.ToolTipParent,true)
aw.Container.AnchorPoint=Vector2.new(0.5,0.5)local aA=function()


if aw then
aw.Container.Position=UDim2.new(0,ai.X,0,ai.Y-4)
end end


aA()
ay=ai.Move:Connect(aA)
aw:Open()
end
end)
end)
end

ak.AddSignal(ar.UIElements.Main.MouseEnter,function()
if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBackgroundHoverTransparency",
ImageColor3="TabBackgroundHover",
},0.1)
end
end)
ak.AddSignal(ar.UIElements.Main.InputEnded,function()
if ar.Desc then
az=false
if ax then
task.cancel(ax)
ax=nil
end
if ay then
ay:Disconnect()
ay=nil
end
if aw then
aw:Close()
aw=nil
end
end

if not ar.Locked then
ak.SetThemeTag(ar.UIElements.Main.Frame,{
ImageTransparency="TabBorderTransparency",
},0.1)
end
end)

function ar.ScrollToTheElement(aA,aB)
ar.UIElements.ContainerFrame.ScrollingEnabled=false

ak.Tween(ar.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,
ar.Elements[aB].ElementFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.AbsolutePosition.Y
-ar.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if ar.Elements[aB].Highlight then
ar.Elements[aB]:Highlight()
end
ar.UIElements.ContainerFrame.ScrollingEnabled=true
end)

return ar
end



local aA=a.load'_'

aA.Load(
ar,
ar.UIElements.ContainerFrame,
aA.Elements,
Window,
WindUI,
nil,
aA,
aq,
ar
)

function ar.LockAll(aB)

for b,c in next,Window.AllElements do
if c.Tab and c.Tab.Index and c.Tab.Index==ar.Index and c.Lock then
c:Lock()
end
end
end
function ar.UnlockAll(aB)
for b,c in next,Window.AllElements do
if c.Tab and c.Tab.Index and c.Tab.Index==ar.Index and c.Unlock then
c:Unlock()
end
end
end
function ar.GetLocked(aB)
local b={}

for c,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Locked==true then
table.insert(b,d)
end
end

return b
end
function ar.GetUnlocked(aB)
local b={}

for c,d in next,Window.AllElements do
if d.Tab and d.Tab.Index and d.Tab.Index==ar.Index and d.Locked==false then
table.insert(b,d)
end
end

return b
end

function ar.Select(aB)
return ao:SelectTab(ar.Index)
end

task.spawn(function()
local aB
if ar.CustomEmptyPage.Icon then
aB=
ak.Image(ar.CustomEmptyPage.Icon,ar.CustomEmptyPage.Icon,0,"Temp","EmptyPage",true)
aB.Size=
UDim2.fromOffset(ar.CustomEmptyPage.IconSize or 48,ar.CustomEmptyPage.IconSize or 48)
end

local b,



















































c=al("Frame",{BackgroundTransparency=1,Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),Parent=ar.UIElements.ContainerFrame,},{al("UIListLayout",{Padding=UDim.new(0,8),SortOrder="LayoutOrder",VerticalAlignment="Center",HorizontalAlignment="Center",FillDirection="Vertical",}),aB,ar.CustomEmptyPage.Title and al("TextLabel",{AutomaticSize="XY",Text=ar.CustomEmptyPage.Title,ThemeTag={TextColor3="Text",},TextSize=18,TextTransparency=0.5,BackgroundTransparency=1,FontFace=Font.new(ak.Font,Enum.FontWeight.Medium),})or nil,ar.CustomEmptyPage.Desc and al("TextLabel",{AutomaticSize="XY",Text=ar.CustomEmptyPage.Desc,ThemeTag={TextColor3="Text",},TextSize=15,TextTransparency=0.65,BackgroundTransparency=1,FontFace=Font.new(ak.Font,Enum.FontWeight.Regular),})or nil,}),nil
c=ak.AddSignal(ar.UIElements.ContainerFrame.ChildAdded,function()
b.Visible=false
c:Disconnect()
end)
end)

return ar
end

function ao.OnChange(ap,aq)
ao.OnChangeFunc=aq
end

function ao.SelectTab(ap,aq)
if not ao.Tabs[aq].Locked then
ao.SelectedTab=aq

for ar,as in next,ao.Tabs do
if not as.Locked then
ak.SetThemeTag(as.UIElements.Main,{
ImageTransparency="TabBorderTransparency",
},0.15)
if as.Border then
ak.SetThemeTag(as.UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparency",
},0.15)
end
ak.SetThemeTag(as.UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparency",
},0.15)
if as.UIElements.Icon and not as.IconColor then
ak.SetThemeTag(as.UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparency",
},0.15)
end
as.Selected=false
end
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main,{
ImageColor3="TabBackgroundActive",
ImageTransparency="TabBackgroundActiveTransparency",
},0.15)
if ao.Tabs[aq].Border then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Outline,{
ImageTransparency="TabBorderTransparencyActive",
},0.15)
end
ak.SetThemeTag(ao.Tabs[aq].UIElements.Main.Frame.TextLabel,{
TextTransparency="TabTextTransparencyActive",
},0.15)
if ao.Tabs[aq].UIElements.Icon and not ao.Tabs[aq].IconColor then
ak.SetThemeTag(ao.Tabs[aq].UIElements.Icon.ImageLabel,{
ImageTransparency="TabIconTransparencyActive",
},0.15)
end
ao.Tabs[aq].Selected=true

task.spawn(function()
for ar,as in next,ao.Containers do
as.AnchorPoint=Vector2.new(0,0.05)
as.Visible=false
end
ao.Containers[aq].Visible=true
local ar,

as=game:GetService"TweenService",TweenInfo.new(0.15,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local at=ar:Create(ao.Containers[aq],as,{
AnchorPoint=Vector2.new(0,0),
})
at:Play()
end)

ao.OnChangeFunc(aq)
end
end

return ao end function a.ab()

local aa,


af={},a.load'd'
local ai,
ak,

al=af.New,af.Tween,a.load'aa'

function aa.New(am,an,ao,ap,aq)
local ar,











as={Title=am.Title or"Section",Icon=am.Icon,IconThemed=am.IconThemed,Opened=am.Opened or false,HeaderSize=42,IconSize=18,Expandable=false,},nil
if ar.Icon then
as=af.Image(
ar.Icon,
ar.Icon,
0,
ao,
"Section",
true,
ar.IconThemed,
"TabSectionIcon"
)

as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=.25
end

local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=af.Icon"chevron-down"[1],
ImageRectSize=af.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=af.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=.7,
})
})

local au=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=an,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(
1,
as and(-ar.IconSize-10)*2
or(-ar.IconSize-10),

1,
0
),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(af.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=.7,

TextWrapped=true
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10)
}),
at,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
})
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize)
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
})
})


function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return al.New(aw,ap)
end

function ar.Open(av)
if ar.Expandable then
ar.Opened=true
ak(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ap))
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ak(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
ak(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize)
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ak(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

af.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

af.AddSignal(au.Content.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
if ar.Opened then
ar:Open()
end
end)

if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end



return ar
end


return aa end function a.ac()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
}end function a.ad()
local aa=(cloneref or clonereference or function(aa)
return aa
end)

aa(game:GetService"UserInputService")

local af,




ai={Margin=8,Padding=9,},a.load'd'
local ak,
al=ai.New,ai.Tween

function af.new(am,an,ao)
local ap={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=a.load'ac',
}

local aq,
















ar,





















as=ak("TextBox",{Text="",PlaceholderText="搜索...",ThemeTag={PlaceholderColor3="Placeholder",TextColor3="Text",},Size=UDim2.new(1,-((ap.IconSize*2)+(ap.Padding*2)),0,0),AutomaticSize="Y",ClipsDescendants=true,ClearTextOnFocus=false,BackgroundTransparency=1,TextXAlignment="Left",FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),TextSize=18,}),ak("ImageLabel",{Image=ai.Icon"x"[1],ImageRectSize=ai.Icon"x"[2].ImageRectSize,ImageRectOffset=ai.Icon"x"[2].ImageRectPosition,BackgroundTransparency=1,ThemeTag={ImageColor3="Icon",},ImageTransparency=0.1,Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),},{ak("TextButton",{Size=UDim2.new(1,8,1,8),BackgroundTransparency=1,Active=true,ZIndex=999999999,AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,0),Text="",}),}),ak("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding),
}),
})

local at=ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="WindowSearchBarBackground",
},
ImageTransparency=0,
},{
ai.NewRoundFrame(ap.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Frame",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{








ak("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ak("ImageLabel",{
Image=ai.Icon"search"[1],
ImageRectSize=ai.Icon"search"[2].ImageRectSize,
ImageRectOffset=ai.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
aq,
ar,
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak("UIPadding",{
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
}),
}),
}),
ak("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ak("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
as,
ak("UISizeConstraint",{
MaxSize=Vector2.new(ap.Width,ap.MaxHeight),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local au,av,aw=ak("Frame",{
Size=UDim2.new(0,ap.Width,0,0),
AutomaticSize="Y",
Parent=an,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ak("UIScale",{
Scale=0.9,
}),
at,















}),function(

au, av, aw, ax, ay, az)
local aA=ak("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ax or nil,
},{
ai.NewRoundFrame(ap.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ai.NewRoundFrame(ap.Radius-11,"Glass-1",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="White",
},
ImageTransparency=1,
Name="Outline",
},{








ak("UIPadding",{
PaddingTop=UDim.new(0,ap.Padding-2),
PaddingLeft=UDim.new(0,ap.Padding),
PaddingRight=UDim.new(0,ap.Padding),
PaddingBottom=UDim.new(0,ap.Padding-2),
}),
ak("ImageLabel",{
Image=ai.Icon(aw)[1],
ImageRectSize=ai.Icon(aw)[2].ImageRectSize,
ImageRectOffset=ai.Icon(aw)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,ap.IconSize,0,ap.IconSize),
}),
ak("Frame",{
Size=UDim2.new(1,-ap.IconSize-ap.Padding,0,0),
BackgroundTransparency=1,
},{
ak("TextLabel",{
Text=au,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ak("TextLabel",{
Text=av or"",
Visible=av and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ak("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,ap.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ak("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-ap.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=ay,

},{
ai.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ak("Frame",{
Size=UDim2.new(1,-ap.Padding-2,0,0),
Position=UDim2.new(0,ap.Padding+2,0,0),
BackgroundTransparency=1,
},{
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ak("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})



aA.Main.Size=UDim2.new(
1,
0,
0,
aA.Main.Outline.Frame.Desc.Visible
and(((ap.Padding-2)*2)+aA.Main.Outline.Frame.Title.TextBounds.Y+6+aA.Main.Outline.Frame.Desc.TextBounds.Y)
or(((ap.Padding-2)*2)+aA.Main.Outline.Frame.Title.TextBounds.Y)
)

ai.AddSignal(aA.Main.MouseEnter,function()
al(aA.Main,0.04,{ImageTransparency=0.95}):Play()

end)
ai.AddSignal(aA.Main.InputEnded,function()
al(aA.Main,0.08,{ImageTransparency=1}):Play()

end)
ai.AddSignal(aA.Main.MouseButton1Click,function()
if az then
az()
end
end)

return aA end,function(


au, av)
if not av or av==""then
return false
end

if not au or au==""then
return false
end

local aw,
ax=string.lower(au),string.lower(av)

return string.find(aw,ax,1,true)~=nil end local ax=function(


ax)
if not ax or ax==""then
return{}
end

local ay={}
for az,aA in next,am.Tabs do
local aB,
b=aw(aA.Title or"",ax),{}

for c,d in next,aA.Elements do
if d.__type~="Section"then
local e,
f=aw(d.Title or"",ax),aw(d.Desc or"",ax)

if e or f then
b[c]={
Title=d.Title,
Desc=d.Desc,
Original=d,
__type=d.__type,
Index=c,
}
end
end
end

if aB or next(b)~=nil then
ay[az]={
Tab=aA,
Title=aA.Title,
Icon=aA.Icon,
Elements=b,
}
end
end
return ay end


ai.AddSignal(as.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()

al(as,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(
as.UIListLayout.AbsoluteContentSize.Y+(ap.Padding*2),
0,
ap.MaxHeight
)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()






end)

function ap.Open(ay)
task.spawn(function()
at.Frame.Visible=true
au.Visible=true
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function ap.Close(ay,az)
task.spawn(function()
ao()
at.Frame.Visible=false
al(au.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
au.Visible=false
if az then
au:Destroy()
end
end)
end

ai.AddSignal(ar.TextButton.MouseButton1Click,function()
ap:Close(true)
end)

ap:Open()

function ap.Search(ay,az)
az=az or""

local aA=ax(az)

as.Visible=true
at.Frame.Results.Frame.Visible=true
for aB,b in next,as:GetChildren()do
if b.ClassName~="UIListLayout"and b.ClassName~="UIPadding"then
b:Destroy()
end
end

if aA and next(aA)~=nil then
for aB,b in next,aA do
local c=ap.Icons.Tab
local d=av(b.Title,nil,c,as,true,function()
ap:Close()
am:SelectTab(aB)
end)
if b.Elements and next(b.Elements)~=nil then
for e,f in next,b.Elements do
local g=ap.Icons[f.__type]
av(
f.Title,
f.Desc,
g,
d:FindFirstChild"ParentContainer"and d.ParentContainer.Frame
or nil,
false,
function()
ap:Close()
am:SelectTab(aB)
if b.Tab.ScrollToTheElement then

b.Tab:ScrollToTheElement(f.Index)
end

end
)

end
end
end
elseif az~=""then
ak("TextLabel",{
Size=UDim2.new(1,0,0,70),
Text="未找到结果",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
Parent=as,
Name="NotFound",
})
else
as.Visible=false
at.Frame.Results.Frame.Visible=false
end
end

ai.AddSignal(aq:GetPropertyChangedSignal"Text",function()
ap:Search(aq.Text)
end)

return ap
end

return af end function a.ae()



local aa=(cloneref or clonereference or function(aa)
return aa
end)

local af,
ai,
ak,

al,

am,

an=aa(game:GetService"UserInputService"),aa(game:GetService"RunService"),aa(game:GetService"Players"),workspace.CurrentCamera,a.load't',a.load'd'
local ao,
ap,


aq,
ar,
as,
at,

au=an.New,an.Tween,a.load'w'.New,a.load'm'.New,a.load'x'.New,a.load'y',a.load'z'



return function(av)
local aw={
Title=av.Title or"UI 库",
Author=av.Author,
Icon=av.Icon,
IconSize=av.IconSize or 22,
IconThemed=av.IconThemed,
IconRadius=av.IconRadius or 0,
Folder=av.Folder,
Resizable=av.Resizable~=false,
Background=av.Background,
BackgroundImageTransparency=av.BackgroundImageTransparency or 0,
ShadowTransparency=av.ShadowTransparency or 0.6,
User=av.User or{},
Footer=av.Footer or{},
Topbar=av.Topbar or{Height=52,ButtonsType="Default"},

Size=av.Size,

MinSize=av.MinSize or Vector2.new(560,350),
MaxSize=av.MaxSize or Vector2.new(850,560),

TopBarButtonIconSize=av.TopBarButtonIconSize,

ToggleKey=av.ToggleKey,
ElementsRadius=av.ElementsRadius,
Radius=av.Radius or 16,
Transparent=av.Transparent or false,
HideSearchBar=av.HideSearchBar~=false,
ScrollBarEnabled=av.ScrollBarEnabled or false,
SideBarWidth=av.SideBarWidth or 200,
Acrylic=av.Acrylic or false,
NewElements=av.NewElements or false,
IgnoreAlerts=av.IgnoreAlerts or false,
HidePanelBackground=av.HidePanelBackground or false,
AutoScale=av.AutoScale~=false,
OpenButton=av.OpenButton,
DragFrameSize=160,

Position=UDim2.new(0.5,0,0.5,0),
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=av.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=av.Resizable~=false,
IsOpenButtonEnabled=true,

CurrentConfig=nil,
ConfigManager=nil,
AcrylicPaint=nil,
CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,

TopBarButtons={},
AllElements={},

ElementConfig={},

PendingFlags={},

IsToggleDragging=false,
}

aw.UICorner=aw.Radius

aw.TopBarButtonIconSize=aw.TopBarButtonIconSize or(aw.Topbar.ButtonsType=="Mac"and 11 or 16)

aw.ElementConfig={
UIPadding=(aw.NewElements and 10 or 13),
UICorner=aw.ElementsRadius or(aw.NewElements and 23 or 16),
}

local ax=aw.Size or UDim2.new(0,580,0,460)
aw.Size=UDim2.new(
ax.X.Scale,
math.clamp(ax.X.Offset,aw.MinSize.X,aw.MaxSize.X),
ax.Y.Scale,
math.clamp(ax.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

if aw.Topbar=={}then
aw.Topbar={Height=52,ButtonsType="Default"}
end

if not ai:IsStudio()and aw.Folder and writefile then
if not isfolder("WindUI/"..aw.Folder)then
makefolder("WindUI/"..aw.Folder)
end
if not isfolder("WindUI/"..aw.Folder.."/assets")then
makefolder("WindUI/"..aw.Folder.."/assets")
end
if not isfolder(aw.Folder)then
makefolder(aw.Folder)
end
if not isfolder(aw.Folder.."/assets")then
makefolder(aw.Folder.."/assets")
end
end

local ay=ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
})

if aw.Folder then
aw.ConfigManager=au:Init(aw)
end

if aw.Acrylic then local
az=am.AcrylicPaint{UseAcrylic=aw.Acrylic}

aw.AcrylicPaint=az
end

local az,
















aA,


















aB=ao("Frame",{Size=UDim2.new(0,32,0,32),Position=UDim2.new(1,0,1,0),AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,ZIndex=99,Active=true,},{ao("ImageLabel",{Size=UDim2.new(0,96,0,96),BackgroundTransparency=1,Image="rbxassetid://120997033468887",Position=UDim2.new(0.5,-16,0.5,-16),AnchorPoint=Vector2.new(0.5,0.5),ImageTransparency=1,}),}),an.NewRoundFrame(aw.UICorner,"Squircle",{Size=UDim2.new(1,0,1,0),ImageTransparency=1,ImageColor3=Color3.new(0,0,0),ZIndex=98,Active=false,},{ao("ImageLabel",{Size=UDim2.new(0,70,0,70),Image=an.Icon"expand"[1],ImageRectOffset=an.Icon"expand"[2].ImageRectPosition,ImageRectSize=an.Icon"expand"[2].ImageRectSize,BackgroundTransparency=1,Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0.5,0.5),ImageTransparency=1,}),}),an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})









aw.UIElements.SideBar=ao("ScrollingFrame",{
Size=UDim2.new(
1,
aw.ScrollBarEnabled and-3-(aw.UIPadding/2)or 0,
1,
not aw.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
ao("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
ao("UIPadding",{



PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
ao("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aw.Gap),
}),
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),

})

aw.UIElements.SideBarContainer=ao("Frame",{
Size=UDim2.new(
0,
aw.SideBarWidth,
1,
aw.User.Enabled and-aw.Topbar.Height-42-(aw.UIPadding*2)or-aw.Topbar.Height
),
Position=UDim2.new(0,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
Visible=true,
},{
ao("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not aw.HideSearchBar and-45-aw.UIPadding or-aw.UIPadding/2),
Position=UDim2.new(0,0,1,-aw.UIPadding/2),
AnchorPoint=Vector2.new(0,1),
}),
aw.UIElements.SideBar,
})

if aw.ScrollBarEnabled then
as(
aw.UIElements.SideBar,
aw.UIElements.SideBarContainer.Content,
aw,
3,
av.WindUI
)
end

aw.UIElements.MainBar=ao("Frame",{
Size=UDim2.new(1,-aw.UIElements.SideBarContainer.AbsoluteSize.X,1,-aw.Topbar.Height),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="PanelBackground",
ImageTransparency="PanelBackgroundTransparency",
},


ZIndex=3,
Name="Background",
Visible=not aw.HidePanelBackground,
}),
ao("UIPadding",{

PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
PaddingBottom=UDim.new(0,aw.UIPadding/2),
}),
})

local b=ao("ImageLabel",{
Image="rbxassetid://8992230677",
ThemeTag={
ImageColor3="WindowShadow",

},
ImageTransparency=1,
Size=UDim2.new(1,100,1,100),
Position=UDim2.new(0,-50,0,-50),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if af.TouchEnabled and not af.KeyboardEnabled then
aw.IsPC=false
elseif af.KeyboardEnabled then
aw.IsPC=true
else
aw.IsPC=nil
end







local c
if aw.User then local d=function()local

d=ak:GetUserThumbnailAsync(
aw.User.Anonymous and 1 or ak.LocalPlayer.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return d end


c=ao("TextButton",{
Size=UDim2.new(
0,
aw.UIElements.SideBarContainer.AbsoluteSize.X-(aw.UIPadding/2),
0,
42+aw.UIPadding
),
Position=UDim2.new(0,aw.UIPadding/2,1,-(aw.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=aw.User.Enabled or false,
},{
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ao("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
an.NewRoundFrame(aw.UICorner-(aw.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
ao("ImageLabel",{
Image=d(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
ao("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ao("TextLabel",{
Text=aw.User.Anonymous and"Anonymous"or ak.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
ao("TextLabel",{
Text=aw.User.Anonymous and"anonymous"or ak.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
ao("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,aw.UIPadding/2),
PaddingRight=UDim.new(0,aw.UIPadding/2),
}),
}),
})

function aw.User.Enable(e)
aw.User.Enabled=true
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height-42-(aw.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
c.Visible=true
end
function aw.User.Disable(e)
aw.User.Enabled=false
ap(
aw.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,aw.SideBarWidth,1,-aw.Topbar.Height)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
c.Visible=false
end
function aw.User.SetAnonymous(e,f)
if f~=false then
f=true
end
aw.User.Anonymous=f
c.UserIcon.ImageLabel.Image=d()
c.UserIcon.Frame.DisplayName.Text=f and"Anonymous"or ak.LocalPlayer.DisplayName
c.UserIcon.Frame.UserName.Text=f and"anonymous"or ak.LocalPlayer.Name
end

if aw.User.Enabled then
aw.User:Enable()
else
aw.User:Disable()
end

if aw.User.Callback then
an.AddSignal(c.MouseButton1Click,function()
aw.User.Callback()
end)
an.AddSignal(c.MouseEnter,function()
ap(c.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ap(c.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
an.AddSignal(c.InputEnded,function()
ap(c.UserIcon,0.04,{ImageTransparency=1}):Play()
ap(c.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local d,
e,

f,
g,

h=nil,nil,false,nil,typeof(aw.Background)=="string"and string.match(aw.Background,"^video:(.+)")or nil

local j,




k,l=typeof(aw.Background)=="string"and not h and string.match(aw.Background,"^https?://.+")or nil,typeof(aw.Background)=="string"
and not h
and string.match(aw.Background,"^rbxassetid://%d+")
or nil,function(

j)
if not j or typeof(j)~="string"then
return".png"
end
local k=j:match"^([^?#]+)"or j
local l=k:match"%.(%w+)$"
if l then
l=l:lower()
if l=="jpg"or l=="jpeg"or l=="png"or l=="webp"then
return"."..l
end
end
return".png"end




if typeof(aw.Background)=="string"and h then
f=true

if string.find(h,"http")then
local n=(aw.Folder or"Temp").."/assets/."..an.SanitizeFilename(h)..".webm"
if not isfile(n)then
local o,p=pcall(function()





local o=game.HttpGet and game:HttpGet(h)
or an.Request{
Url=h,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(n,o)
end)
if not o then
warn("[ WindUI.Window.Background ] Failed to download video: "..tostring(p))
end
end

local o,p=pcall(function()
return getcustomasset(n)
end)
if not o then
warn("[ WindUI.Window.Background ] Failed to load custom asset: "..tostring(p))
end
warn"[ WindUI.Window.Background ] VideoFrame may not work with custom video"
h=p
end

g=ao("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=h,
Looped=true,
Volume=0,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
g:Play()
elseif j then
local n=(aw.Folder or"Temp")
.."/assets/."
..an.SanitizeFilename(j)
..l(j)

if isfile and not isfile(n)then
local o,p=pcall(function()
local o=game.HttpGet and game:HttpGet(j)
or an.Request{
Url=j,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}.Body

writefile(n,o)
end)

if not o then
warn("[ Window.Background ] Failed to download image: "..tostring(p))
end
end

local o,p=pcall(function()
return getcustomasset(n)
end)

if not o then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(p))
end

g=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=p,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif k then
g=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=k,
ImageTransparency=0,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
elseif aw.Background then
g=ao("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(aw.Background)=="string"and aw.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
})
end

local n=an.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
ao("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(o)
return ao("TextLabel",{
Text=o,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=aw.UIElements.Main and aw.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="WindowTopbarAuthor",
},
Name="Author",
})
end

local o,
p

if aw.Author then
o=createAuthor(aw.Author)
end

local q=ao("TextLabel",{
Text=aw.Title,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="WindowTopbarTitle",
},
})

aw.UIElements.Main=ao("Frame",{
Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
Position=aw.Position,
BackgroundTransparency=1,
Parent=av.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,

},{
av.WindUI.UIScaleObj,
aw.AcrylicPaint and aw.AcrylicPaint.Frame or nil,
b,
an.NewRoundFrame(aw.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="WindowBackground",
},

},{
g,
n,
az,
}),




ay,
aA,
aB,
ao("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
ao("UICorner",{
CornerRadius=UDim.new(0,aw.UICorner),
}),
aw.UIElements.SideBarContainer,
aw.UIElements.MainBar,

c,

e,
ao("Frame",{
Size=UDim2.new(1,0,0,aw.Topbar.Height),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
d,






ao("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
ao("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
q,
o,
}),
ao("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
ao("CanvasGroup",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Center",
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
AutomaticSize="Y",
Visible=false,
},{



ao("ScrollingFrame",{
Name="Holder",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(1,0,1,0),


},{

ao("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,aw.UIPadding/2),
}),
}),
}),
ao("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0,0.5,0),
AnchorPoint=Vector2.new(aw.Topbar.ButtonsType=="Default"and 1 or 0,0.5),
Name="Right",
},{
ao("UIListLayout",{
Padding=UDim.new(0,aw.Topbar.ButtonsType=="Default"and 9 or 0),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
ao("UIPadding",{
PaddingTop=UDim.new(0,aw.UIPadding),
PaddingLeft=UDim.new(
0,
aw.Topbar.ButtonsType=="Default"and aw.UIPadding or aw.UIPadding-2
),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,aw.UIPadding),
}),
}),
}),
})

an.AddSignal(aw.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local r,
s=0,aw.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
/av.WindUI.UIScale

r=aw.UIElements.Main.Main.Topbar.Left.AbsoluteSize.X/av.WindUI.UIScale
if aw.Topbar.ButtonsType~="Default"then
r=r+s+aw.UIPadding-4
end

aw.UIElements.Main.Main.Topbar.Center.Position=
UDim2.new(0,r+(aw.UIPadding/av.WindUI.UIScale),0.5,0)
aw.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(
1,
-r
-(aw.UIPadding/av.WindUI.UIScale)
-(aw.Topbar.ButtonsType=="Default"and s+aw.UIPadding or 0),
1,
0
)
end)

if aw.Topbar.ButtonsType~="Default"then
an.AddSignal(aw.UIElements.Main.Main.Topbar.Right:GetPropertyChangedSignal"AbsoluteSize",function()
aw.UIElements.Main.Main.Topbar.Left.Position=UDim2.new(
0,
(aw.UIElements.Main.Main.Topbar.Right.AbsoluteSize.X/av.WindUI.UIScale)+aw.UIPadding-4,
0,
0
)
end)
end

function aw.CreateTopbarButton(r,s,t,u,v,w,x,y)
local z=an.Image(
t,
t,
0,
aw.Folder,
"WindowTopbarIcon",
aw.Topbar.ButtonsType=="Default"and true or false,
w,
"WindowTopbarButtonIcon"
)
z.Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,y or aw.TopBarButtonIconSize,0,y or aw.TopBarButtonIconSize)
or UDim2.new(0,0,0,0)
z.AnchorPoint=Vector2.new(0.5,0.5)
z.Position=UDim2.new(0.5,0,0.5,0)
z.ImageLabel.ImageTransparency=aw.Topbar.ButtonsType=="Default"and 0 or 1

if aw.Topbar.ButtonsType~="Default"then
z.ImageLabel.ImageColor3=an.GetTextColorForHSB(x)
end

local A=an.NewRoundFrame(
aw.Topbar.ButtonsType=="Default"and aw.UICorner-(aw.UIPadding/2)or 999,
"Squircle",
{
Size=aw.Topbar.ButtonsType=="Default"
and UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16)
or UDim2.new(0,14,0,14),
LayoutOrder=v or 999,


ZIndex=9999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ImageColor3=aw.Topbar.ButtonsType~="Default"and(x or Color3.fromHex"#ff3030")or nil,
ThemeTag=aw.Topbar.ButtonsType=="Default"and{
ImageColor3="Text",
}or nil,
ImageTransparency=aw.Topbar.ButtonsType=="Default"and 1 or 0,
},
{












z,
ao("UIScale",{
Scale=1,
}),
},
true
)

local B=ao("Frame",{
Size=aw.Topbar.ButtonsType~="Default"and UDim2.new(0,24,0,24)
or UDim2.new(0,aw.Topbar.Height-16,0,aw.Topbar.Height-16),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Right,
LayoutOrder=v or 999,
},{
A,
})



aw.TopBarButtons[100-v]={
Name=s,
Object=B,
}

an.AddSignal(A.MouseButton1Click,function()
if u then
u()
end
end)
an.AddSignal(A.MouseEnter,function()
if aw.Topbar.ButtonsType=="Default"then
ap(A,0.15,{ImageTransparency=0.93}):Play()


else

ap(
z.ImageLabel,
0.1,
{ImageTransparency=0},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(z,0.1,{
Size=UDim2.new(
0,
y or aw.TopBarButtonIconSize,
0,
y or aw.TopBarButtonIconSize
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end)

an.AddSignal(A.MouseButton1Down,function()
ap(A.UIScale,0.2,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)

an.AddSignal(A.MouseLeave,function()
if aw.Topbar.ButtonsType=="Default"then
ap(A,0.1,{ImageTransparency=1}):Play()


else

ap(
z.ImageLabel,
0.1,
{ImageTransparency=1},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ap(
z,
0.1,
{Size=UDim2.new(0,0,0,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

an.AddSignal(A.InputEnded,function()
ap(A.UIScale,0.2,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

return A
end

function aw.Topbar.Button(r,s







)
return aw:CreateTopbarButton(
s.Name,
s.Icon,
s.Callback,
s.LayoutOrder or 0,
s.IconThemed,
s.Color,
s.IconSize
)
end



local r=an.Drag(
aw.UIElements.Main,
{aw.UIElements.Main.Main.Topbar,n.Frame},
function(r,s)
if not aw.Closed then
if r and s==n.Frame then
ap(n,0.1,{ImageTransparency=0.35}):Play()
else
ap(n,0.2,{ImageTransparency=0.8}):Play()
end
aw.Position=aw.UIElements.Main.Position
aw.Dragging=r
end
end
)

if not f and aw.Background and typeof(aw.Background)=="table"then
local s=ao"UIGradient"
for t,u in next,aw.Background do
s[t]=u
end

aw.UIElements.BackgroundGradient=an.NewRoundFrame(aw.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=aw.UIElements.Main.Background,
ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},{
s,
})
end














aw.OpenButtonMain=a.load'A'.New(aw)

task.spawn(function()
if aw.Icon then
local s=ao("Frame",{
Size=UDim2.new(0,22,0,22),
BackgroundTransparency=1,
Parent=aw.UIElements.Main.Main.Topbar.Left,
})

p=an.Image(
aw.Icon,
aw.Title,
aw.IconRadius,
aw.Folder,
"Window",
true,
aw.IconThemed,
"WindowTopbarIcon"
)
p.Parent=s
p.Size=UDim2.new(0,aw.IconSize,0,aw.IconSize)
p.Position=UDim2.new(0.5,0,0.5,0)
p.AnchorPoint=Vector2.new(0.5,0.5)

aw.OpenButtonMain:SetIcon(aw.Icon)











else
aw.OpenButtonMain:SetIcon(aw.Icon)

end
end)

function aw.SetToggleKey(s,t)
aw.ToggleKey=t
end

function aw.SetTitle(s,t)
aw.Title=t
q.Text=t
end

function aw.SetAuthor(s,t)
aw.Author=t
if not o then
o=createAuthor(aw.Author)
end

o.Text=t
end

function aw.SetSize(s,t)
if typeof(t)=="UDim2"then
aw.Size=t

ap(aw.UIElements.Main,0.08,{Size=t},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function aw.SetBackgroundImage(s,t)
aw.UIElements.Main.Background.ImageLabel.Image=t
end
function aw.SetBackgroundImageTransparency(s,t)
if g and g:IsA"ImageLabel"then
g.ImageTransparency=math.floor(t*10+0.5)/10
end
aw.BackgroundImageTransparency=math.floor(t*10+0.5)/10
end

function aw.SetBackgroundTransparency(s,t)
local u=math.floor(tonumber(t)*10+0.5)/10
av.WindUI.TransparencyValue=u
aw:ToggleTransparency(u>0)
end

local s,
t
an.Icon"minimize"
an.Icon"maximize"

aw:CreateTopbarButton(
"Fullscreen",
aw.Topbar.ButtonsType=="Mac"and"rbxassetid://127426072704909"or"maximize",
function()
aw:ToggleFullscreen()
end,
(aw.Topbar.ButtonsType=="Default"and 998 or 999),
true,
Color3.fromHex"#60C762",
aw.Topbar.ButtonsType=="Mac"and 9 or nil
)local u=function(

u)
ap(aw.UIElements.Main,0.45,{
Size=not aw.IsFullscreen and t or UDim2.new(
0,
(av.WindUI.ScreenGui.AbsoluteSize.X-20)/av.WindUI.UIScale,
0,
(av.WindUI.ScreenGui.AbsoluteSize.Y-20-52)/av.WindUI.UIScale
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ap(
aw.UIElements.Main,
0.45,
{Position=not aw.IsFullscreen and s or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()end


function aw.ToggleFullscreen(v)
local w=aw.IsFullscreen

r:Set(w)

if not w then
s=aw.UIElements.Main.Position
t=aw.UIElements.Main.Size

aw.CanResize=false
else
if aw.Resizable then
aw.CanResize=true
end
end

aw.IsFullscreen=not w

u(true)
end

an.AddSignal(av.WindUI.ScreenGui:GetPropertyChangedSignal"AbsoluteSize",function()
if aw.IsFullscreen then
u()
end
end)

aw:CreateTopbarButton("Minimize","minus",function()
if aw.Close then
aw:Close()
end






















end,(aw.Topbar.ButtonsType=="Default"and 997 or 998),nil,Color3.fromHex"#F4C948")

function aw.OnOpen(v,w)
aw.OnOpenCallback=w
end
function aw.OnClose(v,w)
aw.OnCloseCallback=w
end
function aw.OnDestroy(v,w)
aw.OnDestroyCallback=w
end

if av.WindUI.UseAcrylic then
aw.AcrylicPaint.AddParent(aw.UIElements.Main)
end

function aw.SetIconSize(v,w)
local x
if typeof(w)=="number"then
x=UDim2.new(0,w,0,w)
aw.IconSize=w
elseif typeof(w)=="UDim2"then
x=w
aw.IconSize=w.X.Offset
end

if p then
p.Size=x
end
end

function aw.Open(v)
if aw.Destroyed then
return
end
task.spawn(function()
if aw.OnOpenCallback then
task.spawn(function()
an.SafeCallback(aw.OnOpenCallback)
end)
end

task.wait(0.06)
aw.Closed=false

aw.UIElements.Main.Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,100)

ap(aw.UIElements.Main,0.8,{

Size=aw.Size,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

aw.UIElements.Main.Background.ImageTransparency=1
ap(aw.UIElements.Main.Background,0.4,{

ImageTransparency=aw.Transparent and av.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if g then
if g:IsA"VideoFrame"then
g.Visible=true
else
ap(g,0.2,{
ImageTransparency=aw.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

if aw.OpenButtonMain and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(false)
end









ap(
b,
0.25,
{ImageTransparency=aw.ShadowTransparency},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()




ap(
n,
0.45,
{Size=UDim2.new(0,aw.DragFrameSize,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
r:Set(true)

if aw.Resizable then
ap(
az.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aw.CanResize=true
end

aw.CanDropdown=true
aw.UIElements.Main.Visible=true



aw.UIElements.Main:WaitForChild"Main".Visible=true

av.WindUI:ToggleAcrylic(true)

end)
end
function aw.Close(v)
if aw.Destroyed then
return
end

local w={}

if aw.OnCloseCallback then
task.spawn(function()
an.SafeCallback(aw.OnCloseCallback)
end)
end

av.WindUI:ToggleAcrylic(false)

if aw.UIElements.Main and aw.UIElements.Main:WaitForChild"Main"then
aw.UIElements.Main.Main.Visible=false
end

aw.CanDropdown=false
aw.Closed=true

ap(aw.UIElements.Main,0.9,{

Size=UDim2.new(aw.Size.X.Scale,aw.Size.X.Offset,0,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if aw.UIElements.BackgroundGradient then
ap(aw.UIElements.BackgroundGradient,0.2,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ap(aw.UIElements.Main.Background,0.3,{

ImageTransparency=1,
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()








if g then
if g:IsA"VideoFrame"then
g.Visible=false
else
ap(g,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ap(b,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()




ap(
n,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ap(
az.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
r:Set(false)
aw.CanResize=false

task.spawn(function()
task.wait(0.4)

if not aw.Closed then
return
end

aw.UIElements.Main.Visible=false

if aw.OpenButtonMain and not aw.Destroyed and not aw.IsPC and aw.IsOpenButtonEnabled then
aw.OpenButtonMain:Visible(true)
end
end)

function w.Destroy(x)
task.spawn(function()
if aw.OnDestroyCallback then
task.spawn(function()
an.SafeCallback(aw.OnDestroyCallback)
end)
end

if aw.AcrylicPaint and aw.AcrylicPaint.Model then
aw.AcrylicPaint.Model:Destroy()
end

aw.Destroyed=true

task.wait(0.4)

av.WindUI.ScreenGui:Destroy()
av.WindUI.NotificationGui:Destroy()
av.WindUI.DropdownGui:Destroy()
av.WindUI.TooltipGui:Destroy()

an.DisconnectAll()

return
end)
end

return w
end
function aw.Destroy(v)
return aw:Close():Destroy()
end
function aw.Toggle(v)
if aw.Closed then
aw:Open()
else
aw:Close()
end
end

function aw.ToggleTransparency(v,w)

aw.Transparent=w
av.WindUI.Transparent=w

aw.UIElements.Main.Background.ImageTransparency=w and av.WindUI.TransparencyValue or 0


end

function aw.LockAll(v)
for w,x in next,aw.AllElements do
if x.Lock then
x:Lock()
end
end
end
function aw.UnlockAll(v)
for w,x in next,aw.AllElements do
if x.Unlock then
x:Unlock()
end
end
end
function aw.GetLocked(v)
local w={}

for x,y in next,aw.AllElements do
if y.Locked then
table.insert(w,y)
end
end

return w
end
function aw.GetUnlocked(v)
local w={}

for x,y in next,aw.AllElements do
if y.Locked==false then
table.insert(w,y)
end
end

return w
end

function aw.GetUIScale(v,w)
return av.WindUI.UIScale
end

function aw.SetUIScale(v,w)
av.WindUI.UIScale=w
ap(av.WindUI.UIScaleObj,0.2,{Scale=w},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return aw
end

function aw.SetToTheCenter(v)
ap(
aw.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return aw
end

function aw.SetCurrentConfig(v,w)
aw.CurrentConfig=w
end

do
local v,
w,
x=40,al.ViewportSize,Vector2.new(aw.Size.X.Offset,aw.Size.Y.Offset)

if not aw.IsFullscreen and aw.AutoScale then
local y,
z=w.X-(v*2),w.Y-(v*2)

local A,
B=y/x.X,z/x.Y

local C,

D,
E=math.min(A,B),0.3,1.0

local F,

G,
H=math.clamp(C,D,E),aw:GetUIScale()or 1,0.05

if math.abs(F-G)>H then
aw:SetUIScale(F)
end
end
end

if aw.OpenButtonMain and aw.OpenButtonMain.Button then
an.AddSignal(aw.OpenButtonMain.Button.TextButton.MouseButton1Click,function()


if aw.OpenButtonMain.WasDragged and aw.OpenButtonMain:WasDragged()then
return
end
aw:Open()
end)
end

an.AddSignal(af.InputBegan,function(v,w)
if w then
return
end

if aw.ToggleKey then
if v.KeyCode==aw.ToggleKey then
aw:Toggle()
end
end
end)

task.spawn(function()

aw:Open()
end)

function aw.EditOpenButton(v,w)
return aw.OpenButtonMain:Edit(w)
end

if aw.OpenButton and typeof(aw.OpenButton)=="table"then
aw:EditOpenButton(aw.OpenButton)
end

local v,
w=a.load'aa',a.load'ab'
local x=v.Init(aw,av.WindUI,av.WindUI.TooltipGui)
x:OnChange(function(y)
aw.CurrentTab=y
end)

aw.TabModule=x

function aw.Tab(y,z)
z.Parent=aw.UIElements.SideBar.Frame
return x.New(z,av.WindUI.UIScale)
end

function aw.SelectTab(y,z)
x:SelectTab(z)
end

function aw.Section(y,z)
return w.New(
z,
aw.UIElements.SideBar.Frame,
aw.Folder,
av.WindUI.UIScale,
aw
)
end

function aw.IsResizable(y,z)
aw.Resizable=z
aw.CanResize=z
end

function aw.SetPanelBackground(y,z)
if typeof(z)=="boolean"then
aw.HidePanelBackground=z

aw.UIElements.MainBar.Background.Visible=z

if x then
for A,B in next,x.Containers do
B.ScrollingFrame.UIPadding.PaddingTop=UDim.new(0,aw.HidePanelBackground and 20 or 10)
B.ScrollingFrame.UIPadding.PaddingLeft=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
B.ScrollingFrame.UIPadding.PaddingRight=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
B.ScrollingFrame.UIPadding.PaddingBottom=
UDim.new(0,aw.HidePanelBackground and 20 or 10)
end
end
end
end

function aw.Divider(y)
local z=ao("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local A=ao("Frame",{
Parent=aw.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
z,
})

return A
end

local y=a.load'o'
function aw.Dialog(z,A)
local B,







C={Title=A.Title or"Dialog",Width=A.Width or 320,Content=A.Content,Buttons=A.Buttons or{},TextPadding=14,},y.Create(false,"Dialog",aw,av.WindUI,aw.UIElements.Main.Main)

C.UIElements.Main.Size=UDim2.new(0,B.Width,0,0)

local D=ao("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=C.UIElements.Main,
},{
ao("UIListLayout",{
FillDirection="Vertical",

Padding=UDim.new(0,C.UIPadding),
}),
})

local E,

















F=ao("Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize="Y",BackgroundTransparency=1,Parent=D,},{ao("UIListLayout",{FillDirection="Horizontal",Padding=UDim.new(0,C.UIPadding),VerticalAlignment="Center",}),ao("UIPadding",{PaddingTop=UDim.new(0,B.TextPadding/2),PaddingLeft=UDim.new(0,B.TextPadding/2),PaddingRight=UDim.new(0,B.TextPadding/2),}),}),nil
if A.Icon then
F=an.Image(
A.Icon,
B.Title..":"..A.Icon,
0,
aw,
"Dialog",
true,
A.IconThemed
)
F.Size=UDim2.new(0,22,0,22)
F.Parent=E
end

C.UIElements.UIListLayout=ao("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
VerticalFlex="SpaceBetween",
Parent=C.UIElements.Main,
})

ao("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=C.UIElements.Main,
})

C.UIElements.Title=ao("TextLabel",{
Text=B.Title,
TextSize=20,
FontFace=Font.new(an.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,F and-26-C.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=E,
})
if B.Content then
ao("TextLabel",{
Text=B.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(an.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=D,
},{
ao("UIPadding",{
PaddingLeft=UDim.new(0,B.TextPadding/2),
PaddingRight=UDim.new(0,B.TextPadding/2),
PaddingBottom=UDim.new(0,B.TextPadding/2),
}),
})
end

local G=ao("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Center",
HorizontalFlex="Fill",
})

local H,















I=ao("Frame",{Size=UDim2.new(1,0,0,36),AutomaticSize="None",BackgroundTransparency=1,Parent=C.UIElements.Main,LayoutOrder=4,},{G,}),{}

for J,K in next,B.Buttons do
local L=
ar(K.Title,K.Icon,K.Callback,K.Variant,H,C,true)
table.insert(I,L)
L.Size=UDim2.new(1,0,1,0)
end





















































C:Open()

return C
end

local z=false

aw:CreateTopbarButton("Close","x",function()
if not z then
if not aw.IgnoreAlerts then
z=true

aw:Dialog{

Title="关闭窗口",
Content="确定要关闭此窗口吗?关闭后无法再次打开。",
Buttons={
{
Title="取消",

Callback=function()
z=false
end,
Variant="Secondary",
},
{
Title="关闭窗口",

Callback=function()
z=false
aw:Destroy()
end,
Variant="Primary",
},
},
}
else
aw:Destroy()
end
end
end,(aw.Topbar.ButtonsType=="Default"and 999 or 997),nil,Color3.fromHex"#F4695F")

function aw.Tag(A,B)
if aw.UIElements.Main.Main.Topbar.Center.Visible==false then
aw.UIElements.Main.Main.Topbar.Center.Visible=true
end
B.Window=aw
return at:New(B,aw.UIElements.Main.Main.Topbar.Center.Holder)
end

local A=av.WindUI.GenerateGUID()local B=function(

B)
if aw.CanResize then
isResizing=true
aA.Active=true
initialSize=aw.UIElements.Main.Size
initialInputPosition=B.Position


ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

an.AddSignal(B.Changed,function()
if B.UserInputState==Enum.UserInputState.End then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=A then
return
end

av.WindUI.CurrentInput=nil

isResizing=false
aA.Active=false


ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end end


an.AddSignal(az.InputBegan,function(C)
if
C.UserInputType==Enum.UserInputType.MouseButton1
or C.UserInputType==Enum.UserInputType.Touch
then
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=A then
return
end
av.WindUI.CurrentInput=A

if aw.CanResize then
B(C)
end
end
end)

an.AddSignal(af.InputChanged,function(C)
if
C.UserInputType==Enum.UserInputType.MouseMovement
or C.UserInputType==Enum.UserInputType.Touch
then
if isResizing and aw.CanResize then
local D=C.Position-initialInputPosition
local E=UDim2.new(0,initialSize.X.Offset+D.X*2,0,initialSize.Y.Offset+D.Y*2)

E=UDim2.new(
E.X.Scale,
math.clamp(E.X.Offset,aw.MinSize.X,aw.MaxSize.X),
E.Y.Scale,
math.clamp(E.Y.Offset,aw.MinSize.Y,aw.MaxSize.Y)
)

ap(aw.UIElements.Main,0.08,{
Size=E,
},Enum.EasingStyle.Quad,Enum.EasingDirection.Out):Play()

aw.Size=E
end
end
end)

an.AddSignal(az.MouseEnter,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=A then
return
end
if not isResizing then
ap(az.ImageLabel,0.1,{ImageTransparency=0.35}):Play()
end
end)
an.AddSignal(az.MouseLeave,function()
if av.WindUI.CurrentInput and av.WindUI.CurrentInput~=A then
return
end
if not isResizing then
ap(az.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)



local C,
D,
E,
F=0,0.4,nil,0

function onDoubleClick()
aw:SetToTheCenter()
end

an.AddSignal(n.Frame.MouseButton1Up,function()
local G,
H=tick(),aw.Position

F=F+1

if F==1 then
C=G
E=H

task.spawn(function()
task.wait(D)
if F==1 then
F=0
E=nil
end
end)
elseif F==2 then
if G-C<=D and H==E then
onDoubleClick()
end

F=0
E=nil
C=0
else
F=1
C=G
E=H
end
end)



if not aw.HideSearchBar then
local G,
H,





















I=a.load'ad',false,aq("Search","search",aw.UIElements.SideBarContainer,true)
I.Size=UDim2.new(1,-aw.UIPadding/2,0,39)
I.Position=UDim2.new(0,aw.UIPadding/2,0,0)

an.AddSignal(I.MouseButton1Click,function()
if H then
return
end

G.new(aw.TabModule,aw.UIElements.Main,function()

H=false
if aw.Resizable then
aw.CanResize=true
end

ap(aB,0.1,{ImageTransparency=1}):Play()
aB.Active=false
end)
ap(aB,0.1,{ImageTransparency=0.65}):Play()
aB.Active=true

H=true
aw.CanResize=false
end)
end



function aw.DisableTopbarButtons(G,H)
for I,J in next,H do
for K,L in next,aw.TopBarButtons do
if L.Name==J then
L.Object.Visible=false
end
end
end
end



























return aw
end end end

local aa,



























af={Window=nil,Theme=nil,Creator=a.load'd',LocalizationModule=a.load'e',NotificationModule=a.load'f',Themes=nil,Transparent=false,TransparencyValue=0.15,UIScale=1,ConfigManager=nil,Version="0.0.0",Services=a.load'k',OnThemeChangeFunction=nil,cloneref=nil,UIScaleObj=nil,CreateWindow=nil,CurrentInput=nil,},(cloneref or clonereference or function(aa)
return aa
end)

aa.cloneref=af

local ai,
ak,
al,
am,
an=af(game:GetService"HttpService"),af(game:GetService"Players"),af(game:GetService"CoreGui"),af(game:GetService"RunService"),af(game:GetService"UserInputService")

function aa.GenerateGUID()
return ai:GenerateGUID(false)
end

local ao=aa.GenerateGUID()

an.InputBegan:Connect(function(ap,aq)




task.defer(function()
if
ap.UserInputType==Enum.UserInputType.MouseButton1
or ap.UserInputType==Enum.UserInputType.Touch
then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=ao


end
end)
end)
an.InputEnded:Connect(function(ap,aq)
if ap.UserInputType==Enum.UserInputType.MouseButton1 or ap.UserInputType==Enum.UserInputType.Touch then
if aa.CurrentInput and aa.CurrentInput~=ao then
return
end

aa.CurrentInput=nil
end
end)

local ap,

aq=ak.LocalPlayer or nil,ai:JSONDecode(a.load'l')
if aq then
aa.Version=aq.version
end

local ar,

as=a.load'p',aa.Creator

local at,




au,

av,

aw=as.New,a.load't',protectgui or(syn and syn.protect_gui)or function()end,gethui and gethui()or(al or ap:WaitForChild"PlayerGui")

local ax=at("UIScale",{
Scale=aa.UIScale,
})

aa.UIScaleObj=ax

aa.ScreenGui=at("ScreenGui",{
Name="WindUI",
Parent=aw,
IgnoreGuiInset=true,
ScreenInsets="None",
DisplayOrder=-99999,
},{

at("Folder",{
Name="Window",
}),






at("Folder",{
Name="KeySystem",
}),
at("Folder",{
Name="Popups",
}),
at("Folder",{
Name="ToolTips",
}),
})

aa.NotificationGui=at("ScreenGui",{
Name="WindUI/Notifications",
Parent=aw,
IgnoreGuiInset=true,
})
aa.DropdownGui=at("ScreenGui",{
Name="WindUI/Dropdowns",
Parent=aw,
IgnoreGuiInset=true,
})
aa.TooltipGui=at("ScreenGui",{
Name="WindUI/Tooltips",
Parent=aw,
IgnoreGuiInset=true,
})
av(aa.ScreenGui)
av(aa.NotificationGui)
av(aa.DropdownGui)
av(aa.TooltipGui)

as.Init(aa)

function aa.SetParent(ay,az)
if aa.ScreenGui then
aa.ScreenGui.Parent=az
end
if aa.NotificationGui then
aa.NotificationGui.Parent=az
end
if aa.DropdownGui then
aa.DropdownGui.Parent=az
end
if aa.TooltipGui then
aa.TooltipGui.Parent=az
end
end
math.clamp(aa.TransparencyValue,0,1)

local ay=aa.NotificationModule.Init(aa.NotificationGui)

function aa.Notify(az,aA)
aA.Holder=ay.Frame
aA.Window=aa.Window

return aa.NotificationModule.New(aA)
end

function aa.SetNotificationLower(az,aA)
ay.SetLower(aA)
end

function aa.SetFont(az,aA)
as.UpdateFont(aA)
end

function aa.OnThemeChange(az,aA)
aa.OnThemeChangeFunction=aA
end

function aa.AddTheme(az,aA)
aa.Themes[aA.Name]=aA
return aA
end

function aa.SetTheme(az,aA)
if aa.Themes[aA]then
aa.Theme=aa.Themes[aA]
as.SetTheme(aa.Themes[aA])

if aa.OnThemeChangeFunction then
aa.OnThemeChangeFunction(aA)
end

return aa.Themes[aA]
end
return nil
end

function aa.GetThemes(az)
return aa.Themes
end
function aa.GetCurrentTheme(az)
return aa.Theme.Name
end
function aa.GetTransparency(az)
return aa.Transparent or false
end
function aa.GetWindowSize(az)
return aa.Window.UIElements.Main.Size
end
function aa.Localization(az,aA)
return aa.LocalizationModule:New(aA,as)
end

function aa.SetLanguage(az,aA)
if as.Localization then
return as.SetLanguage(aA)
end
return false
end

function aa.ToggleAcrylic(az,aA)
if aa.Window and aa.Window.AcrylicPaint and aa.Window.AcrylicPaint.Model then
aa.Window.Acrylic=aA
aa.Window.AcrylicPaint.Model.Transparency=aA and 0.98 or 1
if aA then
au.Enable()
else
au.Disable()
end
end
end

function aa.Gradient(az,aA,aB)
local b,
c={},{}

for d,e in next,aA do
local f=tonumber(d)
if f then
f=math.clamp(f/100,0,1)

local g=e.Color
if typeof(g)=="string"and string.sub(g,1,1)=="#"then
g=Color3.fromHex(g)
end

local h=e.Transparency or 0

table.insert(b,ColorSequenceKeypoint.new(f,g))
table.insert(c,NumberSequenceKeypoint.new(f,h))
end
end

table.sort(b,function(d,e)
return d.Time<e.Time
end)
table.sort(c,function(d,e)
return d.Time<e.Time
end)

if#b<2 then
table.insert(b,ColorSequenceKeypoint.new(1,b[1].Value))
table.insert(c,NumberSequenceKeypoint.new(1,c[1].Value))
end

local d={
Color=ColorSequence.new(b),
Transparency=NumberSequence.new(c),
}

if aB then
for e,f in pairs(aB)do
d[e]=f
end
end

return d
end

function aa.Popup(az,aA)
aA.WindUI=aa
return a.load'u'.new(aA,aa.ScreenGui.Popups)
end

aa.Themes=a.load'v'(aa,as)

as.Themes=aa.Themes

aa:SetTheme"Dark"
aa:SetLanguage(as.Language)

function aa.CreateWindow(az,aA)
local aB=a.load'ae'

if not am:IsStudio()and writefile then
if not isfolder"WindUI"then
makefolder"WindUI"
end
if aA.Folder then
makefolder(aA.Folder)
else
makefolder(aA.Title)
end
end

aA.WindUI=aa
aA.Window=aa.Window
aA.Parent=aa.ScreenGui.Window

if aa.Window then
warn"You cannot create more than one window"
return
end

local b,

c=true,aa.Themes[aA.Theme or"Dark"]


as.SetTheme(c)

local d=gethwid or function()
return ak.LocalPlayer.UserId
end

local e=d()

if aA.KeySystem then
b=false local f, 







g=function()ar.new(aA,e,function(f)b=f end)end, (aA.Folder or"Temp").."/"..e..".key"

if aA.KeySystem.KeyValidator then
if aA.KeySystem.SaveKey and isfile(g)then
local h=readfile(g)
local j=aA.KeySystem.KeyValidator(h)

if j then
b=true
else
f()
end
else
f()
end
elseif not aA.KeySystem.API then
if aA.KeySystem.SaveKey and isfile(g)then
local h=readfile(g)
local j=(type(aA.KeySystem.Key)=="table")and table.find(aA.KeySystem.Key,h)
or tostring(aA.KeySystem.Key)==tostring(h)

if j then
b=true
else
f()
end
else
f()
end
else
if isfile(g)then
local h,
j=readfile(g),false

for k,l in next,aA.KeySystem.API do
local n=aa.Services[l.Type]
if n then
local o={}
for p,q in next,n.Args do
table.insert(o,l[q])
end

local p=n.New(table.unpack(o))
local q=p.Verify(h)
if q then
j=true
break
end
end
end

b=j
if not j then
f()
end
else
f()
end
end

repeat
task.wait()
until b
end

local f=aB(aA)

aa.Transparent=aA.Transparent
aa.Window=f

if aA.Acrylic then
au.init()
end













return f
end

return aa