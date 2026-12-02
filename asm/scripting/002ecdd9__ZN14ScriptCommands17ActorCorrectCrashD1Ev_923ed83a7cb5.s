/* _ZN14ScriptCommands17ActorCorrectCrashD1Ev
 * ScriptCommands::ActorCorrectCrash::~ActorCorrectCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47138
 * Address: 0x002ecdd9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47138
 * Status: analysis listing
 */

002ecdd8 <_ZN14ScriptCommands17ActorCorrectCrashD1Ev>:
  2ecdd8:	b510      	push	{r4, lr}
  2ecdda:	4b09      	ldr	r3, [pc, #36]	(2ece00 <_ZN14ScriptCommands17ActorCorrectCrashD1Ev+0x28>)
  2ecddc:	4a09      	ldr	r2, [pc, #36]	(2ece04 <_ZN14ScriptCommands17ActorCorrectCrashD1Ev+0x2c>)
  2ecdde:	1c04      	adds	r4, r0, #0
  2ecde0:	447b      	add	r3, pc
  2ecde2:	589a      	ldr	r2, [r3, r2]
  2ecde4:	3208      	adds	r2, #8
  2ecde6:	6002      	str	r2, [r0, #0]
  2ecde8:	4a07      	ldr	r2, [pc, #28]	(2ece08 <_ZN14ScriptCommands17ActorCorrectCrashD1Ev+0x30>)
  2ecdea:	589a      	ldr	r2, [r3, r2]
  2ecdec:	3208      	adds	r2, #8
  2ecdee:	6082      	str	r2, [r0, #8]
  2ecdf0:	6940      	ldr	r0, [r0, #20]
  2ecdf2:	2800      	cmp	r0, #0
  2ecdf4:	d001      	beq.n	2ecdfa <_ZN14ScriptCommands17ActorCorrectCrashD1Ev+0x22>
  2ecdf6:	f794 fb0f 	bl	281418 <_ZdaPv>
  2ecdfa:	1c20      	adds	r0, r4, #0
  2ecdfc:	bd10      	pop	{r4, pc}
  2ecdfe:	46c0      	nop			(mov r8, r8)
  2ece00:	00386da4 	.word	0x00386da4
  2ece04:	00001814 	.word	0x00001814
  2ece08:	00001770 	.word	0x00001770
