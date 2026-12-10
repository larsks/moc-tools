-- hooks/post_install.lua
-- Installs the requested version by cloning the moc-tools repo at that tag.
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#postinstall

function PLUGIN:PostInstall(ctx)
    local cmd = require("cmd")
    local config = require("config")

    cmd.exec(
        "git clone --quiet --depth 1 --branch "
            .. ctx.runtimeVersion
            .. " "
            .. config.repo_url
            .. " "
            .. ctx.rootPath
    )
end
