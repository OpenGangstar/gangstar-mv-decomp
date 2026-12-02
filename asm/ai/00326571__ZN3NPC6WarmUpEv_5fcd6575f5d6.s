/* _ZN3NPC6WarmUpEv
 * NPC::WarmUp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47124
 * Address: 0x00326571  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47124
 * Status: analysis listing
 */

00326570 <_ZN3NPC6WarmUpEv>:
  326570:	b570      	push	{r4, r5, r6, lr}
  326572:	4c0a      	ldr	r4, [pc, #40]	(32659c <_ZN3NPC6WarmUpEv+0x2c>)
  326574:	1c05      	adds	r5, r0, #0
  326576:	f779 f875 	bl	29f664 <_ZN11LevelObject6WarmUpEv>
  32657a:	4b09      	ldr	r3, [pc, #36]	(3265a0 <_ZN3NPC6WarmUpEv+0x30>)
  32657c:	447c      	add	r4, pc
  32657e:	2624      	movs	r6, #36
  326580:	58e4      	ldr	r4, [r4, r3]
  326582:	5dab      	ldrb	r3, [r5, r6]
  326584:	5ce3      	ldrb	r3, [r4, r3]
  326586:	2bff      	cmp	r3, #255
  326588:	d007      	beq.n	32659a <_ZN3NPC6WarmUpEv+0x2a>
  32658a:	f78d f9cd 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  32658e:	5dab      	ldrb	r3, [r5, r6]
  326590:	1c2a      	adds	r2, r5, #0
  326592:	5ce1      	ldrb	r1, [r4, r3]
  326594:	2309      	movs	r3, #9
  326596:	f78d f8f3 	bl	2b3780 <_ZN16SceneNodeManager6manageEiP11LevelObjecti>
  32659a:	bd70      	pop	{r4, r5, r6, pc}
  32659c:	0034d608 	.word	0x0034d608
  3265a0:	00001e74 	.word	0x00001e74
