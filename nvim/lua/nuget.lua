local M = {}

-- Helper: Find .csproj file starting from the directory of the current file.
local function get_csproj_file(callback)
  -- Get the full path of the current file.
  local current_file = vim.api.nvim_buf_get_name(0)
  local search_dir = ""
  if current_file ~= "" then
    search_dir = vim.fn.fnamemodify(current_file, ":h")
  else
    search_dir = vim.fn.getcwd()
  end

  -- Try to find .csproj files in the current file's directory and its subdirectories.
  local csproj_files = vim.fn.globpath(search_dir, "*.csproj", false, true)
  if #csproj_files == 0 then
    -- Fallback: search upward from the current file's directory.
    local csproj = vim.fn.findfile("*.csproj", search_dir .. ";")
    if csproj ~= "" then
      csproj_files = { csproj }
    end
  end

  if #csproj_files == 0 then
    vim.ui.input({ prompt = "No .csproj found. Enter project file path: " }, function(input)
      if not input or input == "" then
        print("Project file is required.")
        return
      end
      callback(input)
    end)
  elseif #csproj_files == 1 then
    callback(csproj_files[1])
  else
    vim.ui.select(csproj_files, { prompt = "Select a .csproj file:" }, function(choice)
      if not choice then
        print("No project selected.")
        return
      end
      callback(choice)
    end)
  end
end

-- Helper: Run a command and print output.
local function run_cmd(cmd, success_msg)
  vim.fn.jobstart(cmd, {
    stdout_buffered = true,
    on_stdout = function(_, data)
      if data then
        for _, line in ipairs(data) do
          if line and line ~= "" then
            print(line)
          end
        end
      end
    end,
    on_stderr = function(_, data)
      if data then
        for _, line in ipairs(data) do
          if line and line ~= "" then
            print(line)
          end
        end
      end
    end,
    on_exit = function(_, code)
      if code == 0 then
        if success_msg then
          print(success_msg)
        end
      else
        print("Command exited with code " .. code)
      end
    end,
  })
end

-- Install a NuGet package.
function M.install_package()
  vim.ui.input({ prompt = "NuGet Package Name: " }, function(package_name)
    if not package_name or package_name == "" then
      print("Package name cannot be empty.")
      return
    end
    vim.ui.input({ prompt = "Version (leave blank for latest): " }, function(version)
      get_csproj_file(function(csproj_file)
        local cmd = { "dotnet", "add", csproj_file, "package", package_name }
        if version and version ~= "" then
          table.insert(cmd, "--version")
          table.insert(cmd, version)
        end
        run_cmd(cmd, "Package installed successfully.")
      end)
    end)
  end)
end

-- Remove a NuGet package.
function M.remove_package()
  vim.ui.input({ prompt = "NuGet Package Name to remove: " }, function(package_name)
    if not package_name or package_name == "" then
      print("Package name cannot be empty.")
      return
    end
    get_csproj_file(function(csproj_file)
      local cmd = { "dotnet", "remove", csproj_file, "package", package_name }
      run_cmd(cmd, "Package removed successfully.")
    end)
  end)
end

-- List installed NuGet packages.
function M.list_packages()
  get_csproj_file(function(csproj_file)
    local cmd = { "dotnet", "list", csproj_file, "package" }
    vim.fn.jobstart(cmd, {
      stdout_buffered = true,
      on_stdout = function(_, data)
        if data then
          vim.schedule(function()
            local buf = vim.api.nvim_create_buf(false, true)
            vim.api.nvim_buf_set_lines(buf, 0, -1, false, data)
            vim.api.nvim_set_current_buf(buf)
          end)
        end
      end,
      on_stderr = function(_, data)
        if data then
          for _, line in ipairs(data) do
            if line and line ~= "" then
              print(line)
            end
          end
        end
      end,
      on_exit = function(_, code)
        if code ~= 0 then
          print("Error listing packages.")
        end
      end,
    })
  end)
end

-- Update a NuGet package (remove old version and install new one).
function M.update_package()
  vim.ui.input({ prompt = "NuGet Package Name to update: " }, function(package_name)
    if not package_name or package_name == "" then
      print("Package name cannot be empty.")
      return
    end
    vim.ui.input({ prompt = "New Version: " }, function(version)
      if not version or version == "" then
        print("New version is required.")
        return
      end
      get_csproj_file(function(csproj_file)
        local remove_cmd = { "dotnet", "remove", csproj_file, "package", package_name }
        vim.fn.jobstart(remove_cmd, {
          stdout_buffered = true,
          on_stdout = function(_, data)
            if data then
              for _, line in ipairs(data) do
                if line and line ~= "" then
                  print(line)
                end
              end
            end
          end,
          on_stderr = function(_, data)
            if data then
              for _, line in ipairs(data) do
                if line and line ~= "" then
                  print(line)
                end
              end
            end
          end,
          on_exit = function(_, code)
            if code == 0 then
              print("Package removed. Installing new version...")
              local install_cmd = { "dotnet", "add", csproj_file, "package", package_name, "--version", version }
              run_cmd(install_cmd, "Package updated successfully.")
            else
              print("Error removing package, update aborted.")
            end
          end,
        })
      end)
    end)
  end)
end

-- Search for NuGet packages using the NuGet API.
function M.search_package()
  vim.ui.input({ prompt = "Search query: " }, function(query)
    if not query or query == "" then
      print("Search query cannot be empty.")
      return
    end
    local url = "https://api-v2v3search-0.nuget.org/query?q=" .. vim.fn.escape(query, '"') .. "&prerelease=false"
    local cmd = { "curl", "-s", url }
    vim.fn.jobstart(cmd, {
      stdout_buffered = true,
      on_stdout = function(_, data)
        if data then
          local json_text = table.concat(data, "\n")
          local ok, result = pcall(vim.fn.json_decode, json_text)
          if not ok then
            print("Failed to parse search results.")
            return
          end
          if result.data and #result.data > 0 then
            local lines = { "Top results:" }
            for i, pkg in ipairs(result.data) do
              if i > 10 then break end
              table.insert(lines, string.format("%s: %s (Downloads: %d)", pkg.id, pkg.description or "", pkg.totalDownloads or 0))
            end
            vim.schedule(function()
              local buf = vim.api.nvim_create_buf(false, true)
              vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
              vim.api.nvim_set_current_buf(buf)
            end)
          else
            print("No packages found.")
          end
        end
      end,
      on_stderr = function(_, data)
        if data then
          for _, line in ipairs(data) do
            if line and line ~= "" then
              print(line)
            end
          end
        end
      end,
      on_exit = function(_, code)
        if code ~= 0 then
          print("Error searching packages.")
        end
      end,
    })
  end)
end

-- Setup function to register all user commands.
function M.setup()
  vim.api.nvim_create_user_command("NugetInstall", M.install_package, { nargs = 0 })
  vim.api.nvim_create_user_command("NugetRemove", M.remove_package, { nargs = 0 })
  vim.api.nvim_create_user_command("NugetList", M.list_packages, { nargs = 0 })
  vim.api.nvim_create_user_command("NugetUpdate", M.update_package, { nargs = 0 })
  vim.api.nvim_create_user_command("NugetSearch", M.search_package, { nargs = 0 })
end

return M
