# RenderFX::InvokeASCallback(character*, const char*, const as_value*, int) research

Inactive source for
`_ZN8RenderFX16InvokeASCallbackEPN7gameswf9characterEPKcPKNS0_8as_valueEi`
(0x3b39b1, 192 bytes). GOT mode `miami_got_generic_v1`, using the RECIPE.md
flags plus `-fstack-protector`. No credit. Adapted from WCH menufx.cpp; Miami
adds the arguments and count parameters.

Retail flow:
1. Return false for a null character.
2. A sprite (type 2) is used directly. Otherwise use the parent weak_ptr at
   character+60. `get_ptr` is called three times: the null test, the type-2
   test and the final value.
3. `add_ref(character)`.
4. `call_method(sprite->getEnvironment() /*vtable +88*/, character, name, args,
   count)`. It returns a 20-byte tu_string-like value at sp+8, which is then
   destroyed.
5. `drop_ref(character)`, then return true.

Retail registers: r4 character, r6 sprite (reused for character+60 and the
result address), r8 args, sl name.

## Attempts (6)
1. Struct-of-function-pointer vtable, RAII reference: 208 bytes.
2. Parent cached in a local for the type test: 200.
3. Weak pointer reached through `sprite`: 200.
4. Explicit add_ref/drop_ref without RAII: 200.
5. if/else sprite assignment: 196, with the blocks swapped.
6. **Kept:** attempt 4 form, but getEnvironment as a real virtual
   (`SpriteView`, slot +88): 188, non_reloc_diff 56.

## Next hypothesis
Also make `is()` a real virtual on the same class, so that both calls go
through OBJ_TYPE_REF. The extra copy of the sprite register came from the
function-pointer view.
