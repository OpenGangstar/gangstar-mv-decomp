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
