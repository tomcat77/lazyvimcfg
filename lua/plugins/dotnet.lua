local debugger = vim.fn.stdpath("data") .. "/netcoredbg/netcoredbg"

if vim.fn.has("mac") ~= 1 or vim.uv.os_uname().machine ~= "arm64" or vim.fn.executable(debugger) ~= 1 then
    return {}
end

-- Mason still references the x64 release; use the official macOS ARM64 build.
return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.ensure_installed = vim.tbl_filter(function(package)
                return package ~= "netcoredbg"
            end, opts.ensure_installed)
        end,
    },
    {
        "mfussenegger/nvim-dap",
        opts = function()
            local dap = require("dap")
            if dap.adapters.netcoredbg then
                dap.adapters.netcoredbg.command = debugger
                dap.adapters.coreclr = dap.adapters.netcoredbg
            end
        end,
    },
    {
        "jay-babu/mason-nvim-dap.nvim",
        opts = { automatic_installation = { exclude = { "coreclr" } } },
    },
}
