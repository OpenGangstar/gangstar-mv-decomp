/* _ZN14ScriptCommands11ActorCombat5setupEv
 * ScriptCommands::ActorCombat::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50100
 * Address: 0x002f1dc5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50100
 * Status: analysis listing
 */

002f1dc4 <_ZN14ScriptCommands11ActorCombat5setupEv>:
  2f1dc4:	b510      	push	{r4, lr}
  2f1dc6:	1c03      	adds	r3, r0, #0
  2f1dc8:	6959      	ldr	r1, [r3, #20]
  2f1dca:	6840      	ldr	r0, [r0, #4]
  2f1dcc:	f7f6 f854 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1dd0:	4b05      	ldr	r3, [pc, #20]	(2f1de8 <_ZN14ScriptCommands11ActorCombat5setupEv+0x24>)
  2f1dd2:	58c3      	ldr	r3, [r0, r3]
  2f1dd4:	2b00      	cmp	r3, #0
  2f1dd6:	d000      	beq.n	2f1dda <_ZN14ScriptCommands11ActorCombat5setupEv+0x16>
  2f1dd8:	bd10      	pop	{r4, pc}
  2f1dda:	6803      	ldr	r3, [r0, #0]
  2f1ddc:	2103      	movs	r1, #3
  2f1dde:	2200      	movs	r2, #0
  2f1de0:	6b9b      	ldr	r3, [r3, #56]
  2f1de2:	4798      	blx	r3
  2f1de4:	e7f8      	b.n	2f1dd8 <_ZN14ScriptCommands11ActorCombat5setupEv+0x14>
  2f1de6:	46c0      	nop			(mov r8, r8)
  2f1de8:	0000064c 	.word	0x0000064c
