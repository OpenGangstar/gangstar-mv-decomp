/* _ZN14ScriptCommands13ObjectDisable5setupEv
 * ScriptCommands::ObjectDisable::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71708
 * Address: 0x002f1c05  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71708
 * Status: analysis listing
 */

002f1c04 <_ZN14ScriptCommands13ObjectDisable5setupEv>:
  2f1c04:	b570      	push	{r4, r5, r6, lr}
  2f1c06:	6845      	ldr	r5, [r0, #4]
  2f1c08:	6941      	ldr	r1, [r0, #20]
  2f1c0a:	1c04      	adds	r4, r0, #0
  2f1c0c:	1c28      	adds	r0, r5, #0
  2f1c0e:	f7f6 f933 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1c12:	6168      	str	r0, [r5, #20]
  2f1c14:	6863      	ldr	r3, [r4, #4]
  2f1c16:	6958      	ldr	r0, [r3, #20]
  2f1c18:	23ac      	movs	r3, #172
  2f1c1a:	6802      	ldr	r2, [r0, #0]
  2f1c1c:	58d3      	ldr	r3, [r2, r3]
  2f1c1e:	4798      	blx	r3
  2f1c20:	bd70      	pop	{r4, r5, r6, pc}
