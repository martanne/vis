local original = vis.win
local windows = {}
for _ = 1, 2 do
	vis:command('open')
	vis.win.file:insert(0, 'abc\n')
end
for win in vis:windows() do
	table.insert(windows, win)
end

describe("window navigation", function()
	before_each(function()
		vis.count = nil
		for _, win in ipairs(windows) do
			win.selection.pos = 0
		end
		vis.win = windows[1]
	end)

	for _, key in ipairs({'h', 'j', 'k', 'l'}) do
		local direction = (key == 'j' or key == 'l') and 1 or -1
		for _, count in ipairs({'', '1', '2', '3', '7', '12'}) do
			local keys = count..'<C-w>'..key
			it(keys, function()
				local steps = tonumber(count) or 1
				local expected = windows[(direction * steps) % #windows + 1]
				vis:feedkeys(keys)
				assert.are.equal(expected, vis.win)
				assert.are.equal(nil, vis.count)
				vis:feedkeys('l')
				assert.are.equal(1, vis.win.selection.pos)
			end)
		end
	end
end)

vis.win = original
for _, win in ipairs(windows) do
	if win ~= original then
		win:close(true)
	end
end

describe("single window navigation", function()
	before_each(function()
		vis.count = nil
		original.selection.pos = 0
	end)

	for _, key in ipairs({'h', 'j', 'k', 'l'}) do
		it('3<C-w>'..key, function()
			vis:feedkeys('3<C-w>'..key)
			assert.are.equal(original, vis.win)
			assert.are.equal(nil, vis.count)
			vis:feedkeys('l')
			assert.are.equal(1, original.selection.pos)
		end)
	end
end)
