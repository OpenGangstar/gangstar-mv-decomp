/* _ZN14ScriptCommands10ActorGuard5setupEv
 * ScriptCommands::ActorGuard::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69934
 * Address: 0x002f3ddd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69934
 * Status: analysis listing
 */

002f3ddc <_ZN14ScriptCommands10ActorGuard5setupEv>:
  2f3ddc:	b510      	push	{r4, lr}
  2f3dde:	1c03      	adds	r3, r0, #0
  2f3de0:	6959      	ldr	r1, [r3, #20]
  2f3de2:	6840      	ldr	r0, [r0, #4]
  2f3de4:	f7f4 f848 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3de8:	1c04      	adds	r4, r0, #0
  2f3dea:	f014 ffcd 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3dee:	f012 ffb3 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f3df2:	2800      	cmp	r0, #0
  2f3df4:	d000      	beq.n	2f3df8 <_ZN14ScriptCommands10ActorGuard5setupEv+0x1c>
  2f3df6:	bd10      	pop	{r4, pc}
  2f3df8:	1c20      	adds	r0, r4, #0
  2f3dfa:	f028 fb8b 	bl	31c514 <_ZN9Character14detectIntruderEv>
  2f3dfe:	2800      	cmp	r0, #0
  2f3e00:	d0f9      	beq.n	2f3df6 <_ZN14ScriptCommands10ActorGuard5setupEv+0x1a>
  2f3e02:	4b01      	ldr	r3, [pc, #4]	(2f3e08 <_ZN14ScriptCommands10ActorGuard5setupEv+0x2c>)
  2f3e04:	50e0      	str	r0, [r4, r3]
  2f3e06:	e7f6      	b.n	2f3df6 <_ZN14ScriptCommands10ActorGuard5setupEv+0x1a>
  2f3e08:	0000064c 	.word	0x0000064c
