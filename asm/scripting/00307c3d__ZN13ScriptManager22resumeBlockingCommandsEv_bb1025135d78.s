/* _ZN13ScriptManager22resumeBlockingCommandsEv
 * ScriptManager::resumeBlockingCommands()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70443
 * Address: 0x00307c3d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70443
 * Status: analysis listing
 */

00307c3c <_ZN13ScriptManager22resumeBlockingCommandsEv>:
  307c3c:	b510      	push	{r4, lr}
  307c3e:	6903      	ldr	r3, [r0, #16]
  307c40:	1c04      	adds	r4, r0, #0
  307c42:	2b00      	cmp	r3, #0
  307c44:	dd03      	ble.n	307c4e <_ZN13ScriptManager22resumeBlockingCommandsEv+0x12>
  307c46:	2b01      	cmp	r3, #1
  307c48:	d002      	beq.n	307c50 <_ZN13ScriptManager22resumeBlockingCommandsEv+0x14>
  307c4a:	3b01      	subs	r3, #1
  307c4c:	6123      	str	r3, [r4, #16]
  307c4e:	bd10      	pop	{r4, pc}
  307c50:	f7c6 f882 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  307c54:	2100      	movs	r1, #0
  307c56:	6840      	ldr	r0, [r0, #4]
  307c58:	f7dd f97e 	bl	2e4f58 <_ZN7Mission6updateEi>
  307c5c:	6923      	ldr	r3, [r4, #16]
  307c5e:	e7f4      	b.n	307c4a <_ZN13ScriptManager22resumeBlockingCommandsEv+0xe>
