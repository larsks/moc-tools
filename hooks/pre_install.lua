-- hooks/pre_install.lua
-- No archive to download: PostInstall clones the repo directly.
-- Documentation: https://mise.jdx.dev/tool-plugin-development.html#preinstall

function PLUGIN:PreInstall(ctx)
    return { version = ctx.version }
end
