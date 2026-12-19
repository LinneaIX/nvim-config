local map = vim.keymap.set

map("v", "<C-c>", '"+y')
map("n", "<C-v>", '"+p')
map("i", "<C-v>", '<C-r>+')
map("v", "<C-v>", '"+p')
map("v", "<C-x>", '"+d')

map({ "n", "i", "v" }, "<C-z>", "<Cmd>undo<CR>")
map({ "n", "i", "v" }, "<C-y>", "<Cmd>redo<CR>")
map({ "n", "i" }, "<C-a>", "<Esc>ggVG")

map({ "n", "i", "v" }, "<C-b>", function() Snacks.explorer() end)
map({ "n", "i", "v" }, "<C-p>", function() Snacks.picker.files() end)
map({ "n", "i", "v" }, "<C-f>", "/")
map({ "n", "i", "v" }, "<C-h>", ":%s/")

map("n", "<A-Up>", "<Cmd>m .-2<CR>==")
map("n", "<A-Down>", "<Cmd>m .+1<CR>==")
map("i", "<A-Up>", "<Esc><Cmd>m .-2<CR>==gi")
map("i", "<A-Down>", "<Esc><Cmd>m .+1<CR>==gi")
map("v", "<A-Up>", ":m '<-2<CR>gv=gv")
map("v", "<A-Down>", ":m '>+1<CR>gv=gv")

map({ "n", "i", "v" }, "<C-w>", "<Cmd>bdelete<CR>")
map({ "n", "i", "v" }, "<C-Left>", "<Cmd>bprevious<CR>")
map({ "n", "i", "v" }, "<C-Right>", "<Cmd>bnext<CR>")

map({ "n", "i", "t", "v" }, "<A-a>", "<Cmd>wincmd h<CR>")
map({ "n", "i", "t", "v" }, "<A-s>", "<Cmd>wincmd j<CR>")
map({ "n", "i", "t", "v" }, "<A-w>", "<Cmd>wincmd k<CR>")
map({ "n", "i", "t", "v" }, "<A-d>", "<Cmd>wincmd l<CR>")
