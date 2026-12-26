export type Read<T> = (() -> T) | T

-- `T | () -> T` -> `T`
export type function Unread(value: type)
    if value.tag == "function" then
        local returns = value:returns().head
        return if returns and returns[1] then returns[1] else types.singleton(nil)
    end
    if value.tag ~= "union" then return value end

    local parts = {}
    for _, part in value:components() do
        local inner = Unread(part)
        if not table.find(parts, inner) then table.insert(parts, inner) end
    end
    return if #parts == 1 then parts[1] else types.unionof(unpack(parts))
end

local function read<T>(value: Read<T>): T
    return if type(value) == "function" then value() else value
end

return (read :: any) :: <V>(value: V) -> Unread<V>
