local Lighting =
	game:GetService("Lighting")

local function updateLighting()
	
	local currentTime = os.date("*t")
	
	local hours = currentTime.hour
	local minutes = currentTime.min
	local seconds = currentTime.sec
	
	local timeString = string.format("%02d:%02d:%02d", hours, minutes, seconds)
	
	Lighting.TimeOfDay = timeString
end

while true do
	updateLighting()
	task.wait(1)
end