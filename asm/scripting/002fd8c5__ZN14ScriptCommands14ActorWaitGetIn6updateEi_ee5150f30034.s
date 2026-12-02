/* _ZN14ScriptCommands14ActorWaitGetIn6updateEi
 * ScriptCommands::ActorWaitGetIn::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53257
 * Address: 0x002fd8c5  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53257
 * Status: analysis listing
 */

002fd8c4 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi>:
  2fd8c4:	b570      	push	{r4, r5, r6, lr}
  2fd8c6:	6843      	ldr	r3, [r0, #4]
  2fd8c8:	69c1      	ldr	r1, [r0, #28]
  2fd8ca:	2486      	movs	r4, #134
  2fd8cc:	1c18      	adds	r0, r3, #0
  2fd8ce:	695d      	ldr	r5, [r3, #20]
  2fd8d0:	f7ea fad2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fd8d4:	682b      	ldr	r3, [r5, #0]
  2fd8d6:	0064      	lsls	r4, r4, #1
  2fd8d8:	1c06      	adds	r6, r0, #0
  2fd8da:	591b      	ldr	r3, [r3, r4]
  2fd8dc:	1c28      	adds	r0, r5, #0
  2fd8de:	4798      	blx	r3
  2fd8e0:	42b0      	cmp	r0, r6
  2fd8e2:	d001      	beq.n	2fd8e8 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x24>
  2fd8e4:	2000      	movs	r0, #0
  2fd8e6:	bd70      	pop	{r4, r5, r6, pc}
  2fd8e8:	23a0      	movs	r3, #160
  2fd8ea:	009b      	lsls	r3, r3, #2
  2fd8ec:	58c3      	ldr	r3, [r0, r3]
  2fd8ee:	2001      	movs	r0, #1
  2fd8f0:	429d      	cmp	r5, r3
  2fd8f2:	d0f8      	beq.n	2fd8e6 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x22>
  2fd8f4:	4b05      	ldr	r3, [pc, #20]	(2fd90c <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x48>)
  2fd8f6:	58eb      	ldr	r3, [r5, r3]
  2fd8f8:	019a      	lsls	r2, r3, #6
  2fd8fa:	d5f3      	bpl.n	2fd8e4 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x20>
  2fd8fc:	682b      	ldr	r3, [r5, #0]
  2fd8fe:	1c28      	adds	r0, r5, #0
  2fd900:	591b      	ldr	r3, [r3, r4]
  2fd902:	4798      	blx	r3
  2fd904:	1e43      	subs	r3, r0, #1
  2fd906:	4198      	sbcs	r0, r3
  2fd908:	e7ed      	b.n	2fd8e6 <_ZN14ScriptCommands14ActorWaitGetIn6updateEi+0x22>
  2fd90a:	46c0      	nop			(mov r8, r8)
  2fd90c:	00000584 	.word	0x00000584
