-- lua/config/repeat.lua

--- Semantic "." repeat (Neovim 0.13+, see :h edit-repeat) ---------------
-- Every user action emits a CmdAtom event. Remember the last one that changed
-- text (skipping undo/redo and "." itself) and make "." replay it. Unlike the
-- builtin ".", this also repeats Lua and `normal!` mappings, so plugins and
-- mappings need no vim-repeat or `operatorfunc` + `g@` workarounds.

local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
local last ---@type vim.event.cmdatom.data?

vim.api.nvim_create_autocmd("CmdAtom", {
	group = vim.api.nvim_create_augroup("semantic_repeat", { clear = true }),
	desc = "Remember the last edit for semantic repeat",
	callback = function(ev)
		local data = ev.data
		local max_seq = vim.b[ev.buf].semantic_repeat_max_seq or 0
		local undo_seq = data.undoseq or 0
		-- undo/redo move back to an undo sequence number already seen
		local is_undo_or_redo = data.changed and undo_seq <= max_seq
		vim.b[ev.buf].semantic_repeat_max_seq = math.max(max_seq, undo_seq)
		if data.changed and not is_undo_or_redo and data.lhs ~= "." then
			last = data
		end
	end,
})

vim.keymap.set("n", ".", function()
	-- During a multicursor session, the builtin "." cascades to every cursor.
	if #vim.api.nvim_buf_get_extmarks(0, mc_ns, 0, -1, { limit = 1 }) > 0 then
		vim.api.nvim_feedkeys(vim.v.count1 .. ".", "n", false)
		return
	end
	local count = vim.v.count1
	-- CmdAtom is deferred; schedule the replay in case "." follows an edit.
	vim.schedule(function()
		if not last then
			return
		end
		-- feed `keys` without remapping, or the mapping `lhs` when it has no
		-- replayable keys (e.g. Lua mappings); [count] replays it that often
		local keys = last.keys or last.lhs
		local mode = last.keys and "n" or "m"
		vim.api.nvim_feedkeys(keys:rep(count), mode, false)
	end)
end, { noremap = true, silent = true, desc = "Repeat last edit (semantic)" })
