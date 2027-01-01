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

	it("get succ equal check", function()
		local p = vis.plugin("foobar", ">=1")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get succ implicit equal version check", function()
		local p = vis.plugin("foobar", "1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get succ explicit equal version check", function()
		local p = vis.plugin("foobar", "=1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail equal version check", function()
		local p = vis.plugin("foobar", "2.0")
		assert.are.same(nil, p)
	end)

	it("get succ gt version check", function()
		local p = vis.plugin("foobar", ">0.1")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail gt version check (major 2)", function()
		local p = vis.plugin("foobar", ">2.0")
		assert.are.same(nil, p)
	end)

	it("get fail gt version check (major 10)", function()
		local p = vis.plugin("foobar", ">10.0")
		assert.are.same(nil, p)
	end)

	it("get fail gt version check (minor number)", function()
		local p = vis.plugin("foobar", ">1.1")
		assert.are.same(nil, p)
	end)

	it("get succ ge version check", function()
		local p = vis.plugin("foobar", ">=1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail ge version check", function()
		local p = vis.plugin("foobar", ">=2.0")
		assert.are.same(nil, p)
	end)

	it("get succ lt version check", function()
		local p = vis.plugin("foobar", "<2.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail lt version check", function()
		local p = vis.plugin("foobar", "<1.0")
		assert.are.same(nil, p)
	end)

	it("get succ le version check", function()
		local p = vis.plugin("foobar", "<=1.0")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get succ le version check (only major)", function()
		local p = vis.plugin("foobar", "<=1")
		assert.are.same(plugin.foo, p.foo)
	end)

	it("get fail le version check", function()
		local p = vis.plugin("foobar", "<=0.1")
		assert.are.same(nil, p)
	end)
end)
