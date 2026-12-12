local hsluv = require("nordic_night.utils.hsluv")

local M = {}

---@param hex_str string
local hex_to_rgb = function(hex_str)
	local hex = "[abcdef0-9][abcdef0-9]"
	local pat = "^#(" .. hex .. ")(" .. hex .. ")(" .. hex .. ")$"
	hex_str = string.lower(hex_str)

	assert(string.find(hex_str, pat) ~= nil, "hex_to_rgb: invalid hex_str: " .. tostring(hex_str))

	local red, green, blue = string.match(hex_str, pat)
	return { tonumber(red, 16), tonumber(green, 16), tonumber(blue, 16) }
end

local rgb_to_hex = function(rgb)
	local hexadecimal = "#"

	for _, value in pairs(rgb) do
		local hex = ""

		while value > 0 do
			local index = math.fmod(value, 16) + 1
			value = math.floor(value / 16)
			hex = string.sub(hsluv.hexChars, index, index) .. hex
		end

		if string.len(hex) == 0 then
			hex = "00"
		elseif string.len(hex) == 1 then
			hex = "0" .. hex
		end

		hexadecimal = hexadecimal .. hex
	end

	return hexadecimal
end

---@param hex_str string
---@param percentage number
function M.increase_saturation(hex_str, percentage)
	local rgb = hex_to_rgb(hex_str)

	local saturation_float = percentage

	table.sort(rgb)
	local rgb_intensity = {
		min = rgb[1] / 255,
		mid = rgb[2] / 255,
		max = rgb[3] / 255,
	}

	if rgb_intensity.max == rgb_intensity.min then
		-- all colors have same intensity, which means
		-- the original color is gray, so we can't change saturation.
		return hex_str
	end

	local new_intensities = {}
	new_intensities.max = rgb_intensity.max
	new_intensities.min = rgb_intensity.max * (1 - saturation_float)

	if rgb_intensity.mid == rgb_intensity.min then
		new_intensities.mid = new_intensities.min
	else
		local intensity_proportion = (rgb_intensity.max - rgb_intensity.mid) / (rgb_intensity.mid - rgb_intensity.min)
		new_intensities.mid = (intensity_proportion * new_intensities.min + rgb_intensity.max) / (intensity_proportion + 1)
	end

	for i, v in pairs(new_intensities) do
		new_intensities[i] = math.floor(v * 255)
	end
	table.sort(new_intensities)
	return (rgb_to_hex({ new_intensities.max, new_intensities.min, new_intensities.mid }))
end

---@param _fg string
---@param _bg string
---@param alpha number in [0, 1]
function M.blend(_fg, _bg, alpha)
	local bg = hex_to_rgb(_bg)
	local fg = hex_to_rgb(_fg)

	local blendChannel = function(i)
		local ret = (alpha * fg[i] + ((1 - alpha) * bg[i]))
		return math.floor(math.min(math.max(0, ret), 255) + 0.5)
	end

	return string.format("#%02X%02X%02X", blendChannel(1), blendChannel(2), blendChannel(3))
end

function M.vary_color(palettes, default)
	if palettes[vim.o.background] ~= nil then return palettes[vim.o.background] end
	return default
end

M.bg = "#000000"
M.fg = "#ffffff"
function M.darken(hex, amount, bg) return M.blend(hex, bg or M.bg, math.abs(amount)) end
function M.lighten(hex, amount, fg) return M.blend(hex, fg or M.fg, math.abs(amount)) end

function M.brighten(color, percentage)
	local hsl = hsluv.hex_to_hsluv(color)
	local larpSpace = 100 - hsl[3]
	if percentage < 0 then larpSpace = hsl[3] end
	hsl[3] = hsl[3] + larpSpace * percentage
	return hsluv.hsluv_to_hex(hsl)
end

return M
