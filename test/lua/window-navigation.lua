local windows = {}
for _ = 1, 2 do
	assert(vis:command("open"))
	vis.win.file:insert(0, "abc\n")
end
for win in vis:windows() do
	table.insert(windows, win)
end
assert(#windows == 3)

for window_count = 3, 1, -1 do
	describe("window navigation: "..window_count.." windows", function()
		before_each(function()
			vis.count = nil
			for _, win in ipairs(windows) do
				win.selection.pos = 0
			end
			vis.win = windows[1]
		end)

		for _, key in ipairs({"h", "j", "k", "l"}) do
			local direction = (key == "j" or key == "l") and 1 or -1
			for _, count in ipairs({"", "1", "2", "3", "10"}) do
				local keys = count.."<C-w>"..key
				it(keys, function()
					local steps = tonumber(count) or 1
					local expected = windows[(direction * steps) % window_count + 1]
					vis:feedkeys(keys)
					assert.are.equal(expected, vis.win)
					assert.are.equal(nil, vis.count)
					vis:feedkeys("l")
					assert.are.equal(1, vis.win.selection.pos)
				end)
			end
		end
	end)

	if window_count > 1 then
		table.remove(windows, 1):close(true)
	end
end
