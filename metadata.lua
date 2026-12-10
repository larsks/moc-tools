-- metadata.lua
-- mise tool-plugin metadata for moc-tools
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html

-- luacheck: ignore 131
PLUGIN = {
    name = "moc-tools",
    version = "0.1.0",
    description = "CLI helpers for browsing GitHub issues and pull requests in the cci-moc org",
    author = "larsks",
    homepage = "https://github.com/larsks/moc-tools",
    license = "MIT",
    systemDependencies = {
        { bin = "git", packages = { brew = "git", apt = "git", dnf = "git" } },
        { bin = "gh", packages = { brew = "gh", apt = "gh", dnf = "gh" } },
        { bin = "fzf", packages = { brew = "fzf", apt = "fzf", dnf = "fzf" } },
    },
}
