-- 1. add in init.lua
-- 2. `:ShowAnnotations` !

vim.cmd("highlight AnnotationColor ctermfg=Green guifg=#00FF00")

local function show_annotations()
	local orig_bufnr = vim.api.nvim_get_current_buf()
	local lines = vim.api.nvim_buf_get_lines(orig_bufnr, 0, -1, false)

	local annotations = {}
	local line_map = {} -- For navigating, maps annotations -> line number

	for i, line in ipairs(lines) do
		local indent, data = line:match("^(%s*)#|%s*(.*)$")
		if indent and data then
			table.insert(annotations, indent .. data:gsub("|", "🔸"))
			table.insert(line_map, i)
		end
		-- end
	end

	local new_buf = vim.api.nvim_create_buf(false, true)

	vim.cmd("split")
	vim.api.nvim_win_set_buf(0, new_buf)

	vim.api.nvim_buf_set_option(new_buf, "buftype", "nofile")
	vim.api.nvim_buf_set_option(new_buf, "bufhidden", "wipe")
	vim.api.nvim_buf_set_option(new_buf, "swapfile", false)
	vim.api.nvim_buf_set_option(new_buf, "modifiable", true)
	vim.api.nvim_buf_set_option(new_buf, "foldmethod", "indent")
	vim.api.nvim_buf_set_option(new_buf, "foldlevel", 99)
	vim.api.nvim_buf_set_option(new_buf, "foldnestmax", 20)
	-- Insert annotations
	vim.api.nvim_buf_set_lines(new_buf, 0, -1, false, annotations)
	vim.api.nvim_buf_set_option(new_buf, "modifiable", false)

	-- Window options
	vim.wo.number = false
	vim.wo.relativenumber = false
	vim.wo.cursorline = false
	vim.wo.signcolumn = "no"

	local bufnr = vim.api.nvim_get_current_buf()
	vim.api.nvim_buf_add_highlight(bufnr, -1, "AnnotationColor", 0, 0, -1) -- highlights line 0 whole line

	vim.api.nvim_set_hl(0, "AnnotationColor", { fg = "#00FF00" })
	vim.fn.matchadd("AnnotationColor", [[\s\+\S\+\s*:]], 10, -1, { window = 0 })

	-- Cursor sync autocmd on CursorMoved in Annotations_buffer
	vim.api.nvim_create_autocmd("CursorMoved", {
		buffer = new_buf,
		callback = function()
			local cursor_pos = vim.api.nvim_win_get_cursor(0)
			local comment_line = cursor_pos[1]
			local orig_line = line_map[comment_line]

			if orig_line then
				local orig_win = vim.fn.bufwinid(orig_bufnr)
				if orig_win ~= -1 then
					vim.api.nvim_win_set_cursor(orig_win, { orig_line, 0 })
				else
					vim.api.nvim_buf_call(orig_bufnr, function()
						vim.api.nvim_win_set_cursor(0, { orig_line, 0 })
					end)
				end
			end
		end,
	})
end
vim.api.nvim_create_user_command("ShowAnnotations", show_annotations, {})
