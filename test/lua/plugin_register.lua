local plugin = {foo="bar"}

describe("plugin_register", function()
	it("register", function()
		local res = vis.plugin_register("foobar", plugin, "1.0")
		assert.are.same(res, true)
	end)

	it("get no version check", function()
		local p = vis.plugin("foobar")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get succ equal version check", function()
		local p = vis.plugin("foobar", "1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail equal version check", function()
		local p = vis.plugin("foobar", "2.0")
		assert.are.same(p, nil)
	end)

	it("get succ gt version check", function()
		local p = vis.plugin("foobar", ">0.1")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail gt version check", function()
		local p = vis.plugin("foobar", ">2.0")
		assert.are.same(p, nil)
	end)

	it("get succ ge version check", function()
		local p = vis.plugin("foobar", ">=1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail ge version check", function()
		local p = vis.plugin("foobar", ">=2.0")
		assert.are.same(p, nil)
	end)

	it("get succ lt version check", function()
		local p = vis.plugin("foobar", "<2.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail lt version check", function()
		local p = vis.plugin("foobar", "<1.0")
		assert.are.same(p, nil)
	end)

	it("get succ le version check", function()
		local p = vis.plugin("foobar", "<=1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail le version check", function()
		local p = vis.plugin("foobar", "<=0.1")
		assert.are.same(p, nil)
	end)
end)
