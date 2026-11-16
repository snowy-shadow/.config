return {
  cmd = {
    "clangd",
    "--experimental-modules-support",
    -- Format-on-save style when the project has no .clang-format file.
    -- clangd only accepts predefined style names here; "Microsoft" = Allman braces, 4-space indent.
    -- To customize further, drop a .clang-format in the project (or a parent dir), e.g.:
    --   BasedOnStyle: Microsoft
    --   IndentWidth: 2
    "--fallback-style=Microsoft",
  },
}
