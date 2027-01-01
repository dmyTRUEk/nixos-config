----- dmyTRUEk's NeoVim config file -----

function print_table(table)
	print(vim.inspect(table))
end



--  NOTE: Must happen before plugins are loaded (otherwise wrong leader will be used)
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = true

vim.o.number = true -- line number
vim.o.relativenumber = true -- + relative line number

vim.o.cursorline = true -- highlight cursor line
--'cursorcolumn' -- highlight cursor column
--'termguicolors' -- ?
--'showmatch' -- shows matching brackets
vim.o.autochdir = true -- change current dir to file's dir (folder directory)
--'showcmd' -- ? show last command (if you pressed 'j' then 'j' will be showed)

--'incsearch',
--'hlsearch',

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

--'noexpandtab',
local TAB_SIZE = 4
vim.o.tabstop = TAB_SIZE -- size of tab used for "rendering"
vim.o.shiftwidth = TAB_SIZE -- size of tab used for << >> etc

-- Sets how neovim will display certain whitespace characters in the editor.
--  See `:help 'list'`
--  and `:help 'listchars'`
--
--  Notice listchars is set using `vim.opt` instead of `vim.o`.
--  It is very similar to `vim.o` but offers an interface for conveniently interacting with tables.
--   See `:help lua-options`
--   and `:help lua-options-guide`
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }


-- TODO: disable?
vim.o.linebreak = true -- wrap on words (wrap on chars in `breakat`)
vim.opt.diffopt:append('followwrap') -- enable wrapping in diff mode

-- Enable mouse mode, can be useful for resizing splits for example!
vim.o.mouse = 'a'

--vim_opt_disable 'modeline'

-- Sync clipboard between OS and Neovim.
--  Schedule the setting after `UiEnter` because it can increase startup-time.
--  Remove this option if you want your OS clipboard to remain independent.
--  See `:help 'clipboard'`
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

vim.o.encoding = 'utf-8'
-- vim.o.filetype = 'on'

-- TODO: remove?
vim.o.laststatus = 2 -- when/how to display status-bar: 0=never, 1={if > than 2 windows}, 2=always
vim.o.virtualedit = 'block'

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 15 -- TODO: use relative

--timeoutlen = 1000,
--ttimeoutlen = 0,

-- Increase mapped sequence wait time
vim.o.timeoutlen = 3000

vim.o.redrawtime = 10000 -- for giant files

-- vim.o.cmdheight = 0 -- TODO

-- use ukr in normal mode
langmap = [[йq,цw,уe,кr,еt,нy,гu,шi,щo,зp,х[,ї],фa,іs,вd,аf,пg,рh,оj,лk,дl,ж\;,є',яz,чx,сc,мv,иb,тn,ьm,б\,,ю.,ЙQ,ЦW,УE,КR,ЕT,НY,ГU,ШI,ЩO,ЗP,Х{,Ї},ФA,ІS,ВD,АF,ПG,РH,ОJ,ЛK,ДL,Ж:,Є",ЯZ,ЧX,СC,МV,ИB,ТN,ЬM,Б<,Ю>]]
-- brackets-braces swap #bbswap
langmap = langmap .. ',' .. '[{,]},{[,}]'
vim.o.langmap = langmap
vim.opt.langremap = false
-- vim.keymap.set({ 'n', 'x', 'o' }, '[', '{', { nowait = true })
-- vim.keymap.set({ 'n', 'x', 'o' }, ']', '}', { nowait = true })
-- vim.keymap.set({ 'n', 'x', 'o' }, '{', '[')
-- vim.keymap.set({ 'n', 'x', 'o' }, '}', ']')

-- Do/not show the mode, since it's already in the status line
vim.o.showmode = true

-- Enable break indent
vim.o.breakindent = true

-- Save undo history
vim.o.undofile = true

-- Keep signcolumn only if needed
vim.o.signcolumn = 'auto'

-- Decrease update time
vim.o.updatetime = 250

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- If performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
--vim.o.confirm = true

-- When substituting replace all occurances in a line by default
vim.o.gdefault = true

-- for git-auto-sync?
-- vim.o.autoread = true



vim.g.relative_scrolloff_percentage = 30
function set_relative_scrolloff(fraction)
	-- TODO
end





keymap = function(mode, keys, action, opts)
	local opts = opts or {}
	if type(keys) == 'table' then
		for _, k in ipairs(keys) do
			vim.keymap.set(mode, k, action, opts)
		end
	else
		vim.keymap.set(mode, keys, action, opts)
	end
end

keymap_n = function(keys, action, opts) keymap('n', keys, action, opts) end
--keymap_v = function(keys, action) keymap('v', keys, action) end
keymap_x = function(keys, action, opts) keymap('x', keys, action, opts) end
keymap_i = function(keys, action, opts) keymap('i', keys, action, opts) end
--keymap_nv = function(keys, action, opts) keymap_n(keys, action, opts) keymap_v(keys, action, opts) end
keymap_nx = function(keys, action, opts) keymap_n(keys, action, opts) keymap_x(keys, action, opts) end
keymap_n_cmd = function(keys, cmd, opts) keymap_n(keys, '<cmd>' .. cmd .. '<cr>', opts) end

keymap_swap_n = function(k1, k2) keymap_n(k1, k2) keymap_n(k2, k1) end
--keymap_swap_v = function(k1, k2) keymap_v(k1, k2) keymap_v(k2, k1) end
keymap_swap_x = function(k1, k2) keymap_x(k1, k2) keymap_x(k2, k1) end
--keymap_swap_nv = function(k1, k2) keymap_swap_n(k1, k2) keymap_swap_v(k1, k2) end
keymap_swap_nx = function(k1, k2) keymap_swap_n(k1, k2) keymap_swap_x(k1, k2) end



keymap_swap_nx('0', '^')
keymap_swap_nx("'", '`')

keymap_nx({'<c-j>', '<c-о>'}, '<c-d>zz') -- better move half-page down
keymap_nx({'<c-k>', '<c-л>'}, '<c-u>zz') -- better move half-page up
keymap_nx({'<c-m>', '<c-ь>'}, '%')
--keymap_nx('<c-/>', 'gc' or search?) -- TODO

-- src: `:h section`
--keymap_nx('[[', '?{<CR>w99[{')
--keymap_nx('][', '/}<CR>b99]}')
--keymap_nx(']]', 'j0[[%/{<CR>')
--keymap_nx('[]', 'k$][%?}<CR>')



keymap_n('Q', '') -- unmap ex mode
keymap_n({'U', 'Г'}, '<c-r>') -- better redo
keymap_n({'Y', 'Н'}, 'y$') -- better copy till end of line
keymap_n('-', '$') -- better $
keymap_n('_', 'g$')
keymap_n({'<c-p>', '<c-з>'}, '$p') -- paste at end of line
keymap_n({'<a-p>', '<a-з>'}, '^P') -- paste at begin of line

-- "fix" `h` & `l` motions:
keymap_n('ch', 'lc2h') keymap_n('cl', 'c2l')
keymap_n('dh', 'ld2h') keymap_n('dl', 'd2l')
keymap_n('yh', 'ly2h') keymap_n('yl', 'y2l')

-- "fix" `b` motion:
-- cb = 'cb<DEL>', TODO

-- `f` & `t` from end of line
-- keymap_n('gf', '$F')
-- keymap_n('gt', '$T')

-- work with function names:
keymap_n('cn', 'ct(') keymap_n('dn', 'dt(') keymap_n('yn', 'yt(')
keymap_n('cu', 'ct_') keymap_n('du', 'df_') keymap_n('yu', 'yt_')
keymap_n('c.', 'ct.') keymap_n('d.', 'dt.') keymap_n('y.', 'yt.')

keymap_n('c;', 'ct;')
keymap_n('d;', 'dt;')
keymap_n('y;', 'yt;')

keymap_n('<leader>;', 'm`A;<esc>``')
keymap_n('<leader>:', 'm`A:<esc>``')
keymap_n('<leader>,', 'm`A,<esc>``')
keymap_n({'<leader>.', '<leader>ю'}, 'm`A.<esc>``')
keymap_n({'<leader>e', '<leader>у'}, 'm`$x``')

-- TODO: make one more plugin? :3
-- my Change Current word with another (aka `viwy`):

-- `cc` is duplication of `S`, so we can use it for our purposes, so firstly we clearing it
keymap_n('cc', '')

-- map `cc<move>` to Change Current word with MOVE word
-- this solution is better than `df<space>f<space>p` because it might not work if
-- there is no space after second word (eg `,` `)` `\n` etc)

-- TODO?: figure out better way to do this, so it works at least for `f<symbol>` or even any move
-- TODO: fix it for ukr

-- here `|` means cursor position
keymap_n('ccw', 'yiwwviwp2bviwp') -- a|aa bbb -> bbb| aaa
keymap_n('ccW', 'yiWWviWp2BviWp') -- aaa.a|aa bbb.bbb -> bbb.bbb| aaa.aaa

keymap_n('ccb', 'yiwbviwpwviwp') -- aaa b|bb -> bbb aaa|
keymap_n('ccB', 'yiWBviWpWviWp') -- aaa.aaa bbb.b|bb -> bbb.bbb aaa.aaa|

keymap_n('cc2w', 'yiw2wviwp3bviwp')
keymap_n('cc2W', 'yiW2WviWp3BviWp')
keymap_n('cc2b', 'yiw2bviwp2wviwp')
keymap_n('cc2B', 'yiW2BviWp2WviWp')

keymap_n('cc3w', 'yiw3wviwp4bviwp')
keymap_n('cc3b', 'yiw3bviwp3wviwp')
keymap_n('cc3W', 'yiW3WviWp4BviWp')
keymap_n('cc3B', 'yiW3BviWp3WviWp')

keymap_n('<c-cr>', '<c-6>') -- goto to prev file(buffer?)

-- TODO?: add `zb` == `zw`: spelling bad/wrong

keymap_n('gm', '/<<<<<<<\\|=======\\|>>>>>>><cr>') -- TODO: only for `.diff` file?

keymap_n('пс', '<Plug>Commentary')
keymap_n('псс', '<Plug>CommentaryLine') -- comments (gcc)

keymap_n('<c-щ>', '<c-o>')
keymap_n('<c-ш>', '<c-i>')

-- Diagnostic keymaps
keymap_n('<leader>x', vim.diagnostic.setloclist) -- Open diagnostic quickfi[X] list

keymap_n('<down>', '<c-e>') -- move viewport down
keymap_n('<up>'  , '<c-y>') -- move viewport up

keymap_n('=p', '`[v`]=') -- indent last paste

keymap_n('dc', function()
	local start_pos = vim.api.nvim_win_get_cursor(0)
	local found = vim.fn.search('\\u', 'W')
	if found ~= 0 then
		local end_pos = vim.api.nvim_win_get_cursor(0)

		-- Go back to original position
		vim.api.nvim_win_set_cursor(0, start_pos)

		-- Start Visual mode to the end position
		vim.cmd('normal! v')

		-- Move cursor to match
		vim.api.nvim_win_set_cursor(0, end_pos)

		-- Move back one character to exclude the uppercase
		vim.cmd('normal! h')

		-- Delete selection without yanking
		vim.cmd('normal! "_d')
	end
end)
keymap_n('dC', function()
	local start_pos = vim.api.nvim_win_get_cursor(0)
	local found = vim.fn.search('\\u', 'bW')
	if found ~= 0 then
		local end_pos = vim.api.nvim_win_get_cursor(0)

		-- Go back to original position
		vim.api.nvim_win_set_cursor(0, start_pos)

		-- Start visual mode
		vim.cmd('normal! v')

		-- Go to match position
		vim.api.nvim_win_set_cursor(0, end_pos)

		-- Delete selection without yanking
		vim.cmd('normal! "_d')
	end
end)
-- TODO: move forward/backward to capital letter
--keymap_n('<c-f>c', function()
--	vim.fn.search('\\u', 'W')
--end)
--keymap_n('<c-f>C', function()
--	vim.fn.search('\\u', 'bW')
--end)

keymap_n({'<c-s>', '<c-і>'}, ':.,$s/') -- old:  :%s/  -- TODO: confirm (`/c`) by default

keymap_n({'gi', 'пш'}, "'^") -- goto place of last insert

--keymap_n('<cr>', '.')

keymap_n({'<a-a>', '<a-ф>'}, 'ga')

-- TODO: ctrl+tab or something swaps true->false, false->true

keymap_n({'<leader>z', '<leader>я'}, 'za') -- toggle fold/collapsed/expanded

keymap_n({'<a-h>', '<a-р>'}, '<<')
keymap_n({'<a-j>', '<a-о>'}, 'ddp==')
keymap_n({'<a-k>', '<a-л>'}, 'ddkP==')
keymap_n({'<a-l>', '<a-д>'}, '>>')

keymap_n('<c-a-p>', function()
	-- :RandomColorscheme
	local colorschemes = vim.fn.getcompletion('', 'color')
	-- math.randomseed(vim.uv.hrtime())
	local random_colorscheme = colorschemes[math.random(#colorschemes)]
	vim.cmd.colorscheme(random_colorscheme)
	print('Random colorscheme: ' .. random_colorscheme)
end)



keymap_n_cmd({'<leader>q', '<leader>й'}, 'q')
keymap_n_cmd({'<leader>Q', '<leader>Й'}, 'qa')
keymap_n_cmd({'<leader>w', '<leader>ц'}, 'w')
keymap_n_cmd({'<leader>W', '<leader>Ц'}, 'wa')
keymap_n_cmd({'<leader>a', '<leader>ф'}, 'wq')
keymap_n_cmd({'<leader>A', '<leader>Ф'}, 'wqa')

keymap_n_cmd({'<leader>h', '<leader>р'}, 'wincmd h')
keymap_n_cmd({'<leader>j', '<leader>о'}, 'wincmd j')
keymap_n_cmd({'<leader>k', '<leader>л'}, 'wincmd k')
keymap_n_cmd({'<leader>l', '<leader>д'}, 'wincmd l')

keymap_n_cmd({'<leader>H', '<leader>Р'}, 'wincmd H')
keymap_n_cmd({'<leader>J', '<leader>О'}, 'wincmd J')
keymap_n_cmd({'<leader>K', '<leader>Л'}, 'wincmd K')
keymap_n_cmd({'<leader>L', '<leader>Д'}, 'wincmd L')

keymap_n_cmd('<leader><leader>', 'wincmd p')

keymap_n_cmd({'<leader>S', '<leader>І'}, 'setlocal spell!')

--<leader>v :call ToggleHorizontalVerticalSplit() <cr>

keymap_n_cmd('<esc>', 'nohlsearch') -- TODO: also remove red "E486: Pattern not found"

-- for quickfix list:
keymap_n_cmd('<c-9>', 'cprev')
keymap_n_cmd('<c-0>', 'cnext')
keymap_n_cmd('<c-q>', 'cclose')

keymap_n_cmd({'<c-t>', '<c-е>'}, 'tabnext')
-- keymap_n_cmd({'<c-y>', '<c-н>'}, 'tabprev')

keymap_n_cmd({'<c-[>', '<c-х>'}, 'Gitsigns nav_hunk prev')
keymap_n_cmd({'<c-]>', '<c-ї>'}, 'Gitsigns nav_hunk next')
-- TODO: same for `nvim diff`



keymap_i({'<c-;>', '<c-ж>'}, '')
keymap_i({'<c-h>', '<c-р>'}, '<left>')
keymap_i({'<c-j>', '<c-о>'}, '<down>')
keymap_i({'<c-k>', '<c-л>'}, '<up>')
keymap_i({'<c-l>', '<c-д>'}, '<right>')

-- brackets-braces swap #bbswap
-- keymap_i('[', '[]<left>')
keymap_i(']', '{}<left>')
keymap_i('{', ']')
-- keymap_i('}', '}')



keymap_x('-', '$h') -- better $
---keymap_x({'S', 'І'}, ':sort<cr>') -- disabled here, enabled in the end #a484a5
keymap_x('<c-n>', ':norm 0')

keymap_x({'<a-h>', '<a-р>'}, '<gv')
keymap_x({'<a-l>', '<a-д>'}, '>gv')



keymap_x({'gp', 'пз'}, '"_c<C-r>0<esc>') -- paste without copy

keymap_x({'<a-j>', '<a-о>'}, "dpV']=V']")
keymap_x({'<a-k>', '<a-л>'}, "dkPV']=V']")





-- "custom" filetypes
vim.filetype.add({
	extension = {
		bqn = 'bqn',
		fut = 'futhark',
	},
})





local function enable_diff_wrap()
	if vim.wo.diff then
		vim.cmd('windo setlocal wrap linebreak')
	end
end

vim.api.nvim_create_autocmd('FileType', {
	desc = 'enable spelling in specified filetypes',
	pattern = {
		'gitcommit',
		'markdown', -- .md
		'tex',
		'text', -- .txt
		'typst', -- .typ
	},
	command = 'setlocal spell spelllang=uk,en'
})
--vim.api.nvim_create_autocmd({'BufEnter', 'BufLeave', 'BufWinEnter', 'BufWinLeave', 'WinNew', 'WinEnter', 'WinLeave', 'VimResized'}, {
--	callback = function()
--		--set_relative_scrolloff() -- TODO
--	end
--})
vim.api.nvim_create_autocmd('FileType', {
	desc = 'set tabs EVERYWHERE',
	pattern = '*',
	callback = function()
		vim.opt_local.expandtab = false
		vim.opt_local.tabstop = TAB_SIZE
		vim.opt_local.shiftwidth = TAB_SIZE
		--vim.opt_local.softtabstop = options.softtabstop
		--vim.opt_local.smarttab = true
	end
})
vim.api.nvim_create_autocmd('FileType', {
	desc = 'set tabs EVERYWHERE EXCEPT (tab = 2 spaces)',
	pattern = {
		'lean',
	},
	callback = function()
		vim.opt_local.expandtab = true
		vim.opt_local.tabstop = 2
		vim.opt_local.shiftwidth = 2
	end
})
vim.api.nvim_create_autocmd('FileType', {
	desc = 'set tabs EVERYWHERE EXCEPT (tab = 4 spaces)',
	pattern = {
		'futhark',
		'haskell',
		'kotlin',
	},
	callback = function()
		vim.opt_local.expandtab = true
		vim.opt_local.tabstop = 4
		vim.opt_local.shiftwidth = 4
	end
})
vim.api.nvim_create_autocmd('FileType', {
	desc = 'set up stuff for latex',
	pattern = 'tex',
	callback = function()
		-- TODO: refactor
		require 'dmytruek.latex_autos'
		vim.cmd('call SetupEverythingForLatex()')
		vim.opt_local.indentkeys:remove({ '(', ')', '{', '}', '[', ']', '&' })
	end
})
vim.api.nvim_create_autocmd('FileType', {
	pattern = {
		'markdown', -- .md
		'tex',
		'text', -- .txt
		'typst', -- .typ
	},
	callback = function()
		keymap_n({'j', 'о'}, 'gj')
		keymap_n({'k', 'л'}, 'gk')
		keymap_i({'<c-j>', '<c-о>'}, '<c-o>gj')
		keymap_i({'<c-k>', '<c-л>'}, '<c-o>gk')
	end
})
vim.api.nvim_create_autocmd('TextYankPost', {
	desc = 'Highlight when yanking (copying) text',
	group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
	callback = function()
		vim.hl.hl_op()
	end
})
vim.api.nvim_create_autocmd('WinEnter', {
	desc = 'minimize quickfix list window height',
	callback = function()
		local win = vim.api.nvim_get_current_win()
		vim.defer_fn(function()
			if vim.fn.getwininfo(win)[1].quickfix == 1 then
				local qf_list = vim.fn.getqflist()
				local qf_count = #qf_list
				local height = math.min(qf_count, 10)
				vim.api.nvim_win_set_height(win, height)
			end
		end, 10)
	end
})
vim.api.nvim_create_autocmd('FileType', {
	desc = 'set light kanagawa theme for docs (latex, typst)',
	pattern = {
		'bib',
		'tex',
		'typst',
	},
	callback = function()
		vim.cmd.colorscheme 'kanagawa'
		vim.cmd 'set background=light'
	end
})
vim.api.nvim_create_autocmd('VimEnter', {
	callback = enable_diff_wrap,
})
vim.api.nvim_create_autocmd('OptionSet', {
	pattern = 'diff',
	callback = enable_diff_wrap,
})
vim.api.nvim_create_autocmd('FileType', {
	pattern = 'bqn',
	callback = function()
		vim.opt_local.keymap = 'bqn'
		vim.opt_local.iminsert = 1
		vim.bo.commentstring = '# %s'
		if vim.fn.executable('bqnlsp') == 1 then
			vim.lsp.start({
				name = 'bqnlsp',
				cmd = { 'bqnlsp' },
				root_dir = vim.fs.root(0, { 'flake.nix', '.git' }),
			})
		end
	end,
})
vim.api.nvim_create_autocmd('FileType', {
	pattern = 'futhark',
	callback = function()
		vim.bo.commentstring = '-- %s'
	end,
})
vim.api.nvim_create_autocmd('FileType', {
	pattern = 'python',
	callback = function()
		keymap_n_cmd('<leader>c', 'update | !python3 %:p:S', { buffer = true })
	end,
})





-- Load `lazy.nvim`:
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local out = vim.fn.system {
		'git',
		'clone',
		'--filter=blob:none',
		'https://github.com/folke/lazy.nvim.git',
		'--branch=stable', -- latest stable release
		lazypath,
	}
	if vim.v.shell_error ~= 0 then
		error('Error cloning lazy.nvim:\n' .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

-- PLUGINS:
require('lazy').setup({
	-- Colorschemes:
	--'ErichDonGubler/vim-sublime-monokai',
	--'nlknguyen/papercolor-theme',
	--'kjssad/quantum.vim',
	{'ellisonleao/gruvbox.nvim',
		opts = {
			overrides = {
				Operator = { link = 'GruvboxOrange' }, -- undo italic
				-- change diagnostic colors:
				DiagnosticHint = { link = 'GruvboxYellow' },
				DiagnosticSignHint = { link = 'GruvboxYellowSign' },
				DiagnosticUnderlineHint = { link = 'GruvboxYellowUnderline' },
				DiagnosticFloatingHint = { link = 'GruvboxYellow' },
				DiagnosticVirtualTextHint = { link = 'GruvboxYellow' },
				-- rust btw
				--['@lsp.type.comment.rust'] = { link = 'GruvboxYellow' },
				['@lsp.type.struct.rust'] = { link = 'GruvboxYellow' },
				-- TODO: special color for traits (interfaces).
				--['@lsp.type.interface.rust'] = { link = 'GruvboxOrange' },
				['@lsp.typemod.comment.documentation.rust'] = { link = 'GruvboxOrange' },
			},
		},
		config = function()
			-- require 'dmytruek.colorschemes.gruvbox'
			require('gruvbox').setup {
				styles = {
					-- comments = { italic = false }, -- Disable italics in comments
				},
			}
			vim.cmd.colorscheme 'gruvbox'
		end,
	},
	'shaunsingh/solarized.nvim',
	--'svrana/neosolarized.nvim',
	-- src: neovimcraft.com
	'folke/tokyonight.nvim',
	'catppuccin/nvim',
	'rebelot/kanagawa.nvim',
	'sainnhe/everforest',
	'EdenEast/nightfox.nvim',
	'rose-pine/neovim',
	'sainnhe/gruvbox-material',
	'projekt0n/github-nvim-theme',
	'navarasu/onedark.nvim',
	'sainnhe/sonokai',
	'rktjmp/lush.nvim',
	-- 'nyoom-engineering/oxocarbon.nvim', -- broken
	'dracula/vim',
	'scottmckendry/cyberdream.nvim',
	'bluz71/vim-moonfly-colors',
	'mhartington/oceanic-next',
	-- 'zenbones-theme/zenbones.nvim', -- broken
	'marko-cerovac/material.nvim',
	'olimorris/onedarkpro.nvim',
	'AlexvZyl/nordic.nvim',
	'sainnhe/edge',
	-- src: https://github.com/topics/neovim-colorscheme
	'kepano/flexoki',
	'nyoom-engineering/nyoom.nvim',
	'jacoborus/tender.vim',
	'vague-theme/vague.nvim',
	'mcchrish/vim-no-color-collections',
	'savq/melange-nvim',
	'Shatur/neovim-ayu',
	'slugbyte/lackluster.nvim',
	'xero/miasma.nvim',
	'olivercederborg/poimandres.nvim',
	-- 'ribru17/bamboo.nvim', -- broken
	-- 'uloco/bluloco.nvim', -- broken
	'ramojus/mellifluous.nvim',
	--
	-- 'ray-x/starry.nvim', -- broken

	-- MY CORE PLUGINS:
	{'windwp/nvim-autopairs', -- close brackets automatically
		event = 'InsertEnter',
		config = function()
			local nap = require('nvim-autopairs')
			local rule = require('nvim-autopairs.rule')
			nap.setup({
				ignored_next_char = '',
			})
			nap.clear_rules()
			--
			-- brackets-braces swap #bbswap
			local braces = rule('{', '}')
			braces.key_map = nil
			--
			nap.add_rules {
				rule('$', '$', {'tex', 'typst'}),
				rule('(', ')'),
				rule('[', ']'),
				-- rule('{', '}'), -- disabled bc of brackets-braces swap #bbswap
				braces,
				rule("'", "'", {'-futhark', '-gitcommit', '-haskell', '-lean', '-tex', '-text', '-typst'}),
				rule('"', '"'),
				rule('`', '`', {'-lean', '-tex'}),
			}
		end
	},
	{'tpope/vim-surround', -- surround manager
		config = function()
			-- disable default keybinds:
			vim.g.surround_no_mappings = 1
			-- src: https://github.com/tpope/vim-surround/blob/master/plugin/surround.vim
			-- set "custom" maps:
			--
			--keymap_n({'ds', 'ві'}, '<Plug>Dsurround')
			--keymap_n({'cs', 'сі'}, '<Plug>Csurround')
			--keymap_n({'cS', 'сІ'}, '<Plug>CSurround')
			--
			local swap = {
				[']'] = '{',
				['{'] = ']',
			}
			local function map_target(keys, plug)
				local function read()
					local prefix, c = '', vim.fn.getcharstr()
					-- Preserve counts, e.g. ds2]
					while c:match('^%d$') do
						prefix, c = prefix .. c, vim.fn.getcharstr()
					end
					-- Preserve space modifier
					if c == ' ' then
						prefix, c = prefix .. c, vim.fn.getcharstr()
					end
					if c == '\27' or c == '\3' then return c end
					return vim.keycode(plug) .. prefix .. (swap[c] or c)
				end
				for _, lhs in ipairs(keys) do
					vim.keymap.set('n', lhs, read, {
						expr = true,
						replace_keycodes = false,
					})
				end
			end
			map_target({'ds', 'ві'}, '<Plug>Dsurround')
			map_target({'cs', 'сі'}, '<Plug>Csurround')
			map_target({'cS', 'сІ'}, '<Plug>CSurround')
			--
			keymap_n({'ys', 'ні'}, '<Plug>Ysurround')
			keymap_n({'yS', 'нІ'}, '<Plug>YSurround')
			keymap_n({'yss', 'ніі'}, '<Plug>Yssurround')
			keymap_n({'ySs', 'нІі'}, '<Plug>YSsurround')
			keymap_n({'ySS', 'нІІ'}, '<Plug>YSsurround')
			-- TODO?: use `keymap_x` or `keymap_v`?
			keymap_x({'s', 'і'}, '<Plug>VSurround') -- instead of `S` #a484a5
			keymap_x({'gs', 'пі'}, '<Plug>VgSurround')
			local function set(scope, char, surround_expression)
				char = swap[char] or char -- #bbswap
				vim[scope]['surround_'..vim.fn.char2nr(char)] = surround_expression
			end
			local function set_global(char, surround_expression)
				set('g', char, surround_expression)
			end
			local function set_local(char, surround_expression)
				set('b', char, surround_expression)
			end
			vim.api.nvim_create_autocmd('FileType', {
				pattern = '*',
				callback = function()
					-- new line:
					--set_global([[\<CR>]], '\n\t\r\n')
					--:echo char2nr("\<CR>") => 13
					vim.g.surround_13 = '\n\t\r\n'
					set_global('<', '<\r>')
					set_global('(', '(\r)')
					set_global('[', '[\r]')
					set_global('{', '{\r}')
					set_global(')', '( \r )')
					set_global(']', '[ \r ]')
					set_global('}', '{ \r }')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'markdown',
				callback = function()
					set_local('l', '[\r]()')
					set_local('L', '[](\r)')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'python',
				callback = function()
					set_local('e', 'enumerate(\r)')
					set_local('i', 'filter(\r)')
					set_local('I', 'Iterator[\r]')
					set_local('l', 'list(\r)')
					set_local('L', 'list[\r]')
					set_local('m', 'map(\r)')
					set_local('r', 'range(\r)')
					set_local('t', '\1Type: \1[\r]')
					set_local('T', 'tuple[\r]')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'rust',
				callback = function()
					local wrap_in_new  = '\1Container Type: \1::new(\r)'
					local wrap_in_type = '\1Container Type: \1<\r>'
					local wrap_in_ok   = 'Ok(\r)'
					set_local('b', 'Box::new(\r)')
					set_local('B', 'Box<\r>')
					set_local('c', wrap_in_new)
					set_local('C', wrap_in_type)
					set_local('d', 'dbg!(\r);')
					set_local('e', 'Err(\r)')
					--set_local('f', '\1function: \1\1(\r)')
					set_local('F', 'format!(\r)')
					set_local('i', 'if \1If statement: \1 {\n\t\r\n}')
					set_local('k', wrap_in_ok)
					set_local('l', 'LazyLock::new(\r)')
					set_local('L', 'LazyLock<\r>')
					set_local('m', '\1Macro name: \1!(\r)')
					set_local('n', wrap_in_new)
					set_local('o', wrap_in_ok)
					set_local('O', 'Option<\r>')
					set_local('r', 'Result<\r>')
					set_local('s', 'Some(\r)')
					set_local('t', wrap_in_new)
					set_local('T', wrap_in_type)
					set_local('v', 'vec![\r]')
					set_local('V', 'Vec<\r>')
					set_local('/', '/*\r*/')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'tex', -- LATEX
				callback = function()
					set_local('b', '\\textbf{\r}')
					set_local('c', '\\textcolor{red!90!black}{\r}')
					set_local('d', '\\dot{\r}')
					set_local('h', '\\hat{\r}')
					set_local('i', '\\textit{\r}')
					set_local('l', '\\\1Name: \1{\r}')
					set_local('L', '\\begin{\1Environment: \1}\r\\end{\1\1}')
					set_local('t', '\\text{\r}')
					set_local('u', '\\underline{\r}')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'lean',
				callback = function()
					set_local('c', '/-\r-/')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'html',
				callback = function()
					local function set_local_wrap_in_tag(key, tag)
						tag = tag or key -- default arg
						set_local(key, '<'..tag..'>\r</'..tag..'>')
					end
					set_local('a', '<a href="">\r</a>')
					set_local('c', '<!--\r-->')
					set_local_wrap_in_tag('1', 'h1')
					set_local_wrap_in_tag('2', 'h2')
					set_local_wrap_in_tag('3', 'h3')
					set_local_wrap_in_tag('4', 'h4')
					set_local_wrap_in_tag('5', 'h5')
					set_local_wrap_in_tag('6', 'h6')
					set_local_wrap_in_tag('b')
					set_local_wrap_in_tag('C', 'code')
					set_local_wrap_in_tag('d', 'div')
					set_local_wrap_in_tag('i')
					set_local_wrap_in_tag('l', 'li')
					set_local_wrap_in_tag('p')
					set_local_wrap_in_tag('s', 'small')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'lua',
				callback = function()
					set_local('i', 'vim.inspect(\r)')
				end
			})
			vim.api.nvim_create_autocmd('FileType', {
				pattern = 'typst',
				callback = function()
					set_local('b', '#strong[\r]')
					set_local('c', '#text(red)[\r]')
					set_local('d', 'display(\r)')
					set_local('f', '\1Name: \1(\r)')
					set_local('F', '\1Name: \1[\r]')
					set_local('h', 'hat(\r)')
					set_local('i', '#emph[\r]')
					set_local('k', 'ket(\r)')
					set_local('t', '#text[\r]')
					set_local('u', '#underline[\r]')
					set_local('v', 'va(\r)')
					set_local('x', 'cancel(\r)')
				end
			})
		end
	},
	{'tommcdo/vim-exchange', -- exchange selections
		config = function()
			keymap_x({'x', 'ч'}, '<Plug>(Exchange)')
		end
	},
	'tpope/vim-repeat', -- enable repeat for plugins
	{'unblevable/quick-scope', -- better find in line
		-- TODO: remove?
		config = function()
			vim.g.qs_highlight_on_keys = {'f', 'F', 't', 'T'}
		end
	},

	-- GENERAL PLUGINS:
	'tpope/vim-commentary', -- comments manager
	{'L3MON4D3/LuaSnip', -- snippets
		version = '2.*',
		-- opts = {},
		config = function()
			require('luasnip.loaders.from_snipmate').lazy_load()
			local ls = require 'luasnip'
			keymap_i({'<F8>', '<F9>', '<F10>'}, function()
				if ls.expand_or_jumpable() then
					ls.expand_or_jump()
				end
			end)
		end
	},
	--'dmytruek/find-and-replace', -- find and replace
	-- {'ThePrimeagen/harpoon', -- TODO: make it work
	-- 	branch = 'harpoon2',
	-- 	dependencies = { 'nvim-lua/plenary.nvim' },
	-- 	config = function()
	-- 		local harpoon = require('harpoon')
	-- 		harpoon:setup({ default = { -- `harpoon:setup()` is required
	-- 			get_root_dir = function()
	-- 				local cwd = vim.loop.cwd()
	-- 				local root = vim.fn.system('git rev-parse --show-toplevel')
	-- 				if vim.v.shell_error == 0 and root ~= nil then
	-- 					return string.gsub(root, '\n', '')
	-- 				end
	-- 				return cwd
	-- 			end,
	-- 		}})
	-- 		keymap_n('<c-s-h>', function()
	-- 			local fname = vim.fn.expand('%:p')
	-- 			harpoon:list():add()
	-- 			print('`' .. fname .. '` harpooned >:3')
	-- 		end)
	-- 		keymap_n('<c-e>', function() harpoon.ui:toggle_quick_menu(harpoon:list()) end)
	-- 		keymap_n('<c-d>', function() harpoon:list():prev() end)
	-- 		keymap_n('<c-f>', function() harpoon:list():next() end)
	-- 		keymap_n('<c-1>', function() harpoon:list():select(1) end)
	-- 		keymap_n('<c-2>', function() harpoon:list():select(2) end)
	-- 		keymap_n('<c-3>', function() harpoon:list():select(3) end)
	-- 		keymap_n('<c-4>', function() harpoon:list():select(4) end)
	-- 		keymap_n('<c-5>', function() harpoon:list():select(5) end)
	-- 	end
	-- },
	{'lewis6991/gitsigns.nvim', -- Adds git related signs to the gutter, as well as utilities for managing changes.
		-- See `:help gitsigns` to understand what the configuration keys do.
		opts = {
			signs = {
				add = { text = '+' },
				change = { text = '~' },
				delete = { text = '_' },
				topdelete = { text = '‾' },
				changedelete = { text = '~' },
			},
		},
	},
	{'nvim-telescope/telescope.nvim', -- Fuzzy Finder (files, lsp, etc)
		event = 'VimEnter',
		dependencies = {
			'nvim-lua/plenary.nvim',
			'nvim-telescope/telescope-fzf-native.nvim',
			{ 'nvim-tree/nvim-web-devicons', enabled = vim.g.have_nerd_font },
		},
		config = function()
			local actions = require('telescope.actions')
			require('telescope').setup {
				defaults = {
					mappings = {
						i = {
							['<esc>'] = actions.close,
						},
					},
				},
				-- pickers = {}
				extensions = {
					['ui-select'] = {
						require('telescope.themes').get_dropdown(),
					},
				},
			}
			-- Enable Telescope extensions if they are installed
			pcall(require('telescope').load_extension, 'fzf')
			pcall(require('telescope').load_extension, 'ui-select')
			-- See `:help telescope.builtin`
			local builtin = require 'telescope.builtin'
			keymap_n({'<leader>b', '<leader>и'}, builtin.buffers) -- [ ] Find existing buffers
			keymap_n({'<leader>f', '<leader>а'}, builtin.find_files) -- [S]earch [F]iles
			keymap_n({'<leader>g', '<leader>п'}, builtin.live_grep) -- [S]earch by [G]rep
			keymap_n({'<leader>p', '<leader>з'}, builtin.colorscheme)
			keymap_n({'<leader>s', '<leader>і'}, builtin.spell_suggest)
			keymap_n({'<leader>u', '<leader>г'}, builtin.jumplist)
			-- keymap_n('<leader>ss', builtin.builtin) -- [S]earch [S]elect Telescope
			-- keymap_n('<leader>sd', builtin.diagnostics) -- [S]earch [D]iagnostics
			-- keymap_n('<leader>sw', builtin.grep_string) -- [S]earch current [W]ord
			-- keymap_n('<leader>sh', builtin.help_tags) -- [S]earch [H]elp
			-- keymap_n('<leader>sk', builtin.keymaps) -- [S]earch [K]eymaps
			-- keymap_n('<leader>s.', builtin.oldfiles) -- [S]earch Recent Files ("." for repeat)
			-- keymap_n('<leader>sr', builtin.resume) -- [S]earch [R]esume
			-- Example of overriding default behavior and theme
			keymap_n('<leader>/', function()
				-- You can pass additional configuration to Telescope to change the theme, layout, etc.
				builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
					winblend = 10,
					previewer = false,
				})
			end) --[/] Fuzzily search in current buffer
			-- It's also possible to pass additional configuration options.
			--  See `:help telescope.builtin.live_grep()` for information about particular keys
			-- vim.keymap.set('n', '<leader>s/', function()
			-- 	builtin.live_grep {
			-- 		grep_open_files = true,
			-- 		prompt_title = 'Live Grep in Open Files',
			-- 	}
			-- end, { desc = '[S]earch [/] in Open Files' })
			-- Shortcut for searching your Neovim configuration files
			-- vim.keymap.set('n', '<leader>sn', function()
			-- 	builtin.find_files { cwd = vim.fn.stdpath 'config' }
			-- end, { desc = '[S]earch [N]eovim files' })
		end,
	},

	-- UI:
	{'nvim-lualine/lualine.nvim', opts = { -- status line
		options = {
			theme = 'powerline_dark', -- gruvbox
			component_separators = { left = '', right = ''},
			section_separators   = { left = '', right = ''},
			always_divide_middle = false,
		},
		sections = {
			lualine_a = { 'mode' },
			lualine_b = { 'filename' },
			lualine_c = { 'branch', 'diff' },
			lualine_x = {
				{'encoding',
					fmt = function(str) if str == 'utf-8' then return '' else return str end end,
				},
				{'fileformat',
					symbols = {
						unix = '',  -- e712 - 
						dos  = '', -- e70f
						mac  = '', -- e711
					},
				},
				--'filetype',
			},
			lualine_y = {
				{'diagnostics',
					--sources = { 'nvim_diagnostic' },
					sections = { 'error', 'warn', 'info', 'hint' },
					diagnostics_color = {
						error = 'DiagnosticError',
						warn  = 'DiagnosticWarn',
						info  = 'DiagnosticInfo',
						hint  = 'DiagnosticHint',
					},
					symbols = {
						error = '󰅚 ', -- 󰅙
						warn  = ' ', -- 
						info  = ' ', -- 
						hint  = ' ', --  
					},
					update_in_insert = true,
					always_visible = false,   -- Show diagnostics even if there are none.
					colored = true,
				},
				{'selectioncount',
					format = {
						single_line_no_multibyte = '%c',
						single_line_multibyte = '%c-%b',
						multi_line_no_multibyte = '%c / %l',
						multi_line_multibyte = '%c-%b / %l',
						visual_block_mode = '%cx%l',
					},
				},
				{'searchcount',
					maxcount = 99999,
				},
			},
			lualine_z = {
				function()
					local line = vim.fn.line('.')
					local lines_total = vim.fn.line('$')
					local col = vim.fn.virtcol('.') -- TODO: change to normal col: to correctly count tabs?
					return string.format('Line: %d/%d, Col: %d', line, lines_total, col)
				end
			},
		},
	}},
	{'preservim/nerdtree', -- file manager
		config = function()
			vim.g.NERDTreeSortOrder = { '[[extension]]' } -- TODO: change?
			vim.g.NERDTreeNaturalSort = 1
			vim.g.NERDTreeIgnore = {
				'\\.bin$',
				'\\.gif$',
				'\\.jpeg$',
				'\\.jpg$',
				'\\.png$',
				'\\.rar$',
				'\\.webp$',
				'\\.zip$',
			}
			keymap_n_cmd('<leader>n', 'NERDTreeToggle')
			keymap_n_cmd('<leader>Nf', 'NERDTreeFind')
		end
	},
	--'Xuyuanp/scrollbar.nvim', -- scrollbar

	{'nvim-treesitter/nvim-treesitter', -- Highlight, edit, and navigate code
		branch = 'main',
		lazy = false, -- Important: This plugin does not support lazy-loading.
		build = ':TSUpdate',
		dependencies = {
			'nvim-treesitter/nvim-treesitter-textobjects',
			'nvim-treesitter/nvim-treesitter-context',
		},
		config = function()
			--require('nvim-treesitter.configs').setup {
			--	ensure_installed = { ... },
			--	highlight = {
			--		enable = true,
			--		disable = function(lang, bufnr)
			--			return vim.fn.getfsize(vim.api.nvim_buf_get_name(bufnr)) > 99999
			--		end,
			--		-- Setting this to true will run `:h syntax` and treesitter at the same time.
			--		-- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
			--		-- Using this option may slow down your editor, and you may see some duplicate highlights.
			--		-- Instead of true it can also be a list of languages
			--		additional_vim_regex_highlighting = false,
			--	},
			--	--indent = { enable = false, disable = { 'python', 'css' } },
			--	--incremental_selection = {
			--	--	enable = true,
			--	--	keymaps = {
			--	--		init_selection = '<c-space>',
			--	--		node_incremental = '<c-space>',
			--	--		scope_incremental = '<c-s>',
			--	--		node_decremental = '<c-backspace>',
			--	--	},
			--	--},
			--	textobjects = { -- `nvim-treesitter-textobjects` required for this
			--		select = {
			--			enable = true,
			--			lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
			--			keymaps = {
			--				-- You can use the capture groups defined in textobjects.scm
			--				['aa'] = '@parameter.outer', -- a = Argument
			--				['ia'] = '@parameter.inner', -- a = Argument
			--				--['ab'] = '@block.outer',
			--				--['ib'] = '@block.inner',
			--				['ac'] = '@class.outer',
			--				['ic'] = '@class.inner',
			--				['af'] = '@function.outer',
			--				['if'] = '@function.inner',
			--				--ap   -- reserved for paragraph
			--				--ip   -- reserved for paragraph
			--				['ar'] = '@return.outer',
			--				['ir'] = '@return.inner',
			--				['as'] = '@assignment.outer', -- s = aSSignment
			--				['is'] = '@assignment.rhs',   -- s = aSSignment
			--			},
			--		},
			--		move = {
			--			enable = true,
			--			set_jumps = true, -- set jumps in jumplist
			--			-- TODO: swap prev & next to confuse % motion less
			--			goto_next_start = {
			--				[']]'] = '@block.inner',
			--				[']a'] = '@parameter.rhs', -- TODO: broken?
			--				[']b'] = '@block.inner',
			--				[']c'] = '@class.outer',
			--				[']f'] = '@function.outer',
			--				[']m'] = '@scopename.inner', -- TODO: test, maybe change
			--				--]p   -- reserved for paragraph
			--				[']r'] = '@return.inner',
			--				--[']s'] = '@assignment.rhs', -- TODO: resolve conflict/overlap with next spelling
			--			},
			--			goto_previous_start = {
			--				['[['] = '@block.inner',
			--				['[a'] = '@parameter.rhs', -- TODO: broken?
			--				['[b'] = '@block.inner',
			--				['[c'] = '@class.outer',
			--				['[f'] = '@function.outer',
			--				['[m'] = '@scopename.inner', -- TODO: test, maybe change
			--				--[p   -- reserved for paragraph
			--				['[r'] = '@return.inner',
			--				--['[s'] = '@assignment.rhs', -- TODO: resolve conflict/overlap with next spelling
			--			},
			--			goto_next_end = {
			--				--[']}'] = todo,
			--				[']A'] = '@parameter.rhs',
			--				[']B'] = '@block.inner',
			--				[']C'] = '@class.outer',
			--				[']F'] = '@function.outer',
			--				[']M'] = '@scopename.inner', -- TODO: test, maybe change
			--				--[']P'] = '@parameter.inner',
			--				[']R'] = '@return.inner',
			--				[']S'] = '@assignment.rhs',
			--				[']['] = '@block.inner',
			--			},
			--			goto_previous_end = {
			--				--['[{'] = todo,
			--				['[A'] = '@parameter.rhs',
			--				['[B'] = '@block.inner',
			--				['[C'] = '@class.outer',
			--				['[F'] = '@function.outer',
			--				['[M'] = '@scopename.inner', -- TODO: test, maybe change
			--				--['[P'] = '@parameter.inner',
			--				['[R'] = '@return.inner',
			--				['[S'] = '@assignment.rhs',
			--				['[]'] = '@block.inner',
			--			},
			--		},
			--		swap = {
			--			enable = true,
			--			swap_next = {
			--				['>a'] = '@parameter.inner',
			--				-->p   -- reserved for paragraph
			--			},
			--			swap_previous = {
			--				['<a'] = '@parameter.inner',
			--				--<p   -- reserved for paragraph
			--			},
			--		},
			--	},
			--	--matchup = { -- for treesitter based % motion?, maybe related: https://github.com/nvim-treesitter/nvim-treesitter/issues/2769
			--	--	enable = true, -- TODO
			--	--},
			--}

			local parsers = {
				-- src: https://github.com/nvim-treesitter/nvim-treesitter/blob/main/SUPPORTED_LANGUAGES.md
				'c', 'lua', 'vim', 'vimdoc', 'query', -- these are reqired?
				--'comment',
				--'cpp',
				----'futhark', -- unsupported :c
				'haskell',
				--'kotlin',
				--'latex',
				'markdown',
				'nix',
				'ocaml',
				'python',
				--'ron', -- Rust Object Notation
				'rust',
				--'wgsl',
				--'yaml',
			}
			require('nvim-treesitter').install(parsers)

			local function treesitter_try_attach(buf, language)
				-- check if parser exists and load it
				if not vim.treesitter.language.add(language) then return end
				-- enables syntax highlighting and other treesitter features
				vim.treesitter.start(buf, language)

				-- TODO?
				-- enables treesitter based folds; for more info on folds see `:help folds`
				-- vim.wo.foldexpr = 'v:lua.vim.treesitter.foldexpr()'
				-- vim.wo.foldmethod = 'expr'

				-- enables treesitter based indentation
				vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
			end

			local available_parsers = require('nvim-treesitter').get_available()
			vim.api.nvim_create_autocmd('FileType', {
				callback = function(args)
					local buf, filetype = args.buf, args.match

					local language = vim.treesitter.language.get_lang(filetype)
					if not language then return end

					local installed_parsers = require('nvim-treesitter').get_installed 'parsers'

					if vim.tbl_contains(installed_parsers, language) then
						-- enable the parser if it is installed
						treesitter_try_attach(buf, language)
					elseif vim.tbl_contains(available_parsers, language) then
						-- if a parser is available in `nvim-treesitter` auto install it, and enable it after the installation is done
						require('nvim-treesitter').install(language):await(function() treesitter_try_attach(buf, language) end)
					else
						-- try to enable treesitter features in case the parser exists but is not available from `nvim-treesitter`
						treesitter_try_attach(buf, language)
					end
				end,
			})
		end,
	},
	{'nvim-treesitter/nvim-treesitter-textobjects',
		branch = 'main',
		config = function()
			-- Disable entire built-in ftplugin mappings to avoid conflicts.
			-- See https://github.com/neovim/neovim/tree/master/runtime/ftplugin for built-in ftplugins.
			vim.g.no_plugin_maps = true

			-- Or, disable per filetype (add as you like)
			-- vim.g.no_python_maps = true
			-- vim.g.no_ruby_maps = true
			-- vim.g.no_rust_maps = true
			-- vim.g.no_go_maps = true
		end,
	},
	{'nvim-treesitter/nvim-treesitter-context',
		opts = {
			enable = true, -- Enable this plugin (Can be enabled/disabled later via commands)
			multiwindow = false, -- Enable multiwindow support.
			max_lines = 0, -- How many lines the window should span. Values <= 0 mean no limit.
			min_window_height = 0, -- Minimum editor window height to enable context. Values <= 0 mean no limit.
			line_numbers = true,
			multiline_threshold = 10, -- Maximum number of lines to show for a single context
			trim_scope = 'outer', -- Which context lines to discard if `max_lines` is exceeded. Choices: 'inner', 'outer'
			mode = 'cursor',  -- Line used to calculate context. Choices: 'cursor', 'topline'
			-- Separator between context and content. Should be a single character string, like '-'.
			-- When separator is set, the context will only show up when there are at least 2 lines above cursorline.
			separator = nil,
			zindex = 20, -- The Z-index of the context window
			on_attach = nil, -- (fun(buf: integer): boolean) return false to disable attaching
		}
	},

	{'neovim/nvim-lspconfig', -- Main LSP Configuration
		config = function()
			vim.api.nvim_create_autocmd('LspAttach', {
				group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
				callback = function(event)
					-- TODO: remove and use my own funcs?
					local map = function(keys, func, desc, mode)
						mode = mode or 'n'
						vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc })
					end

					-- Rename the variable under your cursor.
					--  Most Language Servers support renaming across files, etc.
					map('<leader>r', vim.lsp.buf.rename, '[R]e[n]ame')

					-- Execute a code action, usually your cursor needs to be on top of an error
					-- or a suggestion from your LSP for this to activate.
					map('ga', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

					-- Find references for the word under your cursor.
					map('gr', require('telescope.builtin').lsp_references, '[G]oto [R]eferences')

					-- Jump to the implementation of the word under your cursor.
					--  Useful when your language has ways of declaring types without an actual implementation.
					--map('gi', require('telescope.builtin').lsp_implementations, '[G]oto [I]mplementation')

					-- Jump to the definition of the word under your cursor.
					--  This is where a variable was first declared, or where a function is defined, etc.
					--  To jump back, press <C-t>.
					map('gd', require('telescope.builtin').lsp_definitions, '[G]oto [D]efinition')

					-- WARN: This is not Goto Definition, this is Goto Declaration.
					--  For example, in C this would take you to the header.
					map('gD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

					-- Fuzzy find all the symbols in your current document.
					--  Symbols are things like variables, functions, types, etc.
					map('<leader>O', require('telescope.builtin').lsp_document_symbols, 'Open Document Symbols')

					-- Fuzzy find all the symbols in your current workspace.
					--  Similar to document symbols, except searches over your entire project.
					map('<leader>o', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Open Workspace Symbols')

					-- Jump to the type of the word under your cursor.
					--  Useful when you're not sure what type a variable is and you want to see
					--  the definition of its *type*, not where it was *defined*.
					map('gt', require('telescope.builtin').lsp_type_definitions, '[G]oto [T]ype Definition')

					local function jump_to_error_or_warning(count)
						local errors_count = vim.diagnostic.count(0)[1]
						if errors_count ~= nil and errors_count > 0 then
							vim.diagnostic.jump({count=count, severity=vim.diagnostic.severity.ERROR})
						else
							vim.diagnostic.jump({count=count})
						end
					end
					local function jump_to_error_or_warning_next() jump_to_error_or_warning(1) end
					local function jump_to_error_or_warning_prev() jump_to_error_or_warning(-1) end
					keymap_n('<c-h>', jump_to_error_or_warning_prev)
					keymap_n('<c-l>', jump_to_error_or_warning_next)
					keymap_n('<leader>d', vim.diagnostic.open_float)
					-- TODO: fix K keybind (hover)
					-- keymap_n('K', vim.lsp.buf.hover)
					-- vim.keymap.del('n', 'K')
					-- keymap_n('K', function() print('hello') end)

					-- The following two autocommands are used to highlight references of the
					-- word under your cursor when your cursor rests there for a little while.
					--    See `:help CursorHold` for information about when this is executed
					--
					-- When you move your cursor, the highlights will be cleared (the second autocommand).
					local client = vim.lsp.get_client_by_id(event.data.client_id)
					if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
						local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
						vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.document_highlight,
						})

						vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
							buffer = event.buf,
							group = highlight_augroup,
							callback = vim.lsp.buf.clear_references,
						})

						vim.api.nvim_create_autocmd('LspDetach', {
							group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
							callback = function(event2)
								vim.lsp.buf.clear_references()
								vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
							end,
						})
					end

					-- TODO
					-- if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
					-- 	vim.lsp.inlay_hint.enable()
					-- end
					map('<leader>i', function()
						if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
							vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
						end
					end, 'Toggle [I]nlay Hints')
				end,
			})

			-- Diagnostic Config
			-- See :help vim.diagnostic.Opts
			vim.diagnostic.config {
				severity_sort = true,
				float = { border = 'rounded', source = 'if_many' },
				underline = { severity = vim.diagnostic.severity.ERROR },
				signs = vim.g.have_nerd_font and {
					text = {
						[vim.diagnostic.severity.ERROR] = '󰅚 ',
						[vim.diagnostic.severity.WARN] = '󰀪 ',
						[vim.diagnostic.severity.INFO] = '󰋽 ',
						[vim.diagnostic.severity.HINT] = '󰌶 ',
					},
				} or {},
				virtual_text = {
					source = 'if_many',
					spacing = 2,
					format = function(diagnostic)
						local diagnostic_message = {
							[vim.diagnostic.severity.ERROR] = diagnostic.message,
							[vim.diagnostic.severity.WARN] = diagnostic.message,
							[vim.diagnostic.severity.INFO] = diagnostic.message,
							[vim.diagnostic.severity.HINT] = diagnostic.message,
						}
						return diagnostic_message[diagnostic.severity]
					end,
				},
				-- TODO: update_in_insert?
			}

			-- LSP servers and clients are able to communicate to each other what features they support.
			--  By default, Neovim doesn't support everything that is in the LSP specification.
			--  When you add blink.cmp, luasnip, etc. Neovim now has *more* capabilities.
			--  So, we create new capabilities with blink.cmp, and then broadcast that to the servers.
			local capabilities = require('blink.cmp').get_lsp_capabilities()
			-- TODO: provide to lsp?

			-- src: `:help lspconfig-all`
			vim.lsp.enable('rust_analyzer')
			vim.lsp.config('rust_analyzer', {
				settings = {
					['rust-analyzer'] = {
						checkOnSave = {
							enable = true,
							command = 'clippy', -- lints list: https://rust-lang.github.io/rust-clippy/
						},
					},
				},
			})

			vim.lsp.enable('pyright') -- python
			--'ruff_lsp' -- python linter -- TODO: setup?

			vim.lsp.enable('lua_ls')
			--'clangd' -- c/c++
			--'nil_ls' -- nix
			--'hls' -- haskell
			--'gdscript' -- godot script
			--'gdshader_lsp' -- godot shader

			vim.lsp.config('futhark_lsp', {
				-- workspace_required = false,
				on_attach = function(client, bufnr)
					vim.lsp.semantic_tokens.enable(false, {
						bufnr = bufnr,
						client_id = client.id,
					})
				end,
			})
			vim.lsp.enable('futhark_lsp')

			vim.lsp.enable('tinymist')
		end,
	},

	{'saghen/blink.cmp', -- Autocompletion (BLINK)
		event = 'VimEnter',
		version = '1.*',
		dependencies = {
			{'L3MON4D3/LuaSnip', version='v2.*'},
			-- 'folke/lazydev.nvim', -- for Lua LSP?
		},
		opts = {
			keymap = {
				-- See :h blink-cmp-config-keymap for defining your own keymap
				-- or https://cmp.saghen.dev/configuration/keymap
				preset = 'none',

				['<tab>']   = { 'select_next', 'fallback' },
				['<s-tab>'] = { 'select_prev', 'fallback' },

				['<cr>'] = { 'select_and_accept', 'fallback' },

				['<c-n>'] = { 'snippet_forward', 'fallback' },
				['<c-p>'] = { 'snippet_backward', 'fallback' },

				['<c-space>'] = { 'show', 'fallback' },
				['<c-e>'] = { 'hide', 'fallback' },

				-- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
				--    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
			},

			--appearance = {
			--	-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
			--	-- Adjusts spacing to ensure icons are aligned
			--	nerd_font_variant = 'mono',
			--},

			completion = {
				-- By default, you may press `<c-space>` to show the documentation.
				-- Optionally, set `auto_show = true` to show the documentation after a delay.
				--documentation = { auto_show = false, auto_show_delay_ms = 500 }, -- TODO?

				-- 'prefix' will fuzzy match on the text before the cursor
				-- 'full' will fuzzy match on the text before _and_ after the cursor
				-- example: 'foo_|_bar' will match 'foo_' for 'prefix' and 'foo__bar' for 'full'
				--keyword = { range = 'full' },

				-- TODO for buffer to work with ukr apostrophe: keyword_pattern = \Z\k\+ or [[\Z\k\+]]
				-- enable only for latex? and text/md?
				-- TEST AREA:
				-- м'ясо пом'якшити комп'ютер
				-- test test test tmp123
			},

			sources = {
				-- default = {
				-- 	'lsp',
				-- 	'snippets',
				-- 	'buffer',
				-- 	'path',
				-- 	-- 'lazydev',
				-- },
				providers = {
					lsp = { fallbacks = {} } -- fix no sugestions from buffer when lsp gives results
					-- lazydev = { module = 'lazydev.integrations.blink', score_offset = 100 },
				},
			},

			snippets = { preset = 'luasnip' },

			-- Blink.cmp includes an optional, recommended rust fuzzy matcher,
			-- which automatically downloads a prebuilt binary when enabled.
			--
			-- By default, we use the Lua implementation instead, but you may enable
			-- the rust implementation via `'prefer_rust_with_warning'`
			--
			-- See :h blink-cmp-config-fuzzy for more information
			--fuzzy = { implementation = 'lua' },

			-- Shows a signature help window while you type arguments for a function
			--signature = { enabled = true },

			cmdline = {
				keymap = {
					preset = 'inherit',
					['<cr>'] = { 'accept_and_enter', 'fallback' },
				},
				completion = {
					menu = {
						auto_show = true,
					},
					list = {
						selection = {
							preselect = false,
						},
					},
				},
			},
		},
	},

	-- {'nvim-tree/nvim-web-devicons', -- ?
	-- 	lazy = true,
	-- },

	{'Julian/lean.nvim', -- Lean4
		event = { 'BufReadPre *.lean', 'BufNewFile *.lean' },
		dependencies = {
			-- optional dependencies:
			-- 'nvim-telescope/telescope.nvim', -- for Lean-specific pickers
			-- 'andymass/vim-matchup',          -- for enhanced % motion behavior
			-- 'andrewradev/switch.vim',        -- for switch support
			-- 'tomtom/tcomment_vim',           -- for commenting
		},
		init = function()
			---@type lean.Config
			vim.g.lean_config = { -- see the manual for full configuration options
				mappings = false,
			}
		end,
	},

	{'teamtype/teamtype-nvim',
		lazy = false,
		keys = {
			-- { '<leader>ej', '<cmd>TeamtypeJumpToCursor<cr>' },
			-- { '<leader>ef', '<cmd>TeamtypeFollow<cr>' },
		},
	},

}, {
	ui = {
		-- If you are using a Nerd Font: set icons to an empty table which will use the
		-- default lazy.nvim defined Nerd Font icons, otherwise define a unicode icons table
		-- TODO:
		icons = vim.g.have_nerd_font and {} or {
			cmd = '⌘',
			config = '🛠',
			event = '📅',
			ft = '📂',
			init = '⚙',
			keys = '🗝',
			plugin = '🔌',
			runtime = '💻',
			require = '🌙',
			source = '📄',
			start = '🚀',
			task = '📌',
			lazy = '💤 ',
		},
	},
})





-- TODO: load by lazy?
require 'dmytruek.blockmarks'



-- TODO: move these somewhere above?

-- vim.cmd([[
-- highlight MyTodo guifg=black guibg=orange
-- au VimEnter * syntax match MyTodo /TODO/
-- ]])



keymap_x({'S', 'І'}, ':sort<cr>') -- its here to override map by surround #a484a5



-- brackets-braces swap #bbswap
-- fix keymaps like ci[ da{ yi[ etc
local brackets = {
	-- After langmap → desired character
	['{'] = '[',
	['}'] = '{',
	['['] = ']',
	[']'] = '}',
}
for from, to in pairs(brackets) do
	for _, prefix in ipairs({ 'i', 'a' }) do
		vim.keymap.set({ 'o', 'x' }, prefix .. from, prefix .. to)
	end
end

