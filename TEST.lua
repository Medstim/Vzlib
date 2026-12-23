local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local Players = game:GetService("Players")

-- globals
local setClipboard = setclipboard or toclipboard or writeclipboard or write_clipboard
	or (syn and syn.write_clipboard) or (Clipboard and Clipboard.set)
local httpRequest = (syn and syn.request) or (http and http.request) or http_request or request

----------------------------------------------------------------------
-- Theme Definitions
----------------------------------------------------------------------

local DefaultTheme = {
	Background = Color3.fromRGB(14, 14, 16),
	Secondary = Color3.fromRGB(20, 20, 23),
	Header = Color3.fromRGB(22, 22, 26),

	BackgroundTransparency = 0.25,
	HeaderTransparency = 0.05,
	SidebarTransparency = 0.2,

	Element = Color3.fromRGB(30, 30, 35),
	ElementHover = Color3.fromRGB(40, 40, 47),
	ElementPressed = Color3.fromRGB(50, 50, 59),

	Off = Color3.fromRGB(52, 52, 60),
	Knob = Color3.fromRGB(255, 255, 255),

	Stroke = Color3.fromRGB(72, 72, 82),
	StrokeDim = Color3.fromRGB(42, 42, 48),

	Text = Color3.fromRGB(240, 240, 245),
	SubText = Color3.fromRGB(128, 142, 172),

	Accent = Color3.fromRGB(50, 125, 255),
	Success = Color3.fromRGB(80, 210, 130),
	Warning = Color3.fromRGB(255, 190, 70),
	WarningBg = Color3.fromRGB(42, 35, 20),
	Error = Color3.fromRGB(255, 95, 95),
}

local function cloneTheme(source)
	local theme = {}
	for key, value in pairs(source) do
		theme[key] = value
	end
	return theme
end

local function sanitizeTheme(input)
	local clean = {}
	if type(input) ~= "table" then return clean end
	for key, value in pairs(input) do
		local default = DefaultTheme[key]
		if default == nil then
			warn(("[VaehzUI] Unknown theme key '%s' ignored"):format(tostring(key)))
		elseif typeof(value) ~= typeof(default) then
			warn(("[VaehzUI] Theme key '%s' must be a %s (got %s)"):format(tostring(key), typeof(default), typeof(value)))
		else
			clean[key] = value
		end
	end
	return clean
end

local function applyTheme(base, overrides)
	local theme = cloneTheme(base)
	for key, value in pairs(sanitizeTheme(overrides)) do
		theme[key] = value
	end
	return theme
end

-- Built-in presets
local Themes = {
	Dark = cloneTheme(DefaultTheme),

	Light = applyTheme(DefaultTheme, {
		Background = Color3.fromRGB(243, 244, 248),
		Secondary = Color3.fromRGB(233, 236, 242),
		Header = Color3.fromRGB(250, 251, 253),

		Element = Color3.fromRGB(255, 255, 255),
		ElementHover = Color3.fromRGB(237, 240, 247),
		ElementPressed = Color3.fromRGB(224, 229, 240),

		Off = Color3.fromRGB(196, 202, 214),
		Knob = Color3.fromRGB(255, 255, 255),

		Stroke = Color3.fromRGB(176, 184, 204),
		StrokeDim = Color3.fromRGB(212, 217, 230),

		Text = Color3.fromRGB(24, 28, 38),
		SubText = Color3.fromRGB(92, 100, 122),

		Accent = Color3.fromRGB(37, 99, 235),
		Success = Color3.fromRGB(22, 150, 85),
		Warning = Color3.fromRGB(200, 120, 0),
		WarningBg = Color3.fromRGB(255, 243, 214),
		Error = Color3.fromRGB(214, 48, 60),
	}),

	Glass = applyTheme(DefaultTheme, {
		Background = Color3.fromRGB(12, 22, 38),
		Secondary = Color3.fromRGB(14, 26, 43),
		Header = Color3.fromRGB(13, 36, 60),

		BackgroundTransparency = 0.3,
		HeaderTransparency = 0.2,
		SidebarTransparency = 0.3,		

		Element = Color3.fromRGB(22, 42, 68),
		ElementHover = Color3.fromRGB(32, 58, 92),
		ElementPressed = Color3.fromRGB(42, 74, 114),

		Off = Color3.fromRGB(34, 54, 82),
		Knob = Color3.fromRGB(255, 255, 255),

		Stroke = Color3.fromRGB(78, 138, 198),
		StrokeDim = Color3.fromRGB(38, 72, 108),

		Text = Color3.fromRGB(220, 240, 255),
		SubText = Color3.fromRGB(128, 168, 204),

		Accent = Color3.fromRGB(0, 190, 255),
		Success = Color3.fromRGB(60, 225, 150),
		Warning = Color3.fromRGB(255, 196, 90),
		WarningBg = Color3.fromRGB(38, 36, 26),
		Error = Color3.fromRGB(255, 84, 104),
	}),

	Midnight = applyTheme(DefaultTheme, {
		Background = Color3.fromRGB(8, 8, 22),
		Secondary = Color3.fromRGB(16, 15, 40),
		Header = Color3.fromRGB(30, 25, 76),

		Element = Color3.fromRGB(26, 22, 60),
		ElementHover = Color3.fromRGB(38, 32, 84),
		ElementPressed = Color3.fromRGB(50, 42, 104),

		Off = Color3.fromRGB(48, 42, 92),
		Knob = Color3.fromRGB(255, 255, 255),

		Stroke = Color3.fromRGB(132, 122, 224),
		StrokeDim = Color3.fromRGB(54, 48, 106),

		Text = Color3.fromRGB(214, 210, 255),
		SubText = Color3.fromRGB(150, 142, 220),

		Accent = Color3.fromRGB(140, 120, 255),
		Success = Color3.fromRGB(90, 210, 150),
		Warning = Color3.fromRGB(255, 190, 80),
		WarningBg = Color3.fromRGB(42, 34, 28),
		Error = Color3.fromRGB(255, 100, 115),
	}),

	Rose = applyTheme(DefaultTheme, {
		Background = Color3.fromRGB(21, 10, 15),
		Secondary = Color3.fromRGB(36, 17, 26),
		Header = Color3.fromRGB(66, 22, 43),

		Element = Color3.fromRGB(48, 23, 35),
		ElementHover = Color3.fromRGB(62, 30, 45),
		ElementPressed = Color3.fromRGB(76, 38, 55),

		Off = Color3.fromRGB(80, 46, 62),
		Knob = Color3.fromRGB(255, 255, 255),

		Stroke = Color3.fromRGB(205, 118, 148),
		StrokeDim = Color3.fromRGB(90, 48, 65),

		Text = Color3.fromRGB(255, 228, 238),
		SubText = Color3.fromRGB(206, 150, 172),

		Accent = Color3.fromRGB(255, 110, 155),
		Success = Color3.fromRGB(110, 215, 150),
		Warning = Color3.fromRGB(255, 196, 100),
		WarningBg = Color3.fromRGB(46, 32, 22),
		Error = Color3.fromRGB(255, 100, 90),
	}),
}

-- Extra presets are generated from four seed colors
local function deriveTheme(bg, surface, text, accent)
	return applyTheme(DefaultTheme, {
		Background = bg, Secondary = surface, Header = surface,
		Element = surface:Lerp(text, 0.05), ElementHover = surface:Lerp(text, 0.1),
		ElementPressed = surface:Lerp(text, 0.15), Off = surface:Lerp(text, 0.18),
		Stroke = surface:Lerp(text, 0.3), StrokeDim = surface:Lerp(text, 0.12),
		Text = text, SubText = text:Lerp(surface, 0.35), Accent = accent,
		WarningBg = bg:Lerp(DefaultTheme.Warning, 0.14),
	})
end

local rgb = Color3.fromRGB
Themes.Amoled = deriveTheme(rgb(0, 0, 0), rgb(10, 10, 10), rgb(245, 245, 245), rgb(100, 160, 255))
Themes.Forest = deriveTheme(rgb(10, 18, 13), rgb(18, 31, 23), rgb(220, 242, 228), rgb(80, 200, 120))
Themes.Ember = deriveTheme(rgb(20, 13, 9), rgb(34, 22, 15), rgb(255, 234, 218), rgb(255, 130, 60))
Themes.Mocha = deriveTheme(rgb(30, 30, 46), rgb(40, 40, 60), rgb(205, 214, 244), rgb(203, 166, 247))

Themes.Christmas = applyTheme(deriveTheme(rgb(9, 28, 20), rgb(16, 44, 31), rgb(248, 244, 232), rgb(214, 48, 58)), {
	Header = rgb(120, 24, 34), -- holly red top bar
	Stroke = rgb(212, 175, 85), -- gold trim
})

-- Name of the preset matching these colors (Accent is ignored), or nil
local function matchTheme(colors)
	for name, preset in pairs(Themes) do
		local same = true
		for key, value in pairs(preset) do
			if key ~= "Accent" and colors[key] ~= value then
				same = false
				break
			end
		end
		if same then return name end
	end
	return nil
end

local function encodeTheme(colors)
	local name = matchTheme(colors)
	if name then return { theme = name, accent = colors.Accent:ToHex() } end
	local hex = {}
	for key, value in pairs(colors) do
		hex[key] = typeof(value) == "Color3" and value:ToHex() or value
	end
	return { colors = hex }
end

local function decodeTheme(data)
	if type(data) ~= "table" then return nil end
	local function color(hex)
		local ok, result = pcall(Color3.fromHex, hex)
		return ok and result or nil
	end
	local patch = {}
	if type(data.theme) == "string" and Themes[data.theme] then
		patch = cloneTheme(Themes[data.theme])
		patch.Accent = color(data.accent) or patch.Accent
	elseif type(data.colors) == "table" then
		for key, hex in pairs(data.colors) do
			local default = DefaultTheme[key]
			if typeof(default) == "Color3" then
				patch[key] = color(hex)
			elseif default ~= nil and type(hex) == "number" then
				patch[key] = math.clamp(hex, 0, 1)
			end
		end
	end
	return next(patch) and patch or nil
end

local function resolveThemeInput(input)
	if type(input) == "string" then
		local preset = Themes[input]
		if not preset then
			warn(("[VaehzUI] Unknown theme '%s'"):format(input))
			return nil
		end
		return cloneTheme(preset)
	elseif type(input) == "table" then
		return sanitizeTheme(input)
	end
	warn("[VaehzUI] SetTheme expects a theme name or a table of colors")
	return nil
end

-- Scopes Engine --------------------------------------------------------
local THEME_TI = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local REF_MT = {}

local function isRef(v)
	return type(v) == "table" and getmetatable(v) == REF_MT
end

local function resolveValue(v)
	if isRef(v) then return v.scope.colors[v.key] end
	return v
end

local Scope = {}
Scope.__index = Scope

local function newScope(base)
	local scope = setmetatable({
		colors = cloneTheme(base),
		bindings = {},
		listeners = {},
		_nextId = 0,
	}, Scope)

	scope.refs = setmetatable({}, {
		__index = function(refs, key)
			if DefaultTheme[key] == nil then
				warn(("[VaehzUI] Unknown theme key '%s'"):format(tostring(key)))
				return nil
			end
			local ref = setmetatable({ scope = scope, key = key }, REF_MT)
			rawset(refs, key, ref)
			return ref
		end,
	})
	return scope
end

local function evalBinding(scope, binding)
	if type(binding) == "function" then return binding(scope.colors) end
	return scope.colors[binding]
end

function Scope:Bind(inst, prop, binding)
	local props = self.bindings[inst]
	if not props then
		props = {}
		self.bindings[inst] = props
		inst.Destroying:Connect(function() self.bindings[inst] = nil end)
	end
	props[prop] = binding
	inst[prop] = evalBinding(self, binding)
end

function Scope:Update(inst, prop, info)
	local binding = self.bindings[inst] and self.bindings[inst][prop]
	if binding == nil then return end
	local target = evalBinding(self, binding)
	if target == nil then return end
	if info then
		TweenService:Create(inst, info, { [prop] = target }):Play()
	else
		inst[prop] = target
	end
end

function Scope:Refresh(animate)
	for inst, props in pairs(self.bindings) do
		if inst.Parent == nil then
			self.bindings[inst] = nil
		else
			for prop in pairs(props) do
				local ok, err = pcall(self.Update, self, inst, prop, animate and THEME_TI or nil)
				if not ok then
					warn(("[VaehzUI] theme refresh failed: %s.%s (%s)"):format(inst:GetFullName(), prop, tostring(err)))
				end
			end
		end
	end
	for _, fn in pairs(self.listeners) do task.spawn(fn, self.colors) end
end

function Scope:Apply(patch, animate, force)
	local changed = force == true
	for key, value in pairs(patch) do
		if self.colors[key] ~= value then
			self.colors[key] = value
			changed = true
		end
	end
	if changed then self:Refresh(animate) end
	return changed
end

function Scope:Connect(fn)
	self._nextId += 1
	local id = self._nextId
	self.listeners[id] = fn
	return function() self.listeners[id] = nil end
end

local GlobalScope = newScope(DefaultTheme)

local BUILDER_ICONS = "rbxasset://LuaPackages/Packages/_Index/BuilderIcons/BuilderIcons/BuilderIcons.json"
local FONT_TITLE = Font.new("rbxasset://fonts/families/Jura.json", Enum.FontWeight.Bold)
local FONT_MAIN  = Font.new("rbxasset://fonts/families/Jura.json", Enum.FontWeight.Medium)

local TI    = TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local TI_S  = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
local STROKE_T = 0.65

----------------------------------------------------------------------
-- Helpers
----------------------------------------------------------------------
local function create(class, props, children)
	local inst = Instance.new(class)
	for k, v in props do
		if k ~= "Parent" then
			if isRef(v) then
				v.scope:Bind(inst, k, v.key)
			else
				inst[k] = v
			end
		end
	end
	if children then
		for _, c in children do c.Parent = inst end
	end
	if props.Parent then inst.Parent = props.Parent end
	return inst
end

local function corner(parent, r)
	return create("UICorner", { CornerRadius = UDim.new(0, r or 6), Parent = parent })
end

local function stroke(parent, color, trans, thick)
	color = color or GlobalScope.refs.Stroke
	local inst = create("UIStroke", {
		Transparency = trans or STROKE_T,
		Thickness = thick or 1,
		ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
		Parent = parent,
	})
	
	-- Bind color if it's a theme reference
	if isRef(color) then
		color.scope:Bind(inst, "Color", color.key)
	else
		inst.Color = color
	end
	
	return inst
end

local function addShadow(parent, blur, trans)
	local ok, shadow = pcall(function()
		return create("UIShadow", {
			BlurRadius = UDim.new(0, blur or 16),
			Transparency = trans or 0.5,
			Parent = parent,
		})
	end)
	return ok and shadow or nil
end

local function tween(obj, info, props)
	local resolved = {}
	for k, v in props do resolved[k] = resolveValue(v) end
	local t = TweenService:Create(obj, info or TI, resolved)
	t:Play()
	return t
end

local function hoverable(scope, trigger, inst, prop, normal, hover)
	local hovered = false
	scope:Bind(inst, prop, function(c) return hovered and c[hover] or c[normal] end)
	trigger.MouseEnter:Connect(function() hovered = true;  scope:Update(inst, prop, TI) end)
	trigger.MouseLeave:Connect(function() hovered = false; scope:Update(inst, prop, TI) end)
end

-- Lucide icons (https://lucide.dev/icons), from notpoiu/lucide-roblox-direct.
-- Needs getcustomasset; Roblox's built-in icons are used if it can't load.
local Lucide
pcall(function()
	Lucide = loadstring(game:HttpGet("https://raw.githubusercontent.com/notpoiu/lucide-roblox-direct/refs/heads/main/source.lua"))()
end)

-- Roblox icon names that are called something else in Lucide
local LUCIDE_NAMES = {
	["gear"] = "settings",
	["triangle-exclamation"] = "triangle-alert",
	["chevron-small-down"] = "chevron-down",
	["floppy-disk"] = "save",
}

local function icon(name, size, filled, color)
	local label = create("TextLabel", {
		BackgroundTransparency = 1,
		Text = name or "",
		FontFace = Font.new(BUILDER_ICONS, filled and Enum.FontWeight.Bold or Enum.FontWeight.Regular),
		TextColor3 = color or GlobalScope.refs.Text,
		TextScaled = true,
		Size = UDim2.fromOffset(size or 18, size or 18),
	})
	if Lucide and Lucide.GetFontAsset and name then
		pcall(function()
			local asset = Lucide.GetFontAsset(LUCIDE_NAMES[name] or name)
			if asset then
				label.FontFace = asset.FontFace
				label.Text = asset.Text
			end
		end)
	end
	return label
end

local function runCleanups(list)
	for i = #list, 1, -1 do
		local item = list[i]
		list[i] = nil
		if type(item) == "function" then
			pcall(item)
		elseif typeof(item) == "RBXScriptConnection" then
			item:Disconnect()
		end
	end
end

-- Returns a cleanup function that releases the global input connection.
local function makeDraggable(frame, handle)
	local dragging, dragInput, startPos, startFramePos
	handle.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			startPos = inp.Position
			startFramePos = frame.Position
			inp.Changed:Connect(function()
				if inp.UserInputState == Enum.UserInputState.End then dragging = false end
			end)
		end
	end)
	handle.InputChanged:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
			dragInput = inp
		end
	end)
	local conn = UserInputService.InputChanged:Connect(function(inp)
		if inp == dragInput and dragging then
			local delta = inp.Position - startPos
			frame.Position = UDim2.new(
				startFramePos.X.Scale, startFramePos.X.Offset + delta.X,
				startFramePos.Y.Scale, startFramePos.Y.Offset + delta.Y)
		end
	end)
	return function() conn:Disconnect() end
end

-- Returns a cleanup function that releases the global input connections.
-- Drag end is tracked on UserInputService so releasing outside the region
-- no longer leaves the drag stuck.
local function bindDrag(region, onUpdate, measure, onState)
	measure = measure or region
	local dragging = false
	local function upd(inp)
		local ap, sz = measure.AbsolutePosition, measure.AbsoluteSize
		local ax = math.clamp((inp.Position.X - ap.X) / sz.X, 0, 1)
		local ay = math.clamp((inp.Position.Y - ap.Y) / sz.Y, 0, 1)
		onUpdate(ax, ay)
	end
	region.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			if onState then onState(true) end
			upd(inp)
		end
	end)
	local changed = UserInputService.InputChanged:Connect(function(inp)
		if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			upd(inp)
		end
	end)
	local ended = UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			if dragging and onState then onState(false) end
			dragging = false
		end
	end)
	return function()
		changed:Disconnect()
		ended:Disconnect()
	end
end

-- Drag a corner handle to resize. The top-left corner stays where it is.
local function makeResizable(frame, handle, minSize, maxSize, onResize)
	local active, startPos, startSize, startFramePos
	handle.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			active = inp
			startPos = inp.Position
			startSize = Vector2.new(frame.Size.X.Offset, frame.Size.Y.Offset)
			startFramePos = frame.Position
		end
	end)
	local changed = UserInputService.InputChanged:Connect(function(inp)
		if not active then return end
		local mouseMove = active.UserInputType == Enum.UserInputType.MouseButton1
			and inp.UserInputType == Enum.UserInputType.MouseMovement
		if not mouseMove and inp ~= active then return end

		local delta = inp.Position - startPos
		local limit = maxSize or frame.Parent.AbsoluteSize
		local w = math.clamp(startSize.X + delta.X, minSize.X, math.max(minSize.X, limit.X))
		local h = math.clamp(startSize.Y + delta.Y, minSize.Y, math.max(minSize.Y, limit.Y))
		-- even steps, so half the change is a whole pixel
		local dw = 2 * math.floor((w - startSize.X) / 2 + 0.5)
		local dh = 2 * math.floor((h - startSize.Y) / 2 + 0.5)

		frame.Size = UDim2.fromOffset(startSize.X + dw, startSize.Y + dh)
		frame.Position = UDim2.new(
			startFramePos.X.Scale, startFramePos.X.Offset + dw / 2,
			startFramePos.Y.Scale, startFramePos.Y.Offset + dh / 2)
		onResize(startSize.X + dw, startSize.Y + dh)
	end)
	local ended = UserInputService.InputEnded:Connect(function(inp)
		if active and (inp == active or inp.UserInputType == Enum.UserInputType.MouseButton1) then
			active = nil
		end
	end)
	return function()
		changed:Disconnect()
		ended:Disconnect()
	end
end

-- Everything the library saves or loads lives in workspace/Mizzlib
local FOLDER = "Mizzlib"
local hasFolder = false
pcall(function()
	if not isfolder(FOLDER) then makefolder(FOLDER) end
	hasFolder = isfolder(FOLDER)
end)

-- Asset ID (number or digits), rbx... string, or an image file in Mizzlib / workspace
local function resolveImage(image)
	if type(image) == "number" then return "rbxassetid://" .. image end
	if type(image) ~= "string" or image == "" then return nil end
	if image:match("^%d+$") then return "rbxassetid://" .. image end
	if image:match("^rbx") then return image end
	if not (getcustomasset and isfile) then return nil end
	for _, path in { FOLDER .. "/" .. image, image } do
		local ok, asset = pcall(function() return isfile(path) and getcustomasset(path) end)
		if ok and asset then return asset end
	end
	return nil
end

local function getGuiParent()
	if gethui then return gethui() end
	local ok, cg = pcall(function()
		return (cloneref and cloneref(game:GetService("CoreGui"))) or game:GetService("CoreGui")
	end)
	return ok and cg or game:GetService("CoreGui")
end

----------------------------------------------------------------------
-- Library Root
----------------------------------------------------------------------
local Library = {}
Library.__index = Library

local ScreenGui = create("ScreenGui", {
	Name = "VaehzUI",
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	ResetOnSpawn = false,
	IgnoreGuiInset = true,
	DisplayOrder = 999,
})
pcall(function() if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end end)
ScreenGui.Parent = getGuiParent()

local NOTIFY_WIDTH = 320
local NOTIFY_POSITIONS = {
	TopLeft = { x = 0, y = 0 },    TopCenter = { x = 0.5, y = 0 },    TopRight = { x = 1, y = 0 },
	BottomLeft = { x = 0, y = 1 }, BottomCenter = { x = 0.5, y = 1 }, BottomRight = { x = 1, y = 1 },
}
local ALIGN_X = { [0] = Enum.HorizontalAlignment.Left, [0.5] = Enum.HorizontalAlignment.Center, [1] = Enum.HorizontalAlignment.Right }
local notifHolders = {}

local function getNotifHolder(name)
	if not notifHolders[name] then
		local p = NOTIFY_POSITIONS[name]
		notifHolders[name] = create("Frame", {
			Name = "Notifications" .. name,
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(p.x, p.y),
			-- top positions sit lower to clear Roblox's own top bar
			Position = UDim2.new(p.x, (0.5 - p.x) * 32, p.y, p.y == 0 and 64 or -16),
			Size = UDim2.new(0, NOTIFY_WIDTH, 1, -80),
			Parent = ScreenGui,
		}, {
			create("UIListLayout", {
				Padding = UDim.new(0, 10),
				HorizontalAlignment = ALIGN_X[p.x],
				VerticalAlignment = p.y == 0 and Enum.VerticalAlignment.Top or Enum.VerticalAlignment.Bottom,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
	end
	return notifHolders[name]
end

Library.NotificationPosition = "BottomRight"
Library.MaxNotifications = 5
Library._windows = {}
Library._themeListeners = {}

local NOTIFY_TYPES = {
	Info    = { color = "Accent",  icon = "circle" },
	Success = { color = "Success", icon = "check" },
	Warning = { color = "Warning", icon = "triangle-exclamation" },
	Error   = { color = "Error",   icon = "x" },
}

local activeNotifs = {}
local notifCounter = 0

function Library:Notify(cfg, scope)
	if type(cfg) == "string" then cfg = { Content = cfg } end
	cfg = cfg or {}
	scope = scope or GlobalScope
	local Theme = scope.refs

	local kind = NOTIFY_TYPES[cfg.Type] or NOTIFY_TYPES.Info
	local tint = Theme[kind.color]
	local dur = tonumber(cfg.Duration) or 4
	local timed = dur > 0
	local iconName = cfg.Icon or kind.icon

	local cap = Library.MaxNotifications
	while cap > 0 and #activeNotifs >= cap do
		activeNotifs[1]:Dismiss()
	end

	local posName = NOTIFY_POSITIONS[cfg.Position] and cfg.Position
		or NOTIFY_POSITIONS[Library.NotificationPosition] and Library.NotificationPosition
		or "BottomRight"
	local pos = NOTIFY_POSITIONS[posName]
	-- Side positions slide in sideways, center positions slide in from the edge
	local hiddenPos
	if pos.x == 0.5 then
		hiddenPos = UDim2.fromOffset(0, pos.y == 0 and -24 or 24)
	else
		hiddenPos = UDim2.fromOffset(pos.x == 0 and -40 or 40, 0)
	end

	notifCounter += 1
	local wrapper = create("Frame", {
		Name = "Notification",
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		-- newest is always closest to the screen edge
		LayoutOrder = pos.y == 0 and -notifCounter or notifCounter,
		Parent = getNotifHolder(posName),
	})

	local card = create("CanvasGroup", {
		BackgroundColor3 = Theme.Secondary,
		GroupTransparency = 1,
		Active = true,
		Position = hiddenPos,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = wrapper,
	})
	corner(card, 12)
	stroke(card, Theme.Stroke, 0.5)

	-- Icon in a tinted rounded badge
	local badge = create("Frame", {
		BackgroundColor3 = tint, BackgroundTransparency = 0.82, BorderSizePixel = 0,
		Position = UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(36, 36), Parent = card,
	})
	corner(badge, 10)
	local ic = icon(iconName, 20, false, tint)
	ic.AnchorPoint = Vector2.new(0.5, 0.5)
	ic.Position = UDim2.fromScale(0.5, 0.5)
	ic.Parent = badge

	local content = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.fromOffset(62, 0),
		Size = UDim2.new(1, -76, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		Parent = card,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 14), PaddingBottom = UDim.new(0, 17) }),
		-- keeps one-line popups as tall as the icon badge
		create("UISizeConstraint", { MinSize = Vector2.new(0, 66) }),
	})

	local function text(value, font, color, size, order)
		return create("TextLabel", {
			BackgroundTransparency = 1, Text = value, Visible = value ~= "",
			FontFace = font, TextColor3 = color, TextSize = size,
			TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = order, Parent = content,
		})
	end
	text(tostring(cfg.Title or cfg.Type or "Notification"), FONT_TITLE, Theme.Text, 15, 1)
	text(tostring(cfg.Content or ""), FONT_MAIN, Theme.SubText, 13, 2)

	local bar
	if timed then
		bar = create("Frame", {
			BackgroundColor3 = tint, BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 1), Position = UDim2.fromScale(0, 1),
			Size = UDim2.new(1, 0, 0, 3), ZIndex = 3, Parent = card,
		})
	end

	local handle = { Instance = wrapper }
	local dead, hovered, elapsed, heartbeat = false, false, 0, nil

	function handle:Dismiss()
		if dead then return end
		dead = true
		if heartbeat then heartbeat:Disconnect() end
		local idx = table.find(activeNotifs, handle)
		if idx then table.remove(activeNotifs, idx) end

		tween(card, TI, { GroupTransparency = 1, Position = hiddenPos })
		task.delay(0.16, function()
			if not wrapper.Parent then return end
			wrapper.AutomaticSize = Enum.AutomaticSize.None
			wrapper.Size = UDim2.new(1, 0, 0, wrapper.AbsoluteSize.Y)
			local t = tween(wrapper, TI, { Size = UDim2.new(1, 0, 0, 0) })
			t.Completed:Wait()
			wrapper:Destroy()
		end)
	end

	card.MouseEnter:Connect(function() hovered = true end)
	card.MouseLeave:Connect(function() hovered = false end)
	if cfg.ClickToDismiss ~= false then
		card.InputBegan:Connect(function(inp)
			if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
				handle:Dismiss()
			end
		end)
	end

	if timed then
		heartbeat = RunService.Heartbeat:Connect(function(dt)
			if dead or hovered then return end
			elapsed += dt
			bar.Size = UDim2.new(math.max(1 - elapsed / dur, 0), 0, 0, 3)
			if elapsed >= dur then handle:Dismiss() end
		end)
	end

	table.insert(activeNotifs, handle)
	tween(card, TI_S, { GroupTransparency = 0, Position = UDim2.new(0, 0, 0, 0) })
	return handle
end

----------------------------------------------------------------------
-- Safe callbacks
-- Runs user callbacks in their own thread, catches errors, and reports
-- them via warn + an Error notification (throttled so a callback that
-- errors every frame, like a slider drag, can't flood the screen).
-- Window options: ErrorNotifications (default true), OnError(label, err)
----------------------------------------------------------------------
local ERROR_COOLDOWN = 3
local errorStamps = {}

local function safeCall(window, label, fn, ...)
	if type(fn) ~= "function" then return end
	task.spawn(function(...)
		local ok, err = xpcall(fn, function(e) return debug.traceback(tostring(e), 2) end, ...)
		if ok then return end

		local now = os.clock()
		local last = errorStamps[label]
		if last and now - last < ERROR_COOLDOWN then return end
		errorStamps[label] = now

		warn(("[VaehzUI] %s callback errored:\n%s"):format(label, tostring(err)))
		if window.OnError then pcall(window.OnError, label, err) end
		if window.ErrorNotifications ~= false then
			local msg = tostring(err):match("^[^\n]*") or "unknown error"
			if #msg > 120 then msg = msg:sub(1, 117) .. "..." end
			window:Notify({
				Title = "Callback error",
				Content = label .. ": " .. msg,
				Type = "Error",
				Duration = 6,
			})
		end
	end, ...)
end

----------------------------------------------------------------------
-- Window
----------------------------------------------------------------------
function Library:CreateWindow(cfg)
	cfg = cfg or {}

	local scope = newScope(GlobalScope.colors)
	local overrides = {}

	local winSize = typeof(cfg.Size) == "Vector2" and cfg.Size or Vector2.new(780, 460)
	local WIN_W, WIN_H = winSize.X, winSize.Y

	local Window = { Tabs = {}, _current = nil, _scope = scope, _overrides = overrides, _cleanups = {} }
	Window.Flags = {}       -- Window.Flags.MyFlag:Get()
	Window._savedFlags = {} -- values loaded from the config file
	local tip               -- shared tooltip, created further down
	Window.ErrorNotifications = cfg.ErrorNotifications ~= false
	Window.OnError = cfg.OnError

	-- Releases every global connection owned by this window and its elements.
	Window._destroyCallbacks = {}
	if type(cfg.OnDestroy) == "function" then
		table.insert(Window._destroyCallbacks, cfg.OnDestroy)
	end
	
	-- Runs when the window closes (X button, Window:Destroy, or Library:Destroy)
	function Window:OnDestroy(fn)
		if type(fn) == "function" then
			table.insert(self._destroyCallbacks, fn)
		end
	end
	
	-- Releases every global connection owned by this window and its elements,
	-- and fires the OnDestroy callbacks. Safe to call more than once.
	function Window:_cleanup()
		if self._cleaned then return end
		self._cleaned = true
	
		for _, fn in table.clone(self._destroyCallbacks) do
			task.spawn(function()
				local ok, err = pcall(fn)
				if not ok then warn("[VaehzUI] OnDestroy callback errored: " .. tostring(err)) end
			end)
		end
	
		runCleanups(self._cleanups)
		for _, tab in self.Tabs do
			for _, el in tab._elements do el:_disconnect() end
		end
	end
	Window.Theme = scope.colors
	local Theme = scope.refs

	do
		local initial = {}
		if cfg.Theme ~= nil then
			for k, v in pairs(resolveThemeInput(cfg.Theme) or {}) do initial[k] = v end
		end
		if cfg.Accent then
			for k, v in pairs(sanitizeTheme({ Accent = cfg.Accent })) do initial[k] = v end
		end
		for k in pairs(initial) do overrides[k] = true end
		scope:Apply(initial, false)
	end
		function Window:SetTheme(input, animate)
		local patch = resolveThemeInput(input)
		if not patch then return false end
		for key in pairs(patch) do overrides[key] = true end
		scope:Apply(patch, animate ~= false, true)
		return true
	end
	function Window:GetTheme() return cloneTheme(scope.colors) end
	function Window:SetAccent(color, animate) return Window:SetTheme({ Accent = color }, animate) end
	function Window:ResetTheme(animate)
		table.clear(overrides)
		scope:Apply(GlobalScope.colors, animate ~= false, true)
	end
	function Window:OnThemeChanged(fn) return scope:Connect(fn) end
	function Window:Notify(ncfg)
		ncfg = type(ncfg) == "table" and table.clone(ncfg) or { Content = tostring(ncfg or "") }
		ncfg.Position = ncfg.Position or Window.NotificationPosition
		return Library:Notify(ncfg, scope)
	end
	Window.NotificationPosition = cfg.NotificationPosition

	local BG = create("CanvasGroup", {
		Name = "Window",
		AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0.5, 0, 0.5, 0),
		Size = UDim2.fromOffset(WIN_W, WIN_H),
		BackgroundColor3 = Theme.Background,
		BackgroundTransparency = Theme.BackgroundTransparency,
		BorderSizePixel = 0,
		Parent = ScreenGui,
	})
	corner(BG, 8)
	stroke(BG, Theme.Stroke, STROKE_T)
	addShadow(BG, 24, 0.4)

	-- Background picture: an asset ID, or an image file in the executor's workspace folder
	local backdrop = create("ImageLabel", {
		Name = "Backdrop", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1),
		ScaleType = Enum.ScaleType.Crop, ZIndex = 0, Visible = false, Parent = BG,
	})
	corner(backdrop, 8)

	-- transparency: 0 = solid picture, 1 = invisible. Pass nil as the image to remove it.
	function Window:SetBackground(image, transparency)
		local id = resolveImage(image)
		if image and image ~= "" and not id then
			warn("[VaehzUI] Background image not found: " .. tostring(image))
		end
		Window._bgImage = id and tostring(image) or ""
		Window._bgTransparency = transparency or 0.6
		backdrop.Image = id or ""
		backdrop.ImageTransparency = transparency or 0.6
		backdrop.Visible = id ~= nil
		return id ~= nil or image == nil
	end
	if cfg.Background then
		Window:SetBackground(cfg.Background, cfg.BackgroundImageTransparency)
	end

----------------------------------------------------------------
	-- TopBar Implementation
	----------------------------------------------------------------
	local TopBar = create("Frame", {
		Name = "TopBar",
		BackgroundColor3 = Theme.Header,
		BackgroundTransparency = Theme.HeaderTransparency,
		Size = UDim2.new(1, 0, 0, 42),
		BorderSizePixel = 0,
		ZIndex = 10,
		Parent = BG,
	})
	
	-- Bottom divider line for TopBar separation
	create("Frame", {
		Name = "TopBarDivider",
		BackgroundColor3 = Theme.StrokeDim,
		BackgroundTransparency = STROKE_T,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 1, -1),
		Size = UDim2.new(1, 0, 0, 1),
		ZIndex = 11,
		Parent = TopBar,
	})

	-- Left Header Container (Logo + Title)
	local headerContainer = create("Frame", {
		Name = "HeaderContainer",
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 12, 0, 0),
		Size = UDim2.new(1, -140, 1, 0),
		ZIndex = 11,
		Parent = TopBar,
	}, {
		create("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			VerticalAlignment = Enum.VerticalAlignment.Center,
			Padding = UDim.new(0, 8),
			SortOrder = Enum.SortOrder.LayoutOrder,
		}),
	})

	if cfg.Icon then
		local topIcon = icon(cfg.Icon, 18, false, Theme.Accent)
		topIcon.LayoutOrder = 1
		topIcon.Parent = headerContainer
	end

	local titleLbl = create("TextLabel", {
		Name = "Title",
		Text = cfg.Title or "MIZZ X",
		FontFace = FONT_TITLE,
		TextColor3 = Theme.Text,
		TextSize = 15,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, cfg.Icon and -26 or 0, 1, 0),
		LayoutOrder = 2,
		Parent = headerContainer,
	})

	-- Window Control Button Builder
	local function ctrlBtn(iconName, offsetX, hoverColorKey)
		local b = create("TextButton", {
			Text = "",
			AutoButtonColor = false,
			BackgroundColor3 = Theme.Element,
			BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 0.5),
			Position = UDim2.new(1, offsetX, 0.5, 0),
			Size = UDim2.fromOffset(28, 28),
			ZIndex = 12,
			Parent = TopBar,
		})
		corner(b, 6)

		local ic = icon(iconName, 16, false, Theme.SubText)
		ic.AnchorPoint = Vector2.new(0.5, 0.5)
		ic.Position = UDim2.new(0.5, 0, 0.5, 0)
		ic.ZIndex = 13
		ic.Parent = b

		local hovered = false
		scope:Bind(ic, "TextColor3", function(c) return hovered and c[hoverColorKey or "Text"] or c.SubText end)
		b.MouseEnter:Connect(function()
			hovered = true
			scope:Update(ic, "TextColor3", TI)
			tween(b, TI, { BackgroundTransparency = 0 })
		end)
		b.MouseLeave:Connect(function()
			hovered = false
			scope:Update(ic, "TextColor3", TI)
			tween(b, TI, { BackgroundTransparency = 1 })
		end)
		return b
	end

	local CloseBtn    = ctrlBtn("x", -10, "Error")
	local MinBtn      = ctrlBtn("minus", -42, "Text")
	local settingsBtn = ctrlBtn("gear", -74, "Text")

	-- Toggle keybind (one listener for the whole window)
	local hidden, bindingKey = false, false
	local defaultKey = cfg.ToggleKey or Enum.KeyCode.RightShift
	local currentToggleKey = defaultKey
	local onKeyBound -- set by the settings page

	local toggleConn = UserInputService.InputBegan:Connect(function(inp, gp)
		if bindingKey then
			if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
			bindingKey = false
			if inp.KeyCode ~= Enum.KeyCode.Escape then currentToggleKey = inp.KeyCode end
			if onKeyBound then onKeyBound() end
		elseif not gp and not Window._capturing and inp.KeyCode == currentToggleKey then
			hidden = not hidden
			Window.Instance.Visible = not hidden
			if Window._panel then Window._panel.Visible = not hidden and Window._panelOpen end
		end
	end)

	-- Body
	local Body = create("Frame", {
		Name = "Body", BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, 45), Size = UDim2.new(1, 0, 1, -45),
		Parent = BG,
	})
	local SIDEBAR_W = cfg.SidebarWidth or 160
	local PROFILE_H = (cfg.Profile == false) and 0 or 60

	-- Tab list
	local TabList = create("ScrollingFrame", {
		Name = "TabList", BackgroundColor3 = Theme.Secondary, BackgroundTransparency = Theme.SidebarTransparency,
		BorderSizePixel = 0, Size = UDim2.new(0, SIDEBAR_W, 1, -PROFILE_H),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 3, ScrollBarImageColor3 = Theme.Stroke, ScrollBarImageTransparency = 0.5,
		Parent = Body,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
	})

	local Content = create("Frame", {
		Name = "Content", BackgroundTransparency = 1,
		Position = UDim2.new(0, SIDEBAR_W + 1, 0, 0), Size = UDim2.new(1, -(SIDEBAR_W + 1), 1, 0),
		Parent = Body,
	})

	create("Frame", {
		Name = "SideDivider", BackgroundColor3 = Theme.StrokeDim, BackgroundTransparency = STROKE_T,
		BorderSizePixel = 0, Position = UDim2.new(0, SIDEBAR_W, 0, 0), Size = UDim2.new(0, 1, 1, 0),
		ZIndex = 2, Parent = Body,
	})
	----------------------------------------------------------------
	-- Profile footer (avatar + name + local time)
	----------------------------------------------------------------
	if PROFILE_H > 0 then
		local lp = Players.LocalPlayer

		local footer = create("Frame", {
			Name = "Profile",
			BackgroundColor3 = Theme.Secondary,
			BackgroundTransparency = Theme.SidebarTransparency,
			BorderSizePixel = 0,
			Position = UDim2.new(0, 0, 1, -PROFILE_H),
			Size = UDim2.new(0, SIDEBAR_W, 0, PROFILE_H),
			Parent = Body,
		})

		-- Divider that separates the footer from the tab list
		create("Frame", {
			BackgroundColor3 = Theme.StrokeDim, BackgroundTransparency = STROKE_T,
			BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 1), Parent = footer,
		})

		local card = create("Frame", {
			BackgroundColor3 = Theme.Element, BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 1),
			Size = UDim2.new(1, -16, 1, -16), Parent = footer,
		})
		corner(card, 8)
		stroke(card, Theme.Stroke, STROKE_T)

		local avatar = create("ImageLabel", {
			BackgroundColor3 = Theme.Off, BorderSizePixel = 0,
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 6, 0.5, 0),
			Size = UDim2.fromOffset(32, 32),
			Image = ("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150"):format(lp.UserId),
			Parent = card,
		})
		corner(avatar, 16) -- fully round
		stroke(avatar, Theme.Accent, 0.3)

		local textHolder = create("Frame", {
			BackgroundTransparency = 1,
			Position = UDim2.new(0, 44, 0, 0), Size = UDim2.new(1, -50, 1, 0),
			Parent = card,
		}, {
			create("UIListLayout", {
				VerticalAlignment = Enum.VerticalAlignment.Center,
				Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})

		create("TextLabel", {
			BackgroundTransparency = 1, Text = lp.DisplayName,
			FontFace = FONT_TITLE, TextColor3 = Theme.Text, TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			Size = UDim2.new(1, 0, 0, 16), LayoutOrder = 1, Parent = textHolder,
		})

		local timeLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = "",
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			Size = UDim2.new(1, 0, 0, 14), LayoutOrder = 2, Parent = textHolder,
		})

		-- Local time, refreshed once a minute on the minute
		local use12h = tostring(cfg.TimeFormat or "24h"):lower():find("12") ~= nil
		local function currentTime()
			local t = os.date("*t")
			if use12h then
				local h = t.hour % 12
				if h == 0 then h = 12 end
				return string.format("%d:%02d %s", h, t.min, t.hour >= 12 and "PM" or "AM")
			end
			return string.format("%02d:%02d", t.hour, t.min)
		end
		timeLbl.Text = currentTime()
		local clockAlive = true
		table.insert(Window._cleanups, function() clockAlive = false end)
		task.spawn(function()
			while clockAlive and timeLbl.Parent do
				task.wait(60 - (os.date("*t").sec % 60))
				if clockAlive and timeLbl.Parent then timeLbl.Text = currentTime() end
			end
		end)
		
		-- Switch format at any time, e.g. Window:SetTimeFormat("12h")
		function Window:SetTimeFormat(fmt)
			use12h = tostring(fmt):lower():find("12") ~= nil
			timeLbl.Text = currentTime()
		end
	end

	table.insert(Window._cleanups, makeDraggable(BG, TopBar))

	local resizeGrip
	if cfg.Resizable ~= false then
		resizeGrip = create("TextButton", {
			Name = "ResizeGrip", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
			AnchorPoint = Vector2.new(1, 1), Position = UDim2.fromScale(1, 1),
			Size = UDim2.fromOffset(20, 20), ZIndex = 30, Parent = BG,
		})
		for _, p in { Vector2.new(13, 13), Vector2.new(8, 13), Vector2.new(13, 8) } do
			create("Frame", {
				BackgroundColor3 = Theme.SubText, BorderSizePixel = 0,
				Position = UDim2.fromOffset(p.X, p.Y), Size = UDim2.fromOffset(3, 3),
				ZIndex = 31, Parent = resizeGrip,
			})
		end
		local minSize = cfg.MinSize or Vector2.new(math.min(520, WIN_W), math.min(320, WIN_H))
		table.insert(Window._cleanups, makeResizable(BG, resizeGrip, minSize, cfg.MaxSize, function(w, h)
			WIN_W, WIN_H = w, h
			Window._sizeChosen = true
			if Window._queueSave then Window._queueSave() end
		end))
	end

	local destroyed = false
	function Window:Destroy()
		if destroyed then return end
		destroyed = true
		if toggleConn then toggleConn:Disconnect() end
		Window:_cleanup()
		local idx = table.find(Library._windows, Window)
		if idx then table.remove(Library._windows, idx) end
		tween(BG, TI, { GroupTransparency = 1, Size = UDim2.fromOffset(BG.AbsoluteSize.X, 0) })
		task.delay(0.18, function() BG:Destroy() end)
	end
	CloseBtn.Activated:Connect(function() Window:Destroy() end)

	local minimized = false
	local function setMinimized(state)
		minimized = state
		if resizeGrip then resizeGrip.Visible = not minimized end
		if minimized then Body.Visible = false end
		tween(BG, TI_S, { Size = UDim2.fromOffset(WIN_W, minimized and 45 or WIN_H) })
		if not minimized then
			task.delay(0.12, function() Body.Visible = not minimized end)
		end
	end
	MinBtn.Activated:Connect(function() setMinimized(not minimized) end)

	table.insert(Window._cleanups, function() toggleConn:Disconnect() end)

	----------------------------------------------------------------
	-- Tabs
	----------------------------------------------------------------
	function Window:CreateTab(tcfg)
		tcfg = tcfg or {}
		local Tab = {
			_elements = {},
			_parent = nil,
			_orders = {},
		}

		local Theme = scope.refs

		local btn = create("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Element,
			BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 34),
			Parent = TabList,
		})
		corner(btn, 6)

		local ic = icon(tcfg.Icon or "circle", 18, false, Theme.SubText)
		ic.AnchorPoint = Vector2.new(0, 0.5)
		ic.Position = UDim2.new(0, 8, 0.5, 0)
		ic.Parent = btn

		local nameLbl = create("TextLabel", {
			BackgroundTransparency = 1, Text = tcfg.Name or "Tab",
			FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 14,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 34, 0.5, 0),
			Size = UDim2.new(1, -40, 1, 0), Parent = btn,
		})

		local pageWrap = create("CanvasGroup", {
			Name = "Page", BackgroundTransparency = 1, BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0), Visible = tcfg.Parent ~= nil, GroupTransparency = 0,
			Parent = tcfg.Parent or Content,
		})
		local page = create("ScrollingFrame", {
			BackgroundTransparency = 1, BorderSizePixel = 0,
			Size = UDim2.new(1, 0, 1, 0), CanvasSize = UDim2.new(),
			AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollBarThickness = 3,
			ScrollBarImageColor3 = Theme.Stroke, ScrollBarImageTransparency = 0.5,
			Parent = pageWrap,
		}, {
			create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }),
			create("UIPadding", {
				PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12),
				PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
			}),
		})

		local function select()
			if Window._current == Tab then return end
			for _, t in Window.Tabs do
				if t ~= Tab and not t._popup then t._wrap.Visible = false end
				tween(t._btn, TI, { BackgroundTransparency = 1 })
				tween(t._icon, TI, { TextColor3 = Theme.SubText })
				tween(t._name, TI, { TextColor3 = Theme.SubText })
			end
			Window._current = Tab
			pageWrap.Visible = true
			pageWrap.GroupTransparency = 1
			pageWrap.Position = UDim2.new(0.04, 0, 0, 0)
			tween(pageWrap, TI_S, { GroupTransparency = 0, Position = UDim2.new(0, 0, 0, 0) })
			tween(btn, TI, { BackgroundTransparency = 0 })
			tween(ic, TI, { TextColor3 = Theme.Accent })
			tween(nameLbl, TI, { TextColor3 = Theme.Text })
		end

		btn.MouseEnter:Connect(function()
			if Window._current ~= Tab then tween(btn, TI, { BackgroundTransparency = 0.6 }) end
		end)
		btn.MouseLeave:Connect(function()
			if Window._current ~= Tab then tween(btn, TI, { BackgroundTransparency = 1 }) end
		end)
		btn.Activated:Connect(select)
		
		scope:Bind(ic, "TextColor3", function(c) return Window._current == Tab and c.Accent or c.SubText end)
		scope:Bind(nameLbl, "TextColor3", function(c) return Window._current == Tab and c.Text or c.SubText end)

		Tab._btn, Tab._icon, Tab._name, Tab._page, Tab._wrap, Tab._select = btn, ic, nameLbl, page, pageWrap, select
		table.insert(Window.Tabs, Tab)
		Tab._popup = tcfg.Parent ~= nil
		if tcfg.Hidden or Tab._popup then
			btn.Visible = false
		elseif not Window._current then
			select()
		end

		------------------------------------------------------------
		-- Element base
		-- Every element is built through newElement(). It creates the
		-- row (background, corner, stroke, layout order) and returns an
		-- object with the shared API:
		--   :SetName(text)  :SetVisible(bool)  :SetLocked(bool)
		--   :IsLocked()     :Destroy()         .Instance
		-- plus internal helpers used by the element constructors:
		--   :_addLabel(props)  :_fire(...)  :_own(connOrFn)
		-- opts: Kind, Height, Class ("Frame"|"TextButton"), Plain, AutoY, Callback
		------------------------------------------------------------
	   local function newElement(opts)
	   opts = opts or {}
	   local parent = Tab._parent or page
		Tab._orders[parent] = (Tab._orders[parent] or 0) + 1

		local props = {
		BackgroundColor3 = Theme.Element,
		BackgroundTransparency = opts.Plain and 1 or 0,
		Size = UDim2.new(1, 0, 0, opts.Height or 34),
		LayoutOrder = Tab._orders[parent],
		BorderSizePixel = 0,
		Parent = parent,
		}
			if opts.AutoY then props.AutomaticSize = Enum.AutomaticSize.Y end
			if opts.Class == "TextButton" then
				props.Text = ""
				props.AutoButtonColor = false
			end

			local row = create(opts.Class or "Frame", props)
			if not opts.Plain then
				corner(row, 6)
				stroke(row, Theme.Stroke, STROKE_T)
			end

			local el = {
				Instance = row,
				_row = row,
				_kind = opts.Kind or "Element",
				_name = nil,
				_label = nil,
				_overlay = nil,
				_locked = false,
				_destroyed = false,
				_cleanups = {},
			}

			-- Standard name label (left side, vertically centered by default).
			-- Pass props to override anything, including Parent.
			function el:_addLabel(lprops)
				local p = {
					BackgroundTransparency = 1, Text = "",
					FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
					TextXAlignment = Enum.TextXAlignment.Left,
					AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 10, 0.5, 0),
					Size = UDim2.new(1, -70, 1, 0), Parent = row,
				}
				for k, v in lprops or {} do p[k] = v end
				self._label = create("TextLabel", p)
				self._name = p.Text
				return self._label
			end

			-- Run the element's Callback safely (errors are caught, logged and
			-- surfaced through Window:Notify instead of silently dying).
			function el:_fire(...)
				if self._notification then self:_notify((...)) end
				safeCall(Window, ("%s '%s'"):format(self._kind, tostring(self._name or "?")), opts.Callback, ...)
			end

			-- Notification option: a string ("{value}" is replaced), a Notify
			-- config table, or a function(value) returning either (nil = no popup)
			function el:_notify(value)
				self._notifyId = (self._notifyId or 0) + 1
				local id = self._notifyId
				-- Sliders and color pickers fire while dragging, so wait until they settle
				local dragged = self._kind == "Slider" or self._kind == "ColorPicker"

				task.delay(dragged and 0.4 or 0, function()
					if id ~= self._notifyId or self._destroyed or not row.Parent then return end

					local ncfg = self._notification
					if type(ncfg) == "function" then
						local ok, result = pcall(ncfg, value)
						if not ok then return warn("[VaehzUI] Notification function errored: " .. tostring(result)) end
						ncfg = result
					end
					if not ncfg then return end
					ncfg = type(ncfg) == "table" and table.clone(ncfg) or { Content = tostring(ncfg) }

					local shown = value
					if typeof(value) == "Color3" then
						shown = "#" .. value:ToHex()
					elseif type(value) == "table" then
						shown = #value > 0 and table.concat(value, ", ") or "None"
					elseif type(value) == "boolean" then
						shown = value and "on" or "off"
					end
					local function fill(text)
						if type(text) ~= "string" then return text end
						return (text:gsub("{value}", function() return tostring(shown or "") end))
					end
					ncfg.Title = fill(ncfg.Title) or self._name
					ncfg.Content = fill(ncfg.Content)
					ncfg.Duration = ncfg.Duration or 3

					-- Replace this element's previous popup instead of stacking them
					if self._popup then self._popup:Dismiss() end
					self._popup = Window:Notify(ncfg)
				end)
			end

			-- Register a connection (or cleanup function) to release on destroy.
			function el:_own(item)
				if item then table.insert(self._cleanups, item) end
				return item
			end

			function el:SetName(text)
				self._name = tostring(text)
				if self._label then self._label.Text = self._name end
			end

			-- Hover (or touch and hold) to show. Pass nil or "" to remove.
			function el:SetTooltip(text)
				self._tooltip = text
				if self._tooltipBound then return end
				self._tooltipBound = true

				local conn
				local function hide()
					if conn then
						conn:Disconnect()
						conn = nil
						tip.Visible = false
					end
				end
				local function onScreen()
					local node = row
					while node and node:IsA("GuiObject") do
						if not node.Visible then return false end
						node = node.Parent
					end
					return node ~= nil
				end
				local function start()
					hide()
					if not self._tooltip or self._tooltip == "" then return end
					local began = os.clock()
					conn = RunService.RenderStepped:Connect(function()
						if not onScreen() then return hide() end
						if os.clock() - began < 0.4 then return end
						local mouse = UserInputService:GetMouseLocation()
						local screen, size = ScreenGui.AbsoluteSize, tip.AbsoluteSize
						tip.Text = self._tooltip or ""
						tip.Position = UDim2.fromOffset(
							math.clamp(mouse.X + 14, 0, math.max(screen.X - size.X, 0)),
							math.clamp(mouse.Y + 18, 0, math.max(screen.Y - size.Y, 0)))
						tip.Visible = true
					end)
				end

				row.MouseEnter:Connect(start)
				row.MouseLeave:Connect(hide)
				row.InputBegan:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.Touch then start() end
				end)
				row.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.Touch then hide() end
				end)
				self:_own(hide)
			end

			function el:SetVisible(visible)
				row.Visible = visible ~= false
			end

			function el:SetLocked(locked)
				locked = locked ~= false
				self._locked = locked
				if locked and not self._overlay then
					-- A TextButton reliably sinks input from everything beneath it.
					self._overlay = create("TextButton", {
						Text = "", AutoButtonColor = false,
						BackgroundColor3 = Theme.Background, BackgroundTransparency = 0.45,
						Size = UDim2.fromScale(1, 1), BorderSizePixel = 0, ZIndex = 50,
						Parent = row,
					})
					corner(self._overlay, 6)
				end
				if self._overlay then self._overlay.Visible = locked end
				if locked and self._onLock then self._onLock() end
			end

			function el:IsLocked() return self._locked end

			-- Release global connections without touching the instance
			-- (used when the whole window is being torn down).
			function el:_disconnect()
				runCleanups(self._cleanups)
			end

			function el:Destroy()
				if self._destroyed then return end
				self._destroyed = true
				self:_disconnect()
				local idx = table.find(Tab._elements, self)
				if idx then table.remove(Tab._elements, idx) end
				row:Destroy()
			end

			table.insert(Tab._elements, el)
			return el
		end

		------------------------------------------------------------
		-- Elements
		------------------------------------------------------------
		function Tab:CreateLabel(text)
			local el = newElement({ Kind = "Label", Plain = true, Height = 0, AutoY = true })
			el:_addLabel({
				Text = text or "Label", TextColor3 = Theme.SubText, TextSize = 13,
				TextWrapped = true, AutomaticSize = Enum.AutomaticSize.Y,
				AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 4, 0, 0),
				Size = UDim2.new(1, -8, 0, 0),
			})
			create("UIPadding", { PaddingTop = UDim.new(0, 3), PaddingBottom = UDim.new(0, 3), Parent = el.Instance })
			function el:Set(t) self:SetName(t) end
			return el
		end

		function Tab:CreateWarning(text)
			local el = newElement({ Kind = "Warning", Height = 0, AutoY = true })
			local row = el.Instance
			scope:Bind(row, "BackgroundColor3", "WarningBg")

			create("UIPadding", {
				PaddingTop = UDim.new(0, 9), PaddingBottom = UDim.new(0, 9),
				PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), Parent = row,
			})
			local ico = icon("triangle-exclamation", 18, false, Theme.Warning)
			ico.AnchorPoint = Vector2.new(0, 0.5)
			ico.Position = UDim2.new(0, 0, 0.5, 0)
			ico.Parent = row

			el:_addLabel({
				Text = text or "Warning", TextColor3 = Theme.Warning,
				TextYAlignment = Enum.TextYAlignment.Center, TextWrapped = true,
				AutomaticSize = Enum.AutomaticSize.Y,
				AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 28, 0, 0),
				Size = UDim2.new(1, -28, 0, 0),
			})
			function el:Set(t) self:SetName(t) end
			return el
		end

		function Tab:CreateButton(bcfg)
			bcfg = bcfg or {}
			local el = newElement({ Kind = "Button", Class = "TextButton", Height = 30, Callback = bcfg.Callback })
			local btnEl = el.Instance

			el:_addLabel({
				Text = bcfg.Name or "Button", TextXAlignment = Enum.TextXAlignment.Center,
				AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(), Size = UDim2.fromScale(1, 1),
			})

			local hovered, pressed = false, false
			scope:Bind(btnEl, "BackgroundColor3", function(c)
				return pressed and c.ElementPressed or (hovered and c.ElementHover or c.Element)
			end)
			local function upd() scope:Update(btnEl, "BackgroundColor3", TI) end
			btnEl.MouseEnter:Connect(function() hovered = true; upd() end)
			btnEl.MouseLeave:Connect(function() hovered = false; pressed = false; upd() end)
			btnEl.MouseButton1Down:Connect(function() pressed = true; upd() end)
			btnEl.MouseButton1Up:Connect(function() pressed = false; upd() end)
			btnEl.Activated:Connect(function() el:_fire() end)
			return el
		end

function Tab:CreateStatList(scfg)
	scfg = scfg or {}

	local TWEEN = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

	local HEADER_H = 30
	local OUTER = 8       -- gap between paper and element edges
	local PAD_Y = 6       -- paper top/bottom padding
	local ROW_H = 20
	local NOTE_FONT = Font.fromEnum(Enum.Font.Code)

	local el = newElement({ Kind = "StatList", Height = HEADER_H })
	local row = el.Instance
	row.ClipsDescendants = true

	local header = create("TextButton", {
		Text = "",
		AutoButtonColor = false,
		BackgroundTransparency = 1,
		Size = UDim2.new(1, 0, 0, HEADER_H),
		Parent = row,
	})

	local hasIcon = scfg.Icon ~= nil and scfg.Icon ~= ""
	if hasIcon then
		local titleIcon = icon(scfg.Icon, 16, false, Theme.SubText)
		titleIcon.AnchorPoint = Vector2.new(0, 0.5)
		titleIcon.Position = UDim2.new(0, 10, 0.5, 0)
		titleIcon.Parent = header
	end

	local leftX = hasIcon and 34 or 12
	local title = create("TextLabel", {
		BackgroundTransparency = 1,
		Text = scfg.Name or "Notes",
		FontFace = FONT_MAIN,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Center,
		TextTruncate = Enum.TextTruncate.AtEnd,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, leftX, 0.5, 0),
		Size = UDim2.new(1, -(leftX + 34), 1, 0),
		Parent = header,
	})

	el._label, el._name = title, title.Text

	local chev = icon("chevron-small-down", 16, false, Theme.SubText)
	chev.AnchorPoint = Vector2.new(0.5, 0.5)
	chev.Position = UDim2.new(1, -18, 0.5, 0)
	chev.Rotation = 0
	chev.Parent = header

	-- The "paper"
	local list = create("Frame", {
		BackgroundColor3 = Theme.Secondary,
		BorderSizePixel = 0,
		Position = UDim2.new(0, OUTER, 0, HEADER_H),
		Size = UDim2.new(1, -OUTER * 2, 1, -(HEADER_H + OUTER)),
		Visible = false,
		ClipsDescendants = true,
		Parent = row,
	})
	corner(list, 6)

	local layout = create("UIListLayout", {
		Padding = UDim.new(0, 0),
		SortOrder = Enum.SortOrder.LayoutOrder,
		Parent = list,
	})

	create("UIPadding", {
		PaddingTop = UDim.new(0, PAD_Y),
		PaddingBottom = UDim.new(0, PAD_Y),
		PaddingLeft = UDim.new(0, 10),
		PaddingRight = UDim.new(0, 10),
		Parent = list,
	})

	local items = {}
	local order = 0
	local open = false

	local function openHeight()
		return HEADER_H + math.max(layout.AbsoluteContentSize.Y, ROW_H) + PAD_Y * 2 + OUTER
	end

	local function applySize()
		local target = open and openHeight() or HEADER_H
		el.Height = target
		TweenService:Create(row, TWEEN, { Size = UDim2.new(1, 0, 0, target) }):Play()
	end

	local function toggle(force)
		if force ~= nil then open = force else open = not open end

		TweenService:Create(chev, TWEEN, { Rotation = open and 180 or 0 }):Play()

		if open then
			list.Visible = true
			applySize()
		else
			applySize()
			task.delay(0.15, function()
				if not open then list.Visible = false end
			end)
		end
	end

	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
		if open then applySize() end
	end)

	header.Activated:Connect(function() toggle() end)
	el._onLock = function() if open then toggle(false) end end

	function el:Add(titleOrText, val, color)
		local name = tostring(titleOrText)
		local isValueStat = val ~= nil

		if items[name] then
			if isValueStat and items[name].valLbl then
				items[name].valLbl.Text = tostring(val)
				if color then items[name].valLbl.TextColor3 = color end
			end
			return items[name]
		end

		order += 1
		local line = create("Frame", {
			BackgroundTransparency = 1,
			Size = UDim2.new(1, 0, 0, ROW_H),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = order,
			Parent = list,
		})

		-- Wraps instead of cutting off, and grows the row to fit
		local function wrapped(text, themeColor, align)
			return create("TextLabel", {
				BackgroundTransparency = 1,
				Text = text,
				FontFace = NOTE_FONT,
				TextColor3 = themeColor,
				TextSize = 13,
				TextWrapped = true,
				TextXAlignment = align,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				Parent = line,
			}, {
				create("UISizeConstraint", { MinSize = Vector2.new(0, ROW_H) }),
			})
		end

		if not isValueStat then
			local infoLbl = wrapped(name, color or Theme.SubText, Enum.TextXAlignment.Left)
			items[name] = { frame = line, infoLbl = infoLbl }
		else
			-- The name takes only the width it needs
			local nameLbl = create("TextLabel", {
				BackgroundTransparency = 1,
				Text = name,
				FontFace = NOTE_FONT,
				TextColor3 = Theme.SubText,
				TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left,
				Size = UDim2.fromOffset(0, ROW_H),
				AutomaticSize = Enum.AutomaticSize.X,
				Parent = line,
			})

			-- The value gets everything left over, aligned to the right
			local valLbl = wrapped(tostring(val), color or Theme.Text, Enum.TextXAlignment.Right)
			valLbl.AnchorPoint = Vector2.new(1, 0)
			valLbl.Position = UDim2.fromScale(1, 0)

			local function fit()
				valLbl.Size = UDim2.new(1, -(nameLbl.AbsoluteSize.X + 10), 0, 0)
			end
			nameLbl:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
			fit()

			items[name] = { frame = line, nameLbl = nameLbl, valLbl = valLbl }
		end

		if open then applySize() end
		return items[name]
	end

	function el:Stat(name, val, color)
		return el:Add(name, val, color)
	end

	function el:Remove(name)
		if items[name] then
			items[name].frame:Destroy()
			items[name] = nil
			if open then applySize() end
		end
	end

	function el:Clear()
		for _, data in pairs(items) do
			data.frame:Destroy()
		end
		table.clear(items)
		if open then applySize() end
	end

	return el
end

function Tab:CreateToggle(tocfg)
	tocfg = tocfg or {}
	local state = tocfg.Default or false
	local hasDesc = tocfg.Description ~= nil and tocfg.Description ~= ""
	
	-- If a description is provided, dynamically grow height via AutomaticSize
	local el = newElement({ 
		Kind = "Toggle", 
		Class = "TextButton", 
		Height = hasDesc and 0 or 30, 
		AutoY = hasDesc,
		Callback = tocfg.Callback 
	})
	local row = el.Instance

	if hasDesc then
		create("UIPadding", {
			PaddingTop = UDim.new(0, 5),
			PaddingBottom = UDim.new(0, 5),
			PaddingLeft = UDim.new(0, 10),
			PaddingRight = UDim.new(0, 10),
			Parent = row,
		})
	end

	-- Text Container (Title + Optional Description)
	local textContainer = create("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, hasDesc and 0 or 10, 0, 0),
		Size = UDim2.new(1, -55, 1, 0),
		AutomaticSize = hasDesc and Enum.AutomaticSize.Y or Enum.AutomaticSize.None,
		Parent = row,
	}, {
		create("UIListLayout", {
			Padding = UDim.new(0, 2),
			SortOrder = Enum.SortOrder.LayoutOrder,
			VerticalAlignment = Enum.VerticalAlignment.Center,
		}),
	})

	local titleLbl = create("TextLabel", {
		BackgroundTransparency = 1,
		Text = tocfg.Name or "Toggle",
		FontFace = FONT_MAIN,
		TextColor3 = Theme.Text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextWrapped = true,
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		LayoutOrder = 1,
		Parent = textContainer,
	})
	el._label, el._name = titleLbl, titleLbl.Text

	if hasDesc then
		create("TextLabel", {
			BackgroundTransparency = 1,
			Text = tocfg.Description,
			FontFace = FONT_MAIN,
			TextColor3 = Theme.SubText,
			TextSize = 12,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextWrapped = true,
			Size = UDim2.new(1, 0, 0, 0),
			AutomaticSize = Enum.AutomaticSize.Y,
			LayoutOrder = 2,
			Parent = textContainer,
		})
	end

	-- Toggle Switch Track
	local track = create("Frame", {
		BackgroundColor3 = state and Theme.Accent or Theme.Off,
		AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, hasDesc and 0 or -10, 0.5, 0),
		Size = UDim2.fromOffset(36, 18),
		BorderSizePixel = 0,
		Parent = row,
	})
	corner(track, 9)
	scope:Bind(track, "BackgroundColor3", function(c) return state and c.Accent or c.Off end)

	local knob = create("Frame", {
		BackgroundColor3 = Theme.Knob,
		AnchorPoint = Vector2.new(0, 0.5),
		Position = state and UDim2.new(1, -16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
		Size = UDim2.fromOffset(14, 14),
		BorderSizePixel = 0,
		Parent = track,
	})
	corner(knob, 7)

	-- Loop option: runs every Interval seconds while the toggle is on.
	-- One thread per toggle, so flipping it quickly can never stack loops.
	local looping, alive = false, true
	local function isOn()
		return alive and state == true
	end
	local function startLoop()
		if looping or not tocfg.Loop or not isOn() then return end
		looping = true
		task.spawn(function()
			local lastWarn = -math.huge
			while isOn() do
				local ok, err = pcall(tocfg.Loop, isOn)
				if not ok and os.clock() - lastWarn >= 3 then
					lastWarn = os.clock()
					warn(("[VaehzUI] Toggle '%s' loop errored: %s"):format(tostring(el._name or tocfg.Name), tostring(err)))
				end
				task.wait(tocfg.Interval or 0.1)
			end
			looping = false
		end)
	end
	-- stops the loop when the toggle or window is destroyed
	el:_own(function() alive = false end)

	function el:Set(v)
		state = v
		tween(track, TI, { BackgroundColor3 = state and Theme.Accent or Theme.Off })
		tween(knob, TI, { Position = state and UDim2.new(1, -16, 0.5, 0) or UDim2.new(0, 2, 0.5, 0) })
		self:_fire(state)
		startLoop()
	end
	function el:Get() return state end

	row.Activated:Connect(function()
		if not el:IsLocked() then el:Set(not state) end
	end)

	-- ToggleKey option: Enum.KeyCode.F or "F" flips the toggle from the keyboard
	local toggleKey = tocfg.ToggleKey
	if type(toggleKey) == "string" then
		local ok, key = pcall(function() return Enum.KeyCode[toggleKey:upper()] end)
		if not ok then ok, key = pcall(function() return Enum.KeyCode[toggleKey] end) end
		toggleKey = ok and key or nil
		if not toggleKey then warn("[VaehzUI] Unknown ToggleKey: " .. tocfg.ToggleKey) end
	end
	if toggleKey then
		-- a key the user picked earlier wins over the script's default
		local keySlot = tocfg.Flag and (tocfg.Flag .. "__key")
		local savedName = keySlot and Window._savedFlags[keySlot]
		if type(savedName) == "string" then
			local ok, key = pcall(function() return Enum.KeyCode[savedName] end)
			if ok and key then toggleKey = key end
		end

		local capturing = false
		textContainer.Size = UDim2.new(1, -132, 1, 0)
		local badge = create("TextButton", {
			BackgroundColor3 = Theme.Secondary, BorderSizePixel = 0, AutoButtonColor = false,
			FontFace = FONT_TITLE, TextColor3 = Theme.SubText, TextSize = 11,
			TextTruncate = Enum.TextTruncate.AtEnd,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, hasDesc and -44 or -54, 0.5, 0),
			Size = UDim2.fromOffset(66, 16), Parent = row,
		})
		corner(badge, 4)
		stroke(badge, Theme.Stroke, STROKE_T)

		local function show()
			badge.Text = capturing and "Press..." or (toggleKey == Enum.KeyCode.Unknown and "None" or toggleKey.Name)
		end
		local function stopCapture()
			capturing = false
			task.defer(function() Window._capturing = false end) -- ignore the press that was just bound
			show()
		end
		show()

		badge.Activated:Connect(function()
			if el:IsLocked() or Window._capturing then return end
			capturing, Window._capturing = true, true
			show()
		end)
		el._onLock = function() if capturing then stopCapture() end end

		el:_own(UserInputService.InputBegan:Connect(function(inp, gp)
			if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
			if capturing then
				if inp.KeyCode ~= Enum.KeyCode.Escape then
					toggleKey = inp.KeyCode == Enum.KeyCode.Backspace and Enum.KeyCode.Unknown or inp.KeyCode
					if keySlot then
						Window._savedFlags[keySlot] = toggleKey.Name
						if Window._queueSave then Window._queueSave() end
					end
				end
				stopCapture()
			elseif not gp and not bindingKey and not Window._capturing and not el:IsLocked()
				and toggleKey ~= Enum.KeyCode.Unknown and inp.KeyCode == toggleKey then
				el:Set(not state)
			end
		end))
		el:_own(function() if capturing then stopCapture() end end)
	end
	if state then
		-- deferred so the toggle is returned before its callback runs; no popup on load
		task.defer(function()
			if not isOn() then return end
			safeCall(Window, ("Toggle '%s'"):format(tostring(el._name)), tocfg.Callback, true)
			startLoop()
		end)
	end
	return el
end

		function Tab:CreateStat(scfg)
			scfg = scfg or {}

			-- List view: compact bulleted rows in one element
			--   el:Set(name, value, color)   el:Remove(name)   el:Clear()
			if scfg.StatList or scfg.Statlist then
				local limit = math.max(1, math.floor(scfg.ListAmount or scfg.listAmount or 10))
				local list = newElement({ Kind = "Stat", Plain = true, Height = 0, AutoY = true })
				local holder = list.Instance
				create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Parent = holder })
				create("UIPadding", {
					PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2),
					PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = holder,
				})

				local rows, names, order = {}, {}, 0

				function list:Remove(name)
					name = tostring(name)
					if not rows[name] then return end
					rows[name].frame:Destroy()
					rows[name] = nil
					table.remove(names, table.find(names, name))
				end

				function list:Clear()
					while names[1] do self:Remove(names[1]) end
				end

				function list:Set(name, value, color)
					name = tostring(name)
					local item = rows[name]
					if not item then
						-- full: drop the oldest row to make room
						if #names >= limit then self:Remove(names[1]) end
						order += 1
						local frame = create("Frame", {
							BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 18),
							LayoutOrder = order, Parent = holder,
						})
						local function label(text, themeColor, x, width, align)
							return create("TextLabel", {
								BackgroundTransparency = 1, Text = text, FontFace = FONT_MAIN,
								TextColor3 = themeColor, TextSize = 13, TextXAlignment = align,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Position = x, Size = width, Parent = frame,
							})
						end
						local left, right = Enum.TextXAlignment.Left, Enum.TextXAlignment.Right
						label("•", Theme.Accent, UDim2.fromOffset(0, 0), UDim2.new(0, 10, 1, 0), left)
						label(name, Theme.SubText, UDim2.fromOffset(12, 0), UDim2.new(0.55, -12, 1, 0), left)
						item = {
							frame = frame,
							value = label("-", Theme.Text, UDim2.fromScale(0.55, 0), UDim2.fromScale(0.45, 1), right),
						}
						rows[name] = item
						table.insert(names, name)
					end
					if value ~= nil then item.value.Text = tostring(value) end
					if color then
						-- bound, so a theme change doesn't overwrite the custom color
						scope:Bind(item.value, "TextColor3", function() return color end)
						item.value.TextColor3 = color
					end
				end

				function list:Get(name)
					local item = rows[tostring(name)]
					return item and item.value.Text
				end

				return list
			end

			local el = newElement({ Kind = "Stat", Height = 30 })
			el:_addLabel({
				Text = scfg.Name or "Stat", TextColor3 = Theme.SubText,
				Size = UDim2.new(0.5, -10, 1, 0),
			})
			local valLbl = create("TextLabel", {
				BackgroundTransparency = 1, Text = tostring(scfg.Value or "-"),
				FontFace = FONT_TITLE, TextColor3 = Theme.Accent, TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -10, 0.5, 0),
				Size = UDim2.new(0.5, -10, 1, 0), Parent = el.Instance,
			})
			function el:Set(v) valLbl.Text = tostring(v) end
			function el:Get() return valLbl.Text end
			return el
		end

		function Tab:CreateSlider(slcfg)
			slcfg = slcfg or {}
			local min, max = slcfg.Min or 0, slcfg.Max or 100
			local inc = slcfg.Increment or 1
			local value = math.clamp(slcfg.Default or min, min, max)
			local el = newElement({ Kind = "Slider", Height = 42, Callback = slcfg.Callback })
			local row = el.Instance

			el:_addLabel({
				Text = slcfg.Name or "Slider", TextSize = 13,
				AnchorPoint = Vector2.new(0, 0), Position = UDim2.new(0, 10, 0, 4),
				Size = UDim2.new(1, -70, 0, 16),
			})

			-- Show only as many decimals as the increment has
			local decimals = 0
			while decimals < 6 and math.abs(inc * 10 ^ decimals - math.floor(inc * 10 ^ decimals + 0.5)) > 1e-6 do
				decimals += 1
			end
			local function format(n)
				return string.format("%." .. decimals .. "f", n)
			end

			local valBox = create("TextBox", {
				BackgroundColor3 = Theme.Secondary, BorderSizePixel = 0, Text = format(value),
				FontFace = FONT_TITLE, TextColor3 = Theme.Accent, TextSize = 11,
				ClearTextOnFocus = false, AnchorPoint = Vector2.new(1, 0),
				Position = UDim2.new(1, -10, 0, 3), Size = UDim2.fromOffset(52, 18), Parent = row,
			})
			corner(valBox, 4)
			local boxStroke = stroke(valBox, Theme.Stroke, STROKE_T)

			local track = create("Frame", {
				BackgroundColor3 = Theme.Off, AnchorPoint = Vector2.new(0, 0.5),
				Position = UDim2.new(0, 10, 1, -11), Size = UDim2.new(1, -20, 0, 6),
				BorderSizePixel = 0, Parent = row,
			})
			corner(track, 3)
			scope:Bind(track, "BackgroundColor3", "Off")

			local fill = create("Frame", {
				BackgroundColor3 = Theme.Accent, Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
				BorderSizePixel = 0, Parent = track,
			})
			corner(fill, 3)
			scope:Bind(fill, "BackgroundColor3", "Accent")

			local knob = create("Frame", {
				BackgroundColor3 = Theme.Knob, AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0),
				Size = UDim2.fromOffset(14, 14), BorderSizePixel = 0, ZIndex = 2, Parent = track,
			})
			corner(knob, 7)
			scope:Bind(knob, "BackgroundColor3", "Knob")

			local function apply(alpha, fire, onlyIfChanged)
				local raw = min + (max - min) * alpha
				local new = math.clamp(math.floor(raw / inc + 0.5) * inc, min, max)
				new = tonumber(string.format("%.10g", new)) -- no 0.30000000000000004
				if onlyIfChanged and new == value then fire = false end
				value = new
				local a = (max - min) == 0 and 0 or (value - min) / (max - min)
				fill.Size = UDim2.new(a, 0, 1, 0)
				knob.Position = UDim2.new(a, 0, 0.5, 0)
				valBox.Text = format(value)
				if fire then el:_fire(value) end
			end
			-- much larger click area than the thin bar, a little wider than it too
			local hit = create("TextButton", {
				Name = "SliderHit", Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 2, 1, -11),
				Size = UDim2.new(1, -4, 0, 20), ZIndex = 3, Parent = row,
			})
			local function grab(active)
				page.ScrollingEnabled = not active -- stops the page scrolling under your finger
				tween(knob, TI, { Size = UDim2.fromOffset(active and 16 or 14, active and 16 or 14) })
			end
			el:_own(bindDrag(hit, function(ax) apply(ax, true, true) end, track, grab))

			valBox.Focused:Connect(function()
				boxStroke.Transparency = 0.1
				task.defer(function() -- select all, so typing replaces the value
					if valBox:IsFocused() then
						valBox.CursorPosition = #valBox.Text + 1
						valBox.SelectionStart = 1
					end
				end)
			end)
			valBox.FocusLost:Connect(function()
				boxStroke.Transparency = STROKE_T
				local typed = tonumber((valBox.Text:gsub(",", ".")))
				-- ignore text, nan, locked sliders and unchanged values
				if not typed or typed ~= typed or el:IsLocked() or valBox.Text == format(value) then
					valBox.Text = format(value)
					return
				end
				el:Set(typed)
			end)

			function el:Set(v) apply((math.clamp(v, min, max) - min) / (max - min), true) end
			function el:Get() return value end
			return el
		end

		function Tab:CreateTextbox(txcfg)
			txcfg = txcfg or {}
			local el = newElement({ Kind = "Textbox", Height = 30, Callback = txcfg.Callback })
			local row = el.Instance

			el:_addLabel({ Text = txcfg.Name or "Textbox", Size = UDim2.new(0.4, -10, 1, 0) })

			local boxWrap = create("Frame", {
				BackgroundColor3 = Theme.Secondary, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -8, 0.5, 0), Size = UDim2.new(0, 0, 0, 22),
				AutomaticSize = Enum.AutomaticSize.X, ClipsDescendants = true,
				BorderSizePixel = 0, Parent = row,
			}, {
				create("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }),
			})
			corner(boxWrap, 5)
			local tbStroke = stroke(boxWrap, Theme.Stroke, STROKE_T)
			local tb = create("TextBox", {
				BackgroundTransparency = 1, Text = txcfg.Default or "",
				PlaceholderText = txcfg.Placeholder or "...", PlaceholderColor3 = Theme.SubText,
				FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 13,
				ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
				AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.new(0, 0, 1, 0), Parent = boxWrap,
			}, {
				create("UISizeConstraint", {
					MinSize = Vector2.new(txcfg.MinWidth or 56, 0),
					MaxSize = Vector2.new(txcfg.MaxWidth or 110, math.huge),
				}),
			})
			local focused = false
			scope:Bind(tbStroke, "Color", function(c) return focused and c.Accent or c.Stroke end)
			tb.Focused:Connect(function()
				focused = true
				scope:Update(tbStroke, "Color", TI)
				tween(tbStroke, TI, { Transparency = 0.2 })
			end)
			tb.FocusLost:Connect(function()
				focused = false
				scope:Update(tbStroke, "Color", TI)
				tween(tbStroke, TI, { Transparency = STROKE_T })
				el:_fire(tb.Text)
			end)

			function el:Set(t) tb.Text = t end
			function el:Get() return tb.Text end
			return el
		end

		function Tab:CreateColorPicker(ccfg)
			ccfg = ccfg or {}
			local color = ccfg.Default or Color3.fromRGB(255, 0, 0)
			local h, s, v = color:ToHSV()

			local el = newElement({ Kind = "ColorPicker", Height = 30, Callback = ccfg.Callback })
			local row = el.Instance
			row.ClipsDescendants = true

			local header = create("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), Parent = row })
			el:_addLabel({ Text = ccfg.Name or "Color", Size = UDim2.new(1, -60, 1, 0), Parent = header })
			local swatch = create("Frame", {
				BackgroundColor3 = color, AnchorPoint = Vector2.new(1, 0.5),
				Position = UDim2.new(1, -10, 0.5, 0), Size = UDim2.fromOffset(34, 18),
				BorderSizePixel = 0, Parent = header,
			})
			corner(swatch, 4); stroke(swatch, Theme.Stroke, 0.4)

			local body = create("Frame", {
				BackgroundTransparency = 1, Position = UDim2.new(0, 0, 0, 30),
				Size = UDim2.new(1, 0, 0, 130), Visible = false, Parent = row,
			})
			create("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), Parent = body })

			local sv = create("Frame", {
				BackgroundColor3 = Color3.fromHSV(h, 1, 1), Size = UDim2.new(1, -34, 1, 0),
				BorderSizePixel = 0, Parent = body,
			})
			corner(sv, 4)
			create("Frame", { BackgroundColor3 = Color3.new(1,1,1), Size = UDim2.new(1,0,1,0), BorderSizePixel = 0, Parent = sv }, {
				create("UIGradient", { Color = ColorSequence.new(Color3.new(1,1,1)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0,0), NumberSequenceKeypoint.new(1,1) }) }),
				create("UICorner", { CornerRadius = UDim.new(0,4) }),
			})
			create("Frame", { BackgroundColor3 = Color3.new(0,0,0), Size = UDim2.new(1,0,1,0), BorderSizePixel = 0, Parent = sv }, {
				create("UIGradient", { Rotation = 90, Color = ColorSequence.new(Color3.new(0,0,0)), Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0,1), NumberSequenceKeypoint.new(1,0) }) }),
				create("UICorner", { CornerRadius = UDim.new(0,4) }),
			})
			local svCursor = create("Frame", {
				BackgroundColor3 = Color3.new(1,1,1), AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(s, 0, 1 - v, 0), Size = UDim2.fromOffset(8, 8),
				BorderSizePixel = 0, ZIndex = 5, Parent = sv,
			})
			corner(svCursor, 4); stroke(svCursor, Color3.new(0,0,0), 0.2)

			local hue = create("Frame", {
				AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0),
				Size = UDim2.new(0, 22, 1, 0), BorderSizePixel = 0, Parent = body,
			})
			corner(hue, 4)
			create("UIGradient", {
				Rotation = 90,
				Color = ColorSequence.new({
					ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,0,0)),
					ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255,255,0)),
					ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0,255,0)),
					ColorSequenceKeypoint.new(0.50, Color3.fromRGB(0,255,255)),
					ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0,0,255)),
					ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255,0,255)),
					ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,0,0)),
				}),
				Parent = hue,
			})
			local hueCursor = create("Frame", {
				BackgroundColor3 = Color3.new(1,1,1), AnchorPoint = Vector2.new(0.5, 0.5),
				Position = UDim2.new(0.5, 0, h, 0), Size = UDim2.new(1, 4, 0, 4),
				BorderSizePixel = 0, ZIndex = 5, Parent = hue,
			})
			corner(hueCursor, 2); stroke(hueCursor, Color3.new(0,0,0), 0.2)

			local function refresh(fire)
				color = Color3.fromHSV(h, s, v)
				sv.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
				svCursor.Position = UDim2.new(s, 0, 1 - v, 0)
				hueCursor.Position = UDim2.new(0.5, 0, h, 0)
				swatch.BackgroundColor3 = color
				if fire then el:_fire(color) end
			end
			el:_own(bindDrag(sv, function(ax, ay) s = ax; v = 1 - ay; refresh(true) end))
			el:_own(bindDrag(hue, function(_, ay) h = ay; refresh(true) end))

			local open = false
			local function setOpen(state)
				open = state
				if open then body.Visible = true end
				tween(row, TI_S, { Size = UDim2.new(1, 0, 0, open and 166 or 30) })
				if not open then task.delay(0.12, function() if not open then body.Visible = false end end) end
			end
			header.Activated:Connect(function() setOpen(not open) end)
			el._onLock = function() if open then setOpen(false) end end

			function el:Set(c, silent) h, s, v = c:ToHSV(); refresh(not silent) end
			function el:Get() return color end
			return el
		end
local options = type(dcfg.Options) == "function" and dcfg.Options() or (dcfg.Options or {})
local	function Tab:CreateDropdown(dcfg)
	dcfg = dcfg or {}
	local options = dcfg.Options or {}
	local multi = dcfg.Multi or false
	local selected = {}
	if dcfg.Default then
		if type(dcfg.Default) == "table" then
			for _, d in dcfg.Default do selected[d] = true end
		else selected[dcfg.Default] = true end
	end

	local el = newElement({ Kind = "Dropdown", Height = 30, Callback = dcfg.Callback })
	local row = el.Instance
	row.ClipsDescendants = true

	local header = create("TextButton", { Text = "", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 30), Parent = row })
	el:_addLabel({
		Text = dcfg.Name or "Dropdown",
		TextTruncate = Enum.TextTruncate.AtEnd,
		Size = UDim2.new(0.5, -10, 1, 0),
		Parent = header,
	})
	local valLbl = create("TextLabel", {
		BackgroundTransparency = 1, Text = "",
		FontFace = FONT_MAIN, TextColor3 = Theme.SubText, TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
		AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -32, 0.5, 0),
		Size = UDim2.new(0.5, -42, 1, 0), Parent = header,
	})
	local chev = icon("chevron-small-down", 16, false, Theme.SubText)
	chev.AnchorPoint = Vector2.new(1, 0.5)
	chev.Position = UDim2.new(1, -10, 0.5, 0)
	chev.Parent = header

	local MAX_VISIBLE = dcfg.MaxVisible or 6
	local list = create("ScrollingFrame", {
		BackgroundTransparency = 1, BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 30),
		Size = UDim2.new(1, 0, 0, 0),
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollBarThickness = 2, ScrollBarImageColor3 = Theme.Stroke,
		Visible = false, Parent = row,
	}, {
		create("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }),
		create("UIPadding", { PaddingLeft = UDim.new(0,8), PaddingRight = UDim.new(0,8), PaddingBottom = UDim.new(0,8) }),
	})

	local function updateValLabel()
		local picked = {}
		for _, o in options do if selected[o] then table.insert(picked, o) end end
		valLbl.Text = #picked == 0 and "None" or table.concat(picked, ", ")
	end

	local optionBtns = {}
	local open = false
	local toggle -- assigned below; option buttons close the list through it

	local function rebuild()
		for _, b in optionBtns do b.btn:Destroy() end
		table.clear(optionBtns)
		for i, opt in options do
			local ob = create("TextButton", {
				Text = "", AutoButtonColor = false, BackgroundColor3 = Theme.Secondary,
				Size = UDim2.new(1, 0, 0, 28), LayoutOrder = i, BorderSizePixel = 0, Parent = list,
			})
			corner(ob, 5)
			local txt = create("TextLabel", {
				BackgroundTransparency = 1, Text = opt, FontFace = FONT_MAIN,
				TextColor3 = selected[opt] and Theme.Accent or Theme.SubText, TextSize = 13,
				TextXAlignment = Enum.TextXAlignment.Left, Position = UDim2.new(0, 8, 0, 0),
				Size = UDim2.new(1, -30, 1, 0), Parent = ob,
			})
			scope:Bind(txt, "TextColor3", function(c) return selected[opt] and c.Accent or c.SubText end)
			local check = icon("check", 14, false, Theme.Accent)
			check.AnchorPoint = Vector2.new(1, 0.5)
			check.Position = UDim2.new(1, -8, 0.5, 0)
			check.Visible = selected[opt] == true
			check.Parent = ob

			hoverable(scope, ob, ob, "BackgroundColor3", "Secondary", "ElementHover")
			ob.Activated:Connect(function()
				if multi then
					selected[opt] = not selected[opt]
				else
					table.clear(selected); selected[opt] = true
				end
				for _, b in optionBtns do
					local on = selected[b.opt] == true
					b.check.Visible = on
					scope:Update(b.txt, "TextColor3", TI)
				end
				updateValLabel()
				if multi then
					local out = {}
					for _, o in options do if selected[o] then table.insert(out, o) end end
					el:_fire(out)
				else
					el:_fire(opt)
				end
				if not multi then
					task.wait(0.05)
					toggle(false)
				end
			end)
			table.insert(optionBtns, { btn = ob, opt = opt, txt = txt, check = check })
		end
		updateValLabel()
	end

	local function openHeight()
		local n = math.min(#options, MAX_VISIBLE)
		if n == 0 then return 38 end
		return 30 + (n * 28) + ((n - 1) * 2) + 8
	end

	function toggle(force)
		if force ~= nil then open = force else open = not open end
		if open then list.Visible = true; list.Size = UDim2.new(1, 0, 0, openHeight() - 30) end
		tween(row, TI_S, { Size = UDim2.new(1, 0, 0, open and openHeight() or 30) })
		tween(chev, TI, { Rotation = open and 180 or 0 })
		if not open then task.delay(0.12, function() if not open then list.Visible = false end end) end
	end
	header.Activated:Connect(function() toggle() end)
	el._onLock = function() if open then toggle(false) end end

	function el:Refresh(newOpts)
		options = newOpts or options

		-- Drop any selected values that no longer exist in options
		local valid = {}
		for _, o in options do valid[o] = true end
		for k in pairs(selected) do
			if not valid[k] then
				selected[k] = nil
			end
		end

		rebuild()
		if open then toggle(true) end
	end
	function el:Set(val)
		table.clear(selected)
		if type(val) == "table" then for _, x in val do selected[x] = true end
		else selected[val] = true end
		rebuild()
	end
	function el:Get()
		local out = {}
		for _, o in options do if selected[o] then table.insert(out, o) end end
		return multi and out or out[1]
	end

	-- Optional auto-refresh loop
	if dcfg.Refresh then
		local interval = math.max(0.2, tonumber(dcfg.Refreshinterval) or 5)
		local alive = true
		row.AncestryChanged:Connect(function(_, parent)
			if not parent then alive = false end
		end)
		task.spawn(function()
			while alive and row.Parent do
				task.wait(interval)
				if not alive or not row.Parent then break end
				if type(dcfg.Options) == "function" then
					local ok, newOpts = pcall(dcfg.Options)
					if ok and type(newOpts) == "table" then
						el:Refresh(newOpts)
					end
				elseif type(dcfg.GetOptions) == "function" then
					local ok, newOpts = pcall(dcfg.GetOptions)
					if ok and type(newOpts) == "table" then
						el:Refresh(newOpts)
					end
				else
					el:Refresh(options)
				end
			end
		end)
	end

	rebuild()
	return el
end
		-- Keybind: Callback(key) runs on press. Esc cancels, Backspace clears.
		function Tab:CreateKeybind(kcfg)
			kcfg = kcfg or {}
			local key = kcfg.Default or Enum.KeyCode.Unknown
			local capturing = false
			local el = newElement({ Kind = "Keybind", Class = "TextButton", Height = 30, Callback = kcfg.Callback })
			local row = el.Instance

			el:_addLabel({ Text = kcfg.Name or "Keybind", Size = UDim2.new(1, -120, 1, 0) })
			local keyLbl = create("TextLabel", {
				BackgroundColor3 = Theme.Secondary, BorderSizePixel = 0,
				FontFace = FONT_TITLE, TextColor3 = Theme.Accent, TextSize = 12,
				AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -8, 0.5, 0),
				Size = UDim2.fromOffset(80, 20), TextTruncate = Enum.TextTruncate.AtEnd, Parent = row,
			})
			corner(keyLbl, 5)

			local function show()
				keyLbl.Text = capturing and "Press key..." or (key == Enum.KeyCode.Unknown and "None" or key.Name)
			end
			local function stopCapture()
				capturing = false
				task.defer(function() Window._capturing = false end)
				show()
			end

			function el:Set(newKey)
				if type(newKey) == "string" then newKey = Enum.KeyCode[newKey] end
				key = newKey or Enum.KeyCode.Unknown
				show()
			end
			function el:Get() return key end

			row.Activated:Connect(function()
				if el:IsLocked() or Window._capturing then return end
				capturing, Window._capturing = true, true
				show()
			end)
			el._onLock = function() if capturing then stopCapture() end end

			local conn = UserInputService.InputBegan:Connect(function(inp, gp)
				if inp.UserInputType ~= Enum.UserInputType.Keyboard then return end
				if capturing then
					if inp.KeyCode == Enum.KeyCode.Backspace then
						el:Set(Enum.KeyCode.Unknown)
					elseif inp.KeyCode ~= Enum.KeyCode.Escape then
						el:Set(inp.KeyCode)
					end
					stopCapture()
				elseif not gp and not Window._capturing and not el:IsLocked()
					and key ~= Enum.KeyCode.Unknown and inp.KeyCode == key then
					el:_fire(key)
				end
			end)
			el:_own(conn)
			el:_own(function() if capturing then stopCapture() end end)
			show()
			return el
		end

		-- Image: asset ID or a file in Mizzlib. el:Set(image) changes it.
		function Tab:CreateImage(icfg)
			icfg = type(icfg) == "table" and icfg or { Image = icfg }
			local el = newElement({ Kind = "Image", Height = icfg.Height or 120 })
			local picture = create("ImageLabel", {
				BackgroundTransparency = 1, Position = UDim2.fromOffset(4, 4),
				Size = UDim2.new(1, -8, 1, -8), ScaleType = icfg.ScaleType or Enum.ScaleType.Fit,
				Parent = el.Instance,
			})
			corner(picture, 4)
			local current
			function el:Set(image)
				current = image
				local id = resolveImage(image)
				if image and image ~= "" and not id then
					warn("[VaehzUI] Image not found: " .. tostring(image))
				end
				picture.Image = id or ""
			end
			function el:Get() return current end
			el:Set(icfg.Image)
			return el
		end

		function Tab:CreateThemeGrid(gcfg)
			gcfg = gcfg or {}
			local el = newElement({ Kind = "ThemeGrid", Plain = true, Height = 0, AutoY = true, Callback = gcfg.Callback })
			local row = el.Instance
			create("UIGridLayout", {
				CellSize = UDim2.new(1 / 3, -6, 0, 54), CellPadding = UDim2.fromOffset(8, 8),
				SortOrder = Enum.SortOrder.LayoutOrder, Parent = row,
			})
			create("UIPadding", {
				PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2),
				PaddingLeft = UDim.new(0, 2), PaddingRight = UDim.new(0, 2), Parent = row,
			})

			local cards = {}
			function el:Refresh()
				for _, card in cards do card:Destroy() end
				table.clear(cards)
				for i, name in ipairs(Library:GetThemes()) do
					local preset = Themes[name]
					local card = create("TextButton", {
						Text = "", AutoButtonColor = false, BackgroundColor3 = preset.Background,
						BorderSizePixel = 0, LayoutOrder = i, Parent = row,
					})
					corner(card, 6)
					create("TextLabel", {
						BackgroundTransparency = 1, Text = name, FontFace = FONT_TITLE,
						TextColor3 = preset.Text, TextSize = 13, TextTruncate = Enum.TextTruncate.AtEnd,
						TextXAlignment = Enum.TextXAlignment.Left,
						Position = UDim2.fromOffset(8, 6), Size = UDim2.new(1, -16, 0, 16), Parent = card,
					})
					for n, key in ipairs({ "Element", "Accent", "Text" }) do
						corner(create("Frame", {
							BackgroundColor3 = preset[key], BorderSizePixel = 0,
							Position = UDim2.new(0, 8 + (n - 1) * 20, 1, -22),
							Size = UDim2.fromOffset(14, 14), Parent = card,
						}), 7)
					end
					local edge = stroke(card, Theme.Stroke, 0.3)
					scope:Bind(edge, "Color", function(c) return matchTheme(c) == name and c.Accent or c.Stroke end)
					scope:Bind(edge, "Thickness", function(c) return matchTheme(c) == name and 2 or 1 end)
					card.Activated:Connect(function()
						Window:SetTheme(name)
						el:_fire(name)
					end)
					table.insert(cards, card)
				end
			end
			el:Refresh()
			local function onRegistered() el:Refresh() end
			table.insert(Library._themeListeners, onRegistered)
			el:_own(function()
				local i = table.find(Library._themeListeners, onRegistered)
				if i then table.remove(Library._themeListeners, i) end
			end)
			return el
		end

		------------------------------------------------------------
		-- Containers, Sections, Columns
		------------------------------------------------------------
		local ELEMENT_METHODS = {
			"CreateLabel", "CreateWarning", "CreateButton", "CreateStatList",
			"CreateToggle", "CreateStat", "CreateSlider", "CreateTextbox",
			"CreateColorPicker", "CreateDropdown", "CreateThemeGrid", "CreateKeybind", "CreateImage",
		}
		
		-- Elements whose value can be saved with the Flag option
		local FLAG_TYPES = {
			CreateToggle = { boolean = true }, CreateSlider = { number = true },
			CreateTextbox = { string = true }, CreateColorPicker = { Color3 = true },
			CreateDropdown = { string = true, number = true, table = true },
			CreateKeybind = { EnumItem = true },
		}

		local function decodeFlag(name, saved)
			if name == "CreateColorPicker" and type(saved) == "table" then
				local ok, color = pcall(Color3.fromHex, saved.color)
				saved = ok and color or nil
			elseif name == "CreateKeybind" and type(saved) == "string" then
				local ok, key = pcall(function() return Enum.KeyCode[saved] end)
				saved = ok and key or nil
			end
			if FLAG_TYPES[name][typeof(saved)] then return saved end
			return nil
		end

		-- Adds the Tooltip, Notification and Flag options to every element that takes a config table
		for _, name in ipairs(ELEMENT_METHODS) do
			local original = Tab[name]
			Tab[name] = function(self, ecfg, ...)
				local flag = type(ecfg) == "table" and FLAG_TYPES[name] and ecfg.Flag
				local saved
				if flag then
					saved = decodeFlag(name, Window._savedFlags[flag])
					if saved ~= nil then
						ecfg = table.clone(ecfg)
						ecfg.Default = saved
					end
				end

				local el = original(self, ecfg, ...)

				if flag then
					if Window.Flags[flag] then warn("[VaehzUI] Duplicate Flag: " .. tostring(flag)) end
					Window.Flags[flag] = el
					el._decode = function(value) return decodeFlag(name, value) end
					el._isToggle = name == "CreateToggle"
					el._fireOnLoad = name == "CreateTextbox" or name == "CreateDropdown"
					local fire, set = el._fire, el.Set
					local function changed()
						if Window._queueSave then Window._queueSave() end
					end
					function el:_fire(...) fire(self, ...); changed() end
					function el:Set(...) set(self, ...); changed() end

					-- run the callback with the restored value (toggles do this themselves)
					if saved ~= nil and name ~= "CreateToggle" and name ~= "CreateKeybind" then
						task.defer(function()
							if el._destroyed then return end
							safeCall(Window, ("%s '%s'"):format(el._kind, tostring(el._name)), ecfg.Callback, el:Get())
						end)
					end
				end

				if type(ecfg) == "table" then
					if ecfg.Tooltip then el:SetTooltip(ecfg.Tooltip) end
					-- set after creation, so a Default = true toggle doesn't pop up on load
					el._notification = ecfg.Notification
				end
				return el
			end
		end

		local makeContainer
		
		local function buildSection(parent, scfg)
			if type(scfg) == "string" then scfg = { Name = scfg } end
			scfg = scfg or {}
		
			local HEADER_H, PAD = 30, 8
			local open = scfg.Open ~= false
		
			Tab._orders[parent] = (Tab._orders[parent] or 0) + 1
		
			local holder = create("Frame", {
				BackgroundColor3 = Theme.Element,
				BorderSizePixel = 0,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = Tab._orders[parent],
				Parent = parent,
			}, {
				create("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }),
			})
			corner(holder, 6)
			stroke(holder, Theme.Stroke, STROKE_T)
		
			-- Header
			local header = create("TextButton", {
				Text = "", AutoButtonColor = false, BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, HEADER_H), LayoutOrder = 1, Parent = holder,
			})
		
			local hasIcon = scfg.Icon ~= nil and scfg.Icon ~= ""
			if hasIcon then
				local ic = icon(scfg.Icon, 16, false, Theme.SubText)
				ic.AnchorPoint = Vector2.new(0, 0.5)
				ic.Position = UDim2.new(0, 10, 0.5, 0)
				ic.Parent = header
			end
		
			local leftX = hasIcon and 34 or 12
			local titleLbl = create("TextLabel", {
				BackgroundTransparency = 1, Text = scfg.Name or "Section",
				FontFace = FONT_MAIN, TextColor3 = Theme.Text, TextSize = 14,
				TextXAlignment = Enum.TextXAlignment.Left,
				TextTruncate = Enum.TextTruncate.AtEnd,
				AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, leftX, 0.5, 0),
				Size = UDim2.new(1, -(leftX + 34), 1, 0), Parent = header,
			})
		
			local chev = icon("chevron-small-down", 16, false, Theme.SubText)
			chev.AnchorPoint = Vector2.new(0.5, 0.5)
			chev.Position = UDim2.new(1, -18, 0.5, 0)
			chev.Rotation = open and 180 or 0
			chev.Parent = header
		
			-- Body (clips + animated height)
			local body = create("Frame", {
				BackgroundTransparency = 1, ClipsDescendants = true,
				Size = UDim2.new(1, 0, 0, 0), LayoutOrder = 2, Parent = holder,
			})
			create("Frame", {
				BackgroundColor3 = Theme.StrokeDim, BackgroundTransparency = STROKE_T,
				BorderSizePixel = 0, Position = UDim2.new(0, PAD, 0, 0),
				Size = UDim2.new(1, -PAD * 2, 0, 1), Parent = body,
			})
			local content = create("Frame", {
				BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y, Parent = body,
			}, {
				create("UIPadding", {
					PaddingTop = UDim.new(0, PAD), PaddingBottom = UDim.new(0, PAD),
					PaddingLeft = UDim.new(0, PAD), PaddingRight = UDim.new(0, PAD),
				}),
			})
			local layout = create("UIListLayout", {
				Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder, Parent = content,
			})
		
			local function bodyHeight() return layout.AbsoluteContentSize.Y + PAD * 2 end
		
			local function setOpen(state, instant)
				open = state
				local size = UDim2.new(1, 0, 0, open and bodyHeight() or 0)
				local rot = open and 180 or 0
				if instant then
					body.Size = size
					chev.Rotation = rot
				else
					tween(body, TI_S, { Size = size })
					tween(chev, TI, { Rotation = rot })
				end
			end
		
			-- Keep an open section fitted as elements are added/removed/expanded
			layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
				if open then body.Size = UDim2.new(1, 0, 0, bodyHeight()) end
			end)
		
			header.Activated:Connect(function() setOpen(not open) end)
			hoverable(scope, header, chev, "TextColor3", "SubText", "Text")
			setOpen(open, true)
		
			local section = makeContainer(content)
			section.Instance = holder
			function section:Open() setOpen(true) end
			function section:Close() setOpen(false) end
			function section:Toggle() setOpen(not open) end
			function section:IsOpen() return open end
			function section:SetName(t) titleLbl.Text = tostring(t) end
			function section:SetVisible(v) holder.Visible = v ~= false end
			return section
		end
		
		-- A container exposes every Create* method but parents the result
		-- into its own frame instead of the tab page.
		function makeContainer(frame)
			local container = { Instance = frame }
			for _, name in ipairs(ELEMENT_METHODS) do
				container[name] = function(_, ...)
					local prev = Tab._parent
					Tab._parent = frame
					local ok, result = pcall(Tab[name], Tab, ...)
					Tab._parent = prev
					if not ok then error(result, 2) end
					return result
				end
			end
			function container:CreateSection(scfg)
				return buildSection(frame, scfg)
			end
			return container
		end
		
		-- Full-width section directly on the tab
		function Tab:CreateSection(scfg)
			return buildSection(Tab._parent or page, scfg)
		end
		
		-- Two side-by-side columns sharing the tab's scroller.
		-- Can be called more than once (e.g. columns, full-width section, columns).
		function Tab:CreateColumns()
			local GAP = 8
			Tab._orders[page] = (Tab._orders[page] or 0) + 1
		
			local holder = create("Frame", {
				BackgroundTransparency = 1,
				Size = UDim2.new(1, 0, 0, 0),
				AutomaticSize = Enum.AutomaticSize.Y,
				LayoutOrder = Tab._orders[page],
				Parent = page,
			}, {
				create("UIListLayout", {
					FillDirection = Enum.FillDirection.Horizontal,
					VerticalAlignment = Enum.VerticalAlignment.Top,
					Padding = UDim.new(0, GAP),
					SortOrder = Enum.SortOrder.LayoutOrder,
				}),
			})
		
			local function column(order)
				return create("Frame", {
					BackgroundTransparency = 1,
					Size = UDim2.new(0.5, -GAP / 2, 0, 0),
					AutomaticSize = Enum.AutomaticSize.Y,
					LayoutOrder = order,
					Parent = holder,
				}, {
					create("UIListLayout", {
						Padding = UDim.new(0, GAP),
						SortOrder = Enum.SortOrder.LayoutOrder,
					}),
				})
			end
		
			return makeContainer(column(1)), makeContainer(column(2))
		end

		return Tab
	end

	Window.Instance = BG

	-- One shared tooltip, parented to the ScreenGui so the window can't clip it
	tip = create("TextLabel", {
		Name = "Tooltip", Visible = false, ZIndex = 100, BorderSizePixel = 0,
		BackgroundColor3 = scope.refs.Secondary, TextColor3 = scope.refs.Text,
		FontFace = FONT_MAIN, TextSize = 12, TextWrapped = true,
		Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY,
		Parent = ScreenGui,
	}, {
		create("UISizeConstraint", { MaxSize = Vector2.new(240, math.huge) }),
		create("UIPadding", {
			PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6),
			PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
		}),
	})
	corner(tip, 5)
	stroke(tip, scope.refs.Stroke, 0.4)
	table.insert(Window._cleanups, function() tip:Destroy() end)

	------------------------------------------------------------
	-- Settings: persistence + page
	-- cfg.SaveSettings (default true), cfg.ConfigName
	------------------------------------------------------------
	local configName = tostring(cfg.ConfigName or cfg.Title or "default"):gsub("[^%w_%-]", "_")
	local oldFile = "VaehzUI_" .. configName .. ".json"
	local configFile = hasFolder and (FOLDER .. "/" .. configName .. ".json") or oldFile
	local canSave = cfg.SaveSettings ~= false and writefile ~= nil and readfile ~= nil and isfile ~= nil
	local themeChosen, keyChosen, savePending = false, false, false
	local positionChosen, backgroundChosen = false, false

	local function save()
		savePending = false
		if not canSave then return end
		local data = themeChosen and encodeTheme(scope.colors) or {}
		if keyChosen then data.key = currentToggleKey.Name end
		if positionChosen then data.position = Window.NotificationPosition end
		if Window._sizeChosen then data.size = { WIN_W, WIN_H } end
		for flag, el in Window.Flags do
			local v = el:Get()
			if typeof(v) == "Color3" then
				v = { color = v:ToHex() }
			elseif typeof(v) == "EnumItem" then
				v = v.Name
			end
			Window._savedFlags[flag] = v
		end
		data.flags = Window._savedFlags
		if backgroundChosen then
			data.background, data.backgroundTransparency = Window._bgImage, Window._bgTransparency
		end
		pcall(function() writefile(configFile, HttpService:JSONEncode(data)) end)
	end
	local function queueSave()
		if savePending then return end
		savePending = true
		task.delay(0.5, function() if savePending then save() end end)
	end
	Window._queueSave = queueSave
	table.insert(Window._cleanups, function() if savePending then save() end end)

	if canSave then
		pcall(function() -- copy a save from before the folder existed
			if configFile ~= oldFile and not isfile(configFile) and isfile(oldFile) then
				writefile(configFile, readfile(oldFile))
			end
		end)
		pcall(function()
			if not isfile(configFile) then return end
			local data = HttpService:JSONDecode(readfile(configFile))
			if type(data.flags) == "table" then Window._savedFlags = data.flags end
			if type(data.background) == "string" then
				Window:SetBackground(data.background, tonumber(data.backgroundTransparency))
				backgroundChosen = true
			end
			local size = data.size
			if type(size) == "table" and type(size[1]) == "number" and type(size[2]) == "number" then
				WIN_W, WIN_H = size[1], size[2]
				BG.Size = UDim2.fromOffset(WIN_W, WIN_H)
				Window._sizeChosen = true
			end
			local patch = decodeTheme(data)
			if patch then
				Window:SetTheme(patch, false)
				themeChosen = true
			end
			if NOTIFY_POSITIONS[data.position] then
				Window.NotificationPosition = data.position
				positionChosen = true
			end
			if data.key and Enum.KeyCode[data.key] then
				currentToggleKey = Enum.KeyCode[data.key]
				keyChosen = true
			end
		end)
	end

	function Window:SetToggleKey(key)
		currentToggleKey = key
		if onKeyBound then onKeyBound() end
	end

	----------------------------------------------------------------
	-- Script configs: named snapshots of every element with a Flag
	-- Saved in Mizzlib/configs/<game id>/<name>.json
	----------------------------------------------------------------
	local configDir = FOLDER .. "/configs/" .. tostring(game.GameId)
	local canConfig = hasFolder and writefile and readfile and isfile and listfiles and delfile

	local function configPath(name)
		name = tostring(name or ""):gsub("[^%w_%- ]", "_"):match("^%s*(.-)%s*$")
		if name == "" or not canConfig then return nil end
		return configDir .. "/" .. name .. ".json", name
	end

	pcall(function() -- copy configs saved under the old window-name folder
		local oldDir = FOLDER .. "/configs/" .. configName
		if not canConfig or isfolder(configDir) or not isfolder(oldDir) then return end
		makefolder(configDir)
		for _, path in listfiles(oldDir) do
			local file = path:match("([^/\\]+%.json)$")
			if file then writefile(configDir .. "/" .. file, readfile(oldDir .. "/" .. file)) end
		end
	end)

	function Window:ListConfigs()
		local names = {}
		pcall(function()
			for _, path in listfiles(configDir) do
				local name = path:match("([^/\\]+)%.json$")
				if name then table.insert(names, name) end
			end
		end)
		table.sort(names)
		return names
	end

	function Window:SaveConfig(name)
		local path = configPath(name)
		if not path then return false end
		return (pcall(function()
			for _, dir in { FOLDER .. "/configs", configDir } do
				if not isfolder(dir) then makefolder(dir) end
			end
			local values = {}
			for flag, el in Window.Flags do
				local v = el:Get()
				if typeof(v) == "Color3" then
					v = { color = v:ToHex() }
				elseif typeof(v) == "EnumItem" then
					v = v.Name
				end
				values[flag] = v
			end
			writefile(path, HttpService:JSONEncode(values))
		end))
	end

	function Window:LoadConfig(name)
		local path = configPath(name)
		if not path then return false end
		local ok, values = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
		if not ok or type(values) ~= "table" then return false end
		for flag, el in Window.Flags do
			local value
			if values[flag] ~= nil then value = el._decode(values[flag]) end
			-- leave toggles alone if they already match, so nothing runs twice
			if value ~= nil and not (el._isToggle and el:Get() == value) then
				task.spawn(function()
					el:Set(value)
					if el._fireOnLoad then el:_fire(el:Get()) end
				end)
			end
		end
		return true
	end

	function Window:DeleteConfig(name)
		local path = configPath(name)
		if not path or not isfile(path) then return false end
		return (pcall(delfile, path))
	end

	local settings, panel
	local imageBox, fadeSlider

	-- Floating settings window with its own title bar and close button
	local function setPanel(open)
		Window._panelOpen = open
		panel.Visible = open and not hidden
	end

	local function buildPanel()
		local screen = ScreenGui.AbsoluteSize
		panel = create("CanvasGroup", {
			Name = "SettingsWindow", Active = true, Visible = false,
			AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 40, 0.5, 20),
			Size = UDim2.fromOffset(math.min(520, screen.X - 20), math.min(400, screen.Y - 80)),
			BackgroundColor3 = scope.refs.Background, BackgroundTransparency = 0.2, BorderSizePixel = 0, Parent = ScreenGui,
		})
		corner(panel, 8)
		stroke(panel, scope.refs.Stroke, STROKE_T)

		local bar = create("Frame", {
			Active = true, BackgroundColor3 = scope.refs.Header, BorderSizePixel = 0,
			BackgroundTransparency = 0.35, Size = UDim2.new(1, 0, 0, 38), Parent = panel,
		})
		local tabBar = create("Frame", {
			BackgroundTransparency = 1, AnchorPoint = Vector2.new(0.5, 0),
			Position = UDim2.fromScale(0.5, 0), Size = UDim2.new(1, -72, 1, 0), Parent = bar,
		}, {
			create("UIListLayout", {
				FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8),
				HorizontalAlignment = Enum.HorizontalAlignment.Center,
				VerticalAlignment = Enum.VerticalAlignment.Center,
				SortOrder = Enum.SortOrder.LayoutOrder,
			}),
		})
		local close = create("TextButton", {
			Text = "", AutoButtonColor = false, BackgroundColor3 = scope.refs.Element,
			AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -6, 0.5, 0),
			Size = UDim2.fromOffset(26, 26), Parent = bar,
		})
		corner(close, 6)
		local x = icon("x", 14, false, scope.refs.SubText)
		x.AnchorPoint = Vector2.new(0.5, 0.5)
		x.Position = UDim2.fromScale(0.5, 0.5)
		x.Parent = close
		close.Activated:Connect(function() setPanel(false) end)

		local holder = create("Frame", {
			BackgroundTransparency = 1, Position = UDim2.fromOffset(0, 38),
			Size = UDim2.new(1, 0, 1, -38), Parent = panel,
		})

		Window._panel = panel
		table.insert(Window._cleanups, makeDraggable(panel, bar))
		table.insert(Window._cleanups, function() panel:Destroy() end)
		return holder, tabBar
	end

	-- One header button per settings page. Change the icon names here.
	local function buildPages()
		local holder, tabBar = buildPanel()
		local pages, current = {}, nil
		for i, iconName in { "palette", "image", "save", "settings" } do
			local page = Window:CreateTab({ Name = iconName, Parent = holder })
			local button = create("TextButton", {
				Text = "", AutoButtonColor = false, BackgroundColor3 = scope.refs.Element,
				BackgroundTransparency = 1, Size = UDim2.fromOffset(40, 28),
				LayoutOrder = i, Parent = tabBar,
			})
			corner(button, 6)
			local glyph = icon(iconName, 18, false, scope.refs.SubText)
			glyph.AnchorPoint = Vector2.new(0.5, 0.5)
			glyph.Position = UDim2.fromScale(0.5, 0.5)
			glyph.Parent = button
			scope:Bind(glyph, "TextColor3", function(c) return current == i and c.Accent or c.SubText end)
			pages[i] = { tab = page, button = button, glyph = glyph }
		end
		local function show(index)
			current = index
			for i, entry in pages do
				entry.tab._wrap.Visible = i == index
				entry.button.BackgroundTransparency = i == index and 0.3 or 1
				scope:Update(entry.glyph, "TextColor3", TI)
			end
		end
		for i, entry in pages do
			entry.button.Activated:Connect(function() show(i) end)
		end
		show(1)
		return pages[1].tab, pages[2].tab, pages[3].tab, pages[4].tab
	end

	local function buildSettings()
		local looks, backdropPage, configPage, generalPage = buildPages()
		settings = looks
		local left, right = looks:CreateColumns()

		local themes = left:CreateSection({ Name = "Theme" })
		themes:CreateThemeGrid({ Callback = function()
			themeChosen = true
			queueSave()
		end })
		local accent = themes:CreateColorPicker({
			Name = "Accent color", Default = scope.colors.Accent,
			Callback = function(color)
				Window:SetAccent(color, false)
				themeChosen = true
				queueSave()
			end,
		})
		accent:_own(Window:OnThemeChanged(function(colors)
			if accent:Get() ~= colors.Accent then accent:Set(colors.Accent, true) end
		end))

		local background = backdropPage:CreateSection({ Name = "Background", Open = false })
		background:CreateLabel("Put pictures in the Mizzlib folder, then type the file name (or an asset ID).")
		imageBox = background:CreateTextbox({ Name = "Image", Default = Window._bgImage or "",
			Placeholder = "picture.png", MaxWidth = 130, Callback = function(text)
				if text == (Window._bgImage or "") then return end
				if Window:SetBackground(text, Window._bgTransparency) then
					backgroundChosen = true
					queueSave()
				else
					Window:Notify({ Type = "Error", Content = "Image not found" })
				end
			end })
		fadeSlider = background:CreateSlider({ Name = "Image transparency", Min = 0, Max = 1,
			Increment = 0.05, Default = Window._bgTransparency or 0.6, Callback = function(value)
				Window:SetBackground(Window._bgImage, value)
				backgroundChosen = true
				queueSave()
			end })
		background:CreateSlider({ Name = "Header and sidebar transparency", Min = 0, Max = 1,
			Increment = 0.05, Default = scope.colors.SidebarTransparency, Callback = function(value)
				Window:SetTheme({ HeaderTransparency = value, SidebarTransparency = value }, false)
				themeChosen = true
				queueSave()
			end })
		background:CreateButton({ Name = "Remove picture", Callback = function()
			Window:SetBackground(nil)
			imageBox:Set("")
			backgroundChosen = true
			queueSave()
		end })

		local share = right:CreateSection({ Name = "Share theme", Open = false })
		share:CreateButton({ Name = "Copy theme code", Callback = function()
			local code = HttpService:JSONEncode(encodeTheme(scope.colors))
			if setClipboard then
				setClipboard(code)
				Window:Notify({ Type = "Success", Content = "Theme code copied" })
			else
				print(code)
				Window:Notify({ Type = "Warning", Content = "No clipboard, printed to console" })
			end
		end })
		local box
		box = share:CreateTextbox({ Name = "Import code", Placeholder = "Paste here", MaxWidth = 130, Callback = function(text)
			if text == "" then return end
			local ok, data = pcall(HttpService.JSONDecode, HttpService, text)
			local patch = ok and decodeTheme(data)
			if patch then
				Window:SetTheme(patch)
				themeChosen = true
				queueSave()
				box:Set("")
				Window:Notify({ Type = "Success", Content = "Theme imported" })
			else
				Window:Notify({ Type = "Error", Content = "Invalid theme code" })
			end
		end })

		local general = generalPage:CreateSection({ Name = "General" })
		local keyButton
		local function keyText() return "Toggle key: " .. currentToggleKey.Name end
		keyButton = general:CreateButton({ Name = keyText(), Callback = function()
			bindingKey = true
			keyButton:SetName("Press a key (Esc cancels)")
		end })
		onKeyBound = function()
			keyButton:SetName(keyText())
			keyChosen = true
			queueSave()
		end
		local positionPicker = general:CreateDropdown({
			Name = "Notification position",
			Options = { "TopLeft", "TopCenter", "TopRight", "BottomLeft", "BottomCenter", "BottomRight" },
			Default = Window.NotificationPosition or Library.NotificationPosition,
			Callback = function(position)
				Window.NotificationPosition = position
				positionChosen = true
				queueSave()
				Window:Notify({ Title = "Notifications", Content = "Popups will appear here" })
			end,
		})
		general:CreateButton({ Name = "Reset to defaults", Callback = function()
			Window:ResetTheme(false)
			if cfg.Theme ~= nil then Window:SetTheme(cfg.Theme, false) end
			if cfg.Accent then Window:SetAccent(cfg.Accent, false) end
			currentToggleKey, bindingKey = defaultKey, false
			keyButton:SetName(keyText())
			themeChosen, keyChosen, savePending = false, false, false
			Window.NotificationPosition, positionChosen = cfg.NotificationPosition, false
			positionPicker:Set(cfg.NotificationPosition or Library.NotificationPosition)
			WIN_W, WIN_H, Window._sizeChosen = winSize.X, winSize.Y, false
			BG.Size = UDim2.fromOffset(WIN_W, WIN_H)
			Window:SetBackground(cfg.Background, cfg.BackgroundImageTransparency)
			imageBox:Set(Window._bgImage)
			fadeSlider:Set(Window._bgTransparency)
			backgroundChosen = false
			save() -- keeps the saved element values
			Window:Notify({ Type = "Success", Content = "Settings reset" })
		end })

		local configs = configPage:CreateSection({ Name = "Script configs" })
		if not canConfig then
			configs:CreateLabel("Your executor is missing the file functions configs need.")
			return
		end
		local nameBox = configs:CreateTextbox({ Name = "Name", Placeholder = "New config", MaxWidth = 130 })
		local saved = configs:CreateDropdown({ Name = "Saved", Options = Window:ListConfigs() })

		local function report(ok, done)
			Window:Notify({ Type = ok and "Success" or "Error",
				Content = ok and done or "Type a name or pick a saved config" })
		end
		configs:CreateButton({ Name = "Save", Callback = function()
			-- an empty name box overwrites the selected config
			local typed = nameBox:Get()
			local _, name = configPath(typed ~= "" and typed or saved:Get())
			local ok = name ~= nil and Window:SaveConfig(name)
			if ok then
				saved:Refresh(Window:ListConfigs())
				saved:Set(name)
				nameBox:Set("")
			end
			report(ok, "Config saved")
		end })
		configs:CreateButton({ Name = "Load", Callback = function()
			report(saved:Get() ~= nil and Window:LoadConfig(saved:Get()), "Config loaded")
		end })
		configs:CreateButton({ Name = "Delete", Callback = function()
			local ok = saved:Get() ~= nil and Window:DeleteConfig(saved:Get())
			if ok then saved:Refresh(Window:ListConfigs()) end
			report(ok, "Config deleted")
		end })
		configs:CreateButton({ Name = "Refresh list", Callback = function()
			saved:Refresh(Window:ListConfigs())
		end })
	end

	settingsBtn.Activated:Connect(function()
		if not settings then
			buildSettings()
			-- let the panel show through rows and sections too
			for _, obj in panel:GetDescendants() do
				if (obj:IsA("Frame") or obj:IsA("TextButton")) and obj.Size.X.Scale == 1
					and obj:FindFirstChildOfClass("UIStroke") then
					obj.BackgroundTransparency = 0.35
				end
			end
		end
		setPanel(not Window._panelOpen)
	end)

	table.insert(Library._windows, Window)
	return Window
end


----------------------------------------------------------------------
-- Public Theme API
----------------------------------------------------------------------
Library.Theme = GlobalScope.colors
Library.DefaultTheme = cloneTheme(DefaultTheme)
Library.Themes = Themes

function Library:RegisterTheme(name, theme)
	if type(name) ~= "string" or type(theme) ~= "table" then return false end
	Themes[name] = applyTheme(DefaultTheme, theme)
	for _, fn in table.clone(Library._themeListeners) do task.spawn(fn) end
	return true
end

function Library:ResetTheme(animate)
	GlobalScope:Apply(DefaultTheme, animate ~= false, true)
	for _, win in Library._windows do win:ResetTheme(animate) end
end

function Library:GetThemes()
	local names = {}
	for name in pairs(Themes) do table.insert(names, name) end
	table.sort(names)
	return names
end

function Library:GetTheme()
	return cloneTheme(GlobalScope.colors)
end

function Library:SetTheme(input, animate)
	local patch = resolveThemeInput(input)
	if not patch then return false end
	animate = animate ~= false

	GlobalScope:Apply(patch, animate)
	for _, win in Library._windows do
		local filtered = {}
		for key, value in pairs(patch) do
			if not win._overrides[key] then filtered[key] = value end
		end
		win._scope:Apply(filtered, animate)
	end
	return true
end

function Library:SetAccent(color, animate)
	return Library:SetTheme({ Accent = color }, animate)
end

function Library:OnThemeChanged(fn)
	return GlobalScope:Connect(fn)
end

function Library:Destroy()
	for _, n in table.clone(activeNotifs) do n:Dismiss() end
	for _, win in table.clone(Library._windows) do win:_cleanup() end
	table.clear(Library._windows)
	ScreenGui:Destroy()
end

return Library
