local path = "/tmp/two words.txt"
getmetatable(vis).pipe = function() return 0, path .. "\n" end

describe("filename completion", function()
	it("passes the selected path as one command argument", function()
		local args
		vis:command_register("capture", function(argv) args = argv end)
		vis:feedkeys(":capture <Tab><Enter>")
		assert.are.same({ [0] = "capture", path }, args)
	end)

	it("inserts the literal path in ordinary text", function()
		local pos = vis.win.selection.pos
		vis:feedkeys("i:o tw<C-x><C-o><Escape>")
		local text = ":o " .. path
		assert.are.equal(text, vis.win.file:content(pos, #text))
	end)
end)
