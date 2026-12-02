/* _ZN14ScriptCommands18VehicleChasePlayer6revertEv
 * ScriptCommands::VehicleChasePlayer::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54871
 * Address: 0x002f1c25  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54871
 * Status: analysis listing
 */

002f1c24 <_ZN14ScriptCommands18VehicleChasePlayer6revertEv>:
  2f1c24:	b510      	push	{r4, lr}
  2f1c26:	1c03      	adds	r3, r0, #0
  2f1c28:	6959      	ldr	r1, [r3, #20]
  2f1c2a:	6840      	ldr	r0, [r0, #4]
  2f1c2c:	f7f6 f924 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1c30:	6802      	ldr	r2, [r0, #0]
  2f1c32:	23ac      	movs	r3, #172
  2f1c34:	58d3      	ldr	r3, [r2, r3]
  2f1c36:	4798      	blx	r3
  2f1c38:	bd10      	pop	{r4, pc}
