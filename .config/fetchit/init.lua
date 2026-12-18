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
				color.red("┌── Software"),
				color.yellow("├─ os:"),
				color.green("├─ ram:"),
				color.cyan("└─ shell:"),
				color.blue("┌── Hardware"),
				color.magenta("├─ cpu:"),
				color.red("├─ gpu:"),
				color.yellow("└─ kernel:"),
			},
			{
				"",
				"",
				"",
				string.lower(os.name),
				string.format("%.1fGB/%.1fGB (%.1f%%)", memory.used_gb, memory.total_gb, memory.percent),
				string.lower(shell.name),
				"",
				string.lower(cpu.name),
				string.lower(gpu.name),
				string.lower(kernel.release),
			}
		}
	}
end
