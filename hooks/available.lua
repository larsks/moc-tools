-- hooks/available.lua
-- Lists installable versions by reading git tags from the moc-tools repo.
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#available

function PLUGIN:Available(ctx)
    local cmd = require("cmd")
    local semver = require("semver")
    local config = require("config")

    local output = cmd.exec("git ls-remote --tags --refs " .. config.repo_url)

    local versions = {}
    for tag in output:gmatch("refs/tags/([^\r\n]+)") do
        table.insert(versions, tag)
    end

    -- newest first; fall back to a plain string sort for non-semver tags
    table.sort(versions, function(a, b)
        local ok, result = pcall(semver.compare, a, b)
        if ok then
            return result > 0
        end
        return a > b
    end)

    local result = {}
    for _, v in ipairs(versions) do
        table.insert(result, { version = v })
    end

    return result
end
