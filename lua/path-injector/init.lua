--  lua/path-injector/init.lua
local M = {}

function M.save_and_add_path_comment()
	vim.cmd.write()

	-- [[ ИЗМЕНЕНИЕ ЗДЕСЬ ]]
	-- 1. Получаем ПОЛНЫЙ, абсолютный путь к файлу
	local full_path = vim.fn.expand("%:p")
	if full_path == "" then
		return
	end

	-- 2. Ищем корень проекта
	-- Neovim будет искать вверх по дереву каталогов один из этих файлов/папок.
	-- Вы можете дополнить этот список, если у вас есть другие маркеры проектов.
	local root_markers = { ".git", "package.json", "Makefile", "lazy-lock.json" }
	local project_root = vim.fs.root(0, root_markers)

	local relative_path
	if project_root then
		-- 3. Если корень найден, вычисляем относительный путь
		-- Мы добавляем системный разделитель пути ( / ) к концу корня, чтобы замена была корректной
		local separator = package.config:sub(1, 1)
		relative_path = full_path:gsub(vim.pesc(project_root .. separator), "", 1)
	else
		-- Если корень проекта не найден, возвращаемся к старому поведению
		relative_path = vim.fn.expand("%")
	end
	-- [[ КОНЕЦ ИЗМЕНЕНИЯ ]]

	local comment_string = vim.o.commentstring
	local comment_line = string.format(comment_string, " " .. relative_path)

	local first_line = vim.api.nvim_buf_get_lines(0, 0, 1, false)[1] or ""

	local pattern_start = string.gsub(string.format(comment_string, ""), "%%s", "")
	pattern_start = vim.pesc(pattern_start)

	if string.match(first_line, "^" .. pattern_start) then
		vim.api.nvim_buf_set_lines(0, 0, 1, false, { comment_line })
	else
		vim.api.nvim_buf_set_lines(0, 0, 0, false, { comment_line })
	end

	vim.cmd.write()

	vim.notify("Path Injector: Сохранено с относительным путем", vim.log.levels.INFO)
end

function M.setup()
	vim.keymap.set("n", "<leader><C-s>", function()
		M.save_and_add_path_comment()
	end, { desc = "Path Injector: Save with path" })
end

return M
