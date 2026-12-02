/* _ZN14ScriptCommands17ObjectApplyDamage5setupEv
 * ScriptCommands::ObjectApplyDamage::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50349
 * Address: 0x002f1b99  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50349
 * Status: analysis listing
 */

002f1b98 <_ZN14ScriptCommands17ObjectApplyDamage5setupEv>:
  2f1b98:	b570      	push	{r4, r5, r6, lr}
  2f1b9a:	1c04      	adds	r4, r0, #0
  2f1b9c:	69e1      	ldr	r1, [r4, #28]
  2f1b9e:	6840      	ldr	r0, [r0, #4]
  2f1ba0:	f7f6 f96a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1ba4:	6805      	ldr	r5, [r0, #0]
  2f1ba6:	23b8      	movs	r3, #184
  2f1ba8:	6921      	ldr	r1, [r4, #16]
  2f1baa:	6962      	ldr	r2, [r4, #20]
  2f1bac:	58ec      	ldr	r4, [r5, r3]
  2f1bae:	2300      	movs	r3, #0
  2f1bb0:	47a0      	blx	r4
  2f1bb2:	bd70      	pop	{r4, r5, r6, pc}
