return {
    {
        "mfussenegger/nvim-dap",

        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            -- Configure debugging interface
            dapui.setup()

            -- Configure GDB as the debugger
            dap.adapters.gdb = {
                type = "executable",
                command = "gdb",
                args = { "--interpreter=dap" },
            }

            -- C++ debugging configuration
            dap.configurations.cpp = {
                {
                    name = "Launch C++ program",
                    type = "gdb",
                    request = "launch",

                    program = function()
                        return vim.fn.input(
                            "Path to executable: ",
                            vim.fn.getcwd() .. "/",
                            "file"
                        )
                    end,

                    cwd = "${workspaceFolder}",
                    stopAtBeginning = true,
                },
            }

            -- Use the same configuration for C
            dap.configurations.c = dap.configurations.cpp

            -- Open debugging interface when debugging starts
            dap.listeners.after.event_initialized["dapui_config"] =
                function()
                    dapui.open()
                end

            -- Close interface when debugging ends
            dap.listeners.before.event_terminated["dapui_config"] =
                function()
                    dapui.close()
                end

            dap.listeners.before.event_exited["dapui_config"] =
                function()
                    dapui.close()
                end

            -- Debugging keyboard shortcuts
            vim.keymap.set("n", "<F5>", dap.continue,
                { desc = "Start/Continue debugging" })

            vim.keymap.set("n", "<F10>", dap.step_over,
                { desc = "Step over" })

            vim.keymap.set("n", "<F11>", dap.step_into,
                { desc = "Step into" })

            vim.keymap.set("n", "<F12>", dap.step_out,
                { desc = "Step out" })

            vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint,
                { desc = "Toggle breakpoint" })

            vim.keymap.set("n", "<leader>dr", dap.repl.open,
                { desc = "Open debug console" })

            vim.keymap.set("n", "<leader>du", dapui.toggle,
                { desc = "Toggle debug interface" })
        end,
    },
}
