assert(game, "when using vide outside of Roblox, require lib.luau instead")

local vide = require(script.lib)

export type read<T> = vide.read<T>
export type Read<T> = vide.Read<T>
export type source<T> = vide.source<T>
export type Source<T> = vide.Source<T>
export type spring_patch<T> = vide.spring_patch<T>
export type SpringPatch<T> = vide.SpringPatch<T>
export type context<T> = vide.context<T>
export type Context<T> = vide.Context<T>

return vide
