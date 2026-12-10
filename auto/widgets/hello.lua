if false then return end

local GNUI = require("lib.GNUI.init")
local screen = GNUI.getScreen()

local widget = screen:parse{
	style = "opaque",
	layout = "VERTICAL",
	padding = vec(5,5,5,5),
	pos = client:getScaledWindowSize() / 2 - vec(100,100),
	size = vec(200,0),
	sizing = {"FIXED","FIT"},
	
	gap = 10,
	
	{
		{
			text="Welcome to GNUI!",
			textScale=2
		},
		{
			text="Welcome to the GNUI avatar template! this contains all that is needed to play around with GNUI",
			textScale=1,
			wrapText=true,
			sizing={"FILL","FIT"}
		},
		{
			text="check auto/widgets for the UI user generated code",
			textScale=1,
			wrapText=true,
			sizing={"FILL","FIT"}
		},
		
		{
			text="for the GNUI code, its in lib/GNUI",
			textScale=1,
			wrapText=true,
			sizing={"FILL","FIT"}
		},
		
		{
			type="button",
			text="Count 0",
			name="BtnCount"
		},
		
		
		{
			text="GNUI heavily relies on GS Vscode Docs and Sumneko Lua Extension, please have both installed!",
			textScale=1,
			wrapText=true,
			sizing={"FILL","FIT"}
		},
	}
}


local btn = widget:getChild("BtnCount")
---@cast btn GNUI.Widget.Button

local i = 0
btn.PRESSED:register(function ()
	btn:setText("Count " .. i)
	i = i + 1
end)