#!/bin/bash
set -e

rojo sourcemap default.project.json --output sourcemap.json
LUAU_LSP_VERSION=$(sed -n 's/^luau-lsp = ".*@\(.*\)"$/\1/p' rokit.toml)
GLOBAL_TYPES="globalTypes.$LUAU_LSP_VERSION.d.lua"
GLOBAL_TYPES_URL="https://raw.githubusercontent.com/JohnnyMorganz/luau-lsp/main/scripts/globalTypes.d.lua"
[ -f "$GLOBAL_TYPES" ] || curl -fsSL -o "$GLOBAL_TYPES" "$GLOBAL_TYPES_URL"

luau-lsp analyze --definitions="$GLOBAL_TYPES" \
    --sourcemap=sourcemap.json \
    --flag:LuauSolverV2=true \
    --flag:LuauSubtypingIterationLimit=40000 \
    --flag:LuauSubtypingRecursionLimit=200 \
    --flag:LuauTypeInferIterationLimit=40000 \
    --flag:LuauTypeInferRecursionLimit=330 \
    --flag:LuauTypeInferTypePackLoopLimit=10000 \
    --flag:LuauSolverConstraintLimit=2000 \
    --flag:LuauSolverRecursionLimit=1000 \
    --flag:LuauSimplificationComplexityLimit=16 \
    --flag:LuauTypeSimplificationIterationLimit=256 \
    --flag:LuauUnifierRecursionLimit=200 \
    --flag:LuauCheckRecursionLimit=600 \
    --flag:LuauConstraintGeneratorRecursionLimit=600 \
    --flag:LuauVisitRecursionLimit=1000 \
    --ignore="**/.pesde/**" \
    --ignore="roblox_packages/**" \
    --ignore="lune_packages/**" \
    --ignore="out/**" \
    --ignore="bin/**" \
    --ignore="globalTypes.d.lua" \
    --ignore="globalTypes.*.d.lua" \
    --ignore="events-client" \
    --ignore="events-server" \
    --ignore="server.luau" \
    --ignore="client.luau" \
    src/