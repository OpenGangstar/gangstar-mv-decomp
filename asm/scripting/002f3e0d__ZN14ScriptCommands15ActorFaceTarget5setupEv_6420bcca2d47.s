/* _ZN14ScriptCommands15ActorFaceTarget5setupEv
 * ScriptCommands::ActorFaceTarget::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61615
 * Address: 0x002f3e0d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61615
 * Status: analysis listing
 */

002f3e0c <_ZN14ScriptCommands15ActorFaceTarget5setupEv>:
  2f3e0c:	b570      	push	{r4, r5, r6, lr}
  2f3e0e:	1c04      	adds	r4, r0, #0
  2f3e10:	b084      	sub	sp, #16
  2f3e12:	6840      	ldr	r0, [r0, #4]
  2f3e14:	69a1      	ldr	r1, [r4, #24]
  2f3e16:	f7f4 f82f 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3e1a:	4b0c      	ldr	r3, [pc, #48]	(2f3e4c <_ZN14ScriptCommands15ActorFaceTarget5setupEv+0x40>)
  2f3e1c:	1c05      	adds	r5, r0, #0
  2f3e1e:	58c6      	ldr	r6, [r0, r3]
  2f3e20:	2e00      	cmp	r6, #0
  2f3e22:	d005      	beq.n	2f3e30 <_ZN14ScriptCommands15ActorFaceTarget5setupEv+0x24>
  2f3e24:	2100      	movs	r1, #0
  2f3e26:	f023 fd09 	bl	31783c <_ZN9Character3aimEb>
  2f3e2a:	7c23      	ldrb	r3, [r4, #16]
  2f3e2c:	2b00      	cmp	r3, #0
  2f3e2e:	d001      	beq.n	2f3e34 <_ZN14ScriptCommands15ActorFaceTarget5setupEv+0x28>
  2f3e30:	b004      	add	sp, #16
  2f3e32:	bd70      	pop	{r4, r5, r6, pc}
  2f3e34:	6833      	ldr	r3, [r6, #0]
  2f3e36:	ac01      	add	r4, sp, #4
  2f3e38:	1c20      	adds	r0, r4, #0
  2f3e3a:	1c31      	adds	r1, r6, #0
  2f3e3c:	6ddb      	ldr	r3, [r3, #92]
  2f3e3e:	4798      	blx	r3
  2f3e40:	1c28      	adds	r0, r5, #0
  2f3e42:	1c21      	adds	r1, r4, #0
  2f3e44:	2200      	movs	r2, #0
  2f3e46:	f019 faa5 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  2f3e4a:	e7f1      	b.n	2f3e30 <_ZN14ScriptCommands15ActorFaceTarget5setupEv+0x24>
  2f3e4c:	0000064c 	.word	0x0000064c
