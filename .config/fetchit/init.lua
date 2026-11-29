column_padding = 2

art = {
	source = "./logos/logo.txt"
}

function fetch()
	return {
		columns = {
			art.out,
			{
				color.red(user.name),
				"",
				color.yellow("os:"),
				color.green("cpu:"),
				color.cyan("gpu:"),
				color.blue("ram:"),
				color.magenta("uptime:"),
			},
			{
				"",
				"",
				string.lower(os.name),
				string.lower(cpu.name),
				string.lower(gpu.name),
				string.format("%.1fGB/%.1fGB (%.1f%%)", memory.used_gb, memory.total_gb, memory.percent),
				string.lower(uptime.pretty),
			}
		}
	}
end
