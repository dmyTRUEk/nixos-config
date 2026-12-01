-- src: chatgpt

local ns = vim.api.nvim_create_namespace('bqn_eval')

local function eval()
	local buf = vim.api.nvim_get_current_buf()
	local row = vim.api.nvim_win_get_cursor(0)[1]

	local code = table.concat(
		vim.api.nvim_buf_get_lines(buf, 0, row, false),
		'\n'
	)

	local result = vim.system(
		{ 'bqn', '-p', code },
		{
			text = true,
			cwd = vim.fn.expand('%:p:h'),
		}
	):wait()

	local output = result.code == 0
	and result.stdout
	or result.stderr

	local hl = result.code == 0
	and 'Comment'
	or 'DiagnosticError'

	local lines = vim.split(
		vim.trim(output), '\n', { plain = true }
	)

	vim.api.nvim_buf_clear_namespace(buf, ns, 0, -1)

	vim.api.nvim_buf_set_extmark(buf, ns, row - 1, 0, {
		virt_lines = vim.tbl_map(function(line)
			return { { line, hl } }
		end, lines),
	})
	-- wrap virtual lines, should work in neovim 0.13
	-- vim.api.nvim_buf_set_extmark(
	-- 	buf, ns,
	-- 	vim.api.nvim_buf_line_count(buf) - 1, 0,
	-- 	{
	-- 		virt_lines_overflow = 'wrap',
	-- 		virt_lines = vim.tbl_map(function(line)
	-- 			return { { line, hl } }
	-- 		end, vim.split(vim.trim(output), '\n')),
	-- 	}
	-- )
end

vim.keymap.set('n', '<leader>v', eval, { buffer = true })

vim.keymap.set('n', '<leader>c', function()
	vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { buffer = true })

vim.api.nvim_create_autocmd('BufWritePost', {
	buffer = 0,
	callback = eval,
})
