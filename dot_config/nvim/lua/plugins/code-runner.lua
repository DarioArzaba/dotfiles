return {
  {
    "CRAG666/code_runner.nvim",
    config = function()
      require("code_runner").setup({
        mode = "term",
        focus = true,
        startinsert = false,
        term = {
          position = "bot",
          size = 15,
        },
        filetype = {
          java = {
            "cd $dir &&",
            "javac $fileName &&",
            "java $fileNameWithoutExt"
          },
          python = "python3 -u",
          typescript = "node",
          javascript = "node",
          rust = {
            "cd $dir &&",
            "rustc $fileName &&",
            "$dir/$fileNameWithoutExt"
          },
          c = {
            "cd $dir &&",
            "gcc $fileName -o $fileNameWithoutExt &&",
            "$dir/$fileNameWithoutExt"
          },
          cpp = {
            "cd $dir &&",
            "g++ $fileName -o $fileNameWithoutExt &&",
            "$dir/$fileNameWithoutExt"
          },
          kotlin = {
            "cd $dir &&",
            "kotlinc $fileName -include-runtime -d $fileNameWithoutExt.jar &&",
            "java -jar $fileNameWithoutExt.jar"
          },
          scala = {
            "cd $dir &&",
            "scala $fileName"
          },
          go = "go run",
          dart = "dart run",
          racket = "racket",
          ruby = "ruby",
          php = "php",
          lua = "lua",
        },
      })
    end,
  },
}
