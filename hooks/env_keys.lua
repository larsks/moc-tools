-- hooks/env_keys.lua
-- Puts the repo's scripts/ directory on PATH.
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#envkeys

function PLUGIN:EnvKeys(ctx)
    local file = require("file")

    return {
        { key = "PATH", value = file.join_path(ctx.path, "scripts") },
    }
end
