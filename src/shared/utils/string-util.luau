const function solvePath(input: string): Instance?
	local currentDirectory: Instance? = nil

	const function getDirectory(instance: Instance, next: string): Instance?
		const nextDirectory = instance:FindFirstChild(next)

		if not nextDirectory then
			error(`failed to fetch directory for {input} stopped on {next}`)
			return nil
		end

		return nextDirectory
	end

	for word in string.gmatch(input, '%a+') do
		if not currentDirectory then
			currentDirectory = getDirectory(game, word)
			continue
		end

		const nextDirectory = getDirectory(currentDirectory, word)

		currentDirectory = nextDirectory
	end

	return currentDirectory
end

return {
	solvePath = solvePath,
}
