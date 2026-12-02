/* _ZN14ScriptCommands16ActorLowerWeapon5setupEv
 * ScriptCommands::ActorLowerWeapon::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71718
 * Address: 0x002f1e11  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71718
 * Status: analysis listing
 */

002f1e10 <_ZN14ScriptCommands16ActorLowerWeapon5setupEv>:
  2f1e10:	b510      	push	{r4, lr}
  2f1e12:	1c03      	adds	r3, r0, #0
  2f1e14:	6959      	ldr	r1, [r3, #20]
  2f1e16:	6840      	ldr	r0, [r0, #4]
  2f1e18:	f7f6 f82e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1e1c:	6802      	ldr	r2, [r0, #0]
  2f1e1e:	2398      	movs	r3, #152
  2f1e20:	005b      	lsls	r3, r3, #1
  2f1e22:	58d3      	ldr	r3, [r2, r3]
  2f1e24:	4798      	blx	r3
  2f1e26:	bd10      	pop	{r4, pc}
