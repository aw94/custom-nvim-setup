return {
  "mfussenegger/nvim-dap",
  dependencies = { "rcarriga/nvim-dap-ui" },
  config = function()
    local dap = require("dap")
    local dapui = require("dapui")

    dapui.setup()
    dap.listeners.after.event_initialized["dapui_config"] = function()
      dapui.open()
    end
    dap.listeners.before.event_terminated["dapui_config"] = function()
      dapui.close()
    end
    dap.listeners.before.event_exited["dapui_config"] = function()
      dapui.close()
    end

    -- coreclr setup
    dap.adapters.coreclr = {
      type = "executable",
      command = vim.fn.expand("/usr/local/bin/netcoredbg/netcoredbg"),
      args = { "--interpreter=vscode" },
    }

    dap.configurations.cs = {
      {
        type = "coreclr",
        name = "launch - netcoredbg",
        request = "launch",
        program = function()
          vim.cmd("write")
          if os.execute("dotnet build") ~= 0 then
            vim.notify("Build failed", vim.log.levels.ERROR)
            return
          end
          return vim.fn.input("Path to binary: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
        end,
      },
      {
        type = "coreclr",
        name = "attach - netcoredbg",
        request = "attach",
        processId = require("dap.utils").pick_process,
      },
    }

    require("netcoredbg-macOS-arm64").setup(dap)
  end
}

