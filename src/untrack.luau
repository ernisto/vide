local read = require "./read"
local graph = require "./graph"
type Node<T> = graph.Node<T>
local get_scope = graph.get_scope

local function untrack<T>(source: read.Read<T>): T
    if type(source) ~= 'function' then return source end

    local scope = get_scope()
    if not scope then return source() end

    -- kept off node.effect: a rerun while yielded here would call it
    local untracked = scope.untracked
    scope.untracked = true

    local ok, result = xpcall(source, debug.traceback)
    scope.untracked = untracked

    if not ok then error(result, 0) end
    return result :: T
end

return untrack :: ( <T>(fn: () -> T) -> T ) & ( (fn: () -> ()) -> () )
