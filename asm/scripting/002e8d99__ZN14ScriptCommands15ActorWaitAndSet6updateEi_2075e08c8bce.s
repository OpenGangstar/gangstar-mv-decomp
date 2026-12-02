/* _ZN14ScriptCommands15ActorWaitAndSet6updateEi
 * ScriptCommands::ActorWaitAndSet::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57072
 * Address: 0x002e8d99  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57072
 * Status: analysis listing
 */

002e8d98 <_ZN14ScriptCommands15ActorWaitAndSet6updateEi>:
  2e8d98:	b510      	push	{r4, lr}
  2e8d9a:	6a43      	ldr	r3, [r0, #36]
  2e8d9c:	4a0c      	ldr	r2, [pc, #48]	(2e8dd0 <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x38>)
  2e8d9e:	1c04      	adds	r4, r0, #0
  2e8da0:	4293      	cmp	r3, r2
  2e8da2:	d005      	beq.n	2e8db0 <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x18>
  2e8da4:	1a5b      	subs	r3, r3, r1
  2e8da6:	6263      	str	r3, [r4, #36]
  2e8da8:	2b00      	cmp	r3, #0
  2e8daa:	dd07      	ble.n	2e8dbc <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x24>
  2e8dac:	2001      	movs	r0, #1
  2e8dae:	bd10      	pop	{r4, pc}
  2e8db0:	6a03      	ldr	r3, [r0, #32]
  2e8db2:	6243      	str	r3, [r0, #36]
  2e8db4:	1a5b      	subs	r3, r3, r1
  2e8db6:	6263      	str	r3, [r4, #36]
  2e8db8:	2b00      	cmp	r3, #0
  2e8dba:	dcf7      	bgt.n	2e8dac <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x14>
  2e8dbc:	6863      	ldr	r3, [r4, #4]
  2e8dbe:	6921      	ldr	r1, [r4, #16]
  2e8dc0:	69e2      	ldr	r2, [r4, #28]
  2e8dc2:	6958      	ldr	r0, [r3, #20]
  2e8dc4:	6803      	ldr	r3, [r0, #0]
  2e8dc6:	6b9b      	ldr	r3, [r3, #56]
  2e8dc8:	4798      	blx	r3
  2e8dca:	4b01      	ldr	r3, [pc, #4]	(2e8dd0 <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x38>)
  2e8dcc:	6263      	str	r3, [r4, #36]
  2e8dce:	e7ed      	b.n	2e8dac <_ZN14ScriptCommands15ActorWaitAndSet6updateEi+0x14>
  2e8dd0:	ffffd8f1 	.word	0xffffd8f1
