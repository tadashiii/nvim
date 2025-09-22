--Surround
return {
    "echasnovski/mini.surround",
    event = "VeryLazy",
    opts = {
        mappings = {
            add =            "ys",
            delete =         "ds",
            replace =        "cs",
            find =           "sf",
            find_left =      "sF",
            highlight =      "sh",
            update_n_lines = "sn",
            suffix_last =    "l",
            suffix_next =    "n",
        },
    },
    config = function(_, opts) 
        require("mini.surround").setup(opts) 
    end,
}
