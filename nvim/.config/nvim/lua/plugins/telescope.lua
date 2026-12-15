return {
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = {
      'nvim-lua/plenary.nvim',
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
    },
    config = function()
      require('telescope').setup {
        defaults = {
          preview = {
            treesitter = false
          },
          file_ignore_patterns = {
            '.cargo/',
            '.share/',
            '.cache/',
            '.local/',
            '.ghcup/',
            'pkg/',
            '.git/refs/*',
            '.git/objects/*',
            '.git/logs/*',
          }
        },
        pickers = {
          find_files = {
            hidden = true,
            follow = true,
            mappings = {
              i = {
                ["C-v"] = "file_vsplit"
              },
              n = {
                ["C-v"] = "file_vsplit"
              }
            }
          },
          repo = {},
        },
        extensions = {
          project = {
            hidden_files = true,
            ignore_missing_dirs = true
          }
        }
      }
    end
  },
  {
    'nvim-telescope/telescope-project.nvim',
    dependencies = {
      'nvim-telescope/telescope.nvim',
    },
    config = function()
      require('telescope').load_extension('projects')
    end
  },
  {
    'nvim-telescope/telescope-live-grep-args.nvim',
    dependencies = {
      'nvim-telescope/telescope.nvim',
    },
    config = function()
      require('telescope').load_extension('live_grep_args')
    end
  },
  {
    'cljoly/telescope-repo.nvim',
    dependencies = {
      'nvim-telescope/telescope.nvim'
    },
    config = function()
      require('telescope').load_extension('repo')
    end
  },
  {
    "nvim-telescope/telescope-frecency.nvim",
    -- install the latest stable version
    version = "*",
    config = function()
      require("telescope").load_extension "frecency"
    end,
  },
  {
    "ThePrimeagen/git-worktree.nvim",
    dependencies = {
      'nvim-telescope/telescope.nvim'
    },
    config = function()
      require("git-worktree").setup({
        -- change_directory_command = "wt" -- default: "cd",
      })
      require("telescope").load_extension("git_worktree")
    end
  }
}
