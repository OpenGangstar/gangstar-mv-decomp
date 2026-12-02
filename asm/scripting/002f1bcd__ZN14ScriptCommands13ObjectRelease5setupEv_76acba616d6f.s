/* _ZN14ScriptCommands13ObjectRelease5setupEv
 * ScriptCommands::ObjectRelease::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53570
 * Address: 0x002f1bcd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53570
 * Status: analysis listing
 */

002f1bcc <_ZN14ScriptCommands13ObjectRelease5setupEv>:
  2f1bcc:	b570      	push	{r4, r5, r6, lr}
  2f1bce:	6845      	ldr	r5, [r0, #4]
  2f1bd0:	1c04      	adds	r4, r0, #0
  2f1bd2:	6941      	ldr	r1, [r0, #20]
  2f1bd4:	1c28      	adds	r0, r5, #0
  2f1bd6:	f7f6 f94f 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1bda:	6168      	str	r0, [r5, #20]
  2f1bdc:	6863      	ldr	r3, [r4, #4]
  2f1bde:	695a      	ldr	r2, [r3, #20]
  2f1be0:	2380      	movs	r3, #128
  2f1be2:	011b      	lsls	r3, r3, #4
  2f1be4:	8891      	ldrh	r1, [r2, #4]
  2f1be6:	430b      	orrs	r3, r1
  2f1be8:	8093      	strh	r3, [r2, #4]
  2f1bea:	bd70      	pop	{r4, r5, r6, pc}
