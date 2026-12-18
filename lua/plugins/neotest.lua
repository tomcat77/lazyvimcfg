return {
    {
        "nvim-neotest/neotest",
        opts = function(_, opts)
            local java = require("neotest-java")({
                jvm_args = { "-Dapi.version=1.44" },
                env = { API_VERSION = "1.44" },
            })
            local is_test_file = java.is_test_file
            java.is_test_file = function(path)
                return vim.endswith(path, ".java") and is_test_file(path)
            end
            table.insert(opts.adapters, java)

            local root = vim.fs.root(0, ".git") or vim.fs.root(vim.uv.cwd(), ".git")
            local solution = root and root .. "/src/CUSTIS.Modeus.LmsAdapter.sln"
            if solution and vim.fn.filereadable(solution) == 1 then
                local vstest = require("neotest-vstest")({
                    solution_selector = function()
                        return solution
                    end,
                    build_opts = { additional_args = { "-p:WarningsNotAsErrors=1591%3BNU1902" } },
                })
                local find_root = vstest.root
                vstest.root = function(path)
                    find_root(path)
                    return root
                end
                -- The solution is in src/, while its test projects are in tests/.
                opts.projects = opts.projects or {}
                opts.projects[root] = { adapters = { vstest } }
            end
        end,
    },
}
