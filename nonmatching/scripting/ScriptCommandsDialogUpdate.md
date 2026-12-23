# ScriptCommands::Dialog::update (0x2fca38, 376 B): near match

Source: `ScriptCommandsDialogUpdate.cpp` (unit `script-commands-dialog-update`,
GOT generic, removed from config).

obj_size 376 = retail. The instruction content is the same, but the
blocks are laid out differently. Retail keeps the `index >= 0 && idle`
animation body inline (`cmp r3,#0; beq` skips it) and places the
screen-press/canSkipDialog block and the `index < 0` listen block at the
end through `beq +2; b far` pairs. GCC 4.4 predicts `animationDone == 0`
false and moves the body out of line. Tried: nested `if (speaker &&
animationDone == 0)`, `idle` computed first with split
`index < 0` / `index >= 0` branches (in both orders), and a bool field
(strb, worse).

## Block-order analysis (r19-less, saved form recompiled unchanged)

Only the animation body differs. With the plain test it has a frequency of 1799 and a 29% branch (guarded
call), so it forms its own trace behind the main path. Retail has it straight after the
`index >= 0` / idle test. That needs the idle test to prefer the body when the traces are connected. A
condition evaluated through a temporary (`&&` with a call or other side effect in it) makes that test 50/50
and the body about 2465. This is still not enough: on a tie GCC takes the longer trace, which is the main
path. Something that puts the body above 50% is missing. The form count is at least 5, so nothing was compiled.
