/* _ZN14ScriptCommands9ActorSail5setupEv
 * ScriptCommands::ActorSail::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56174
 * Address: 0x002f4565  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56174
 * Status: analysis listing
 */

002f4564 <_ZN14ScriptCommands9ActorSail5setupEv>:
  2f4564:	b500      	push	{lr}
  2f4566:	6843      	ldr	r3, [r0, #4]
  2f4568:	b085      	sub	sp, #20
  2f456a:	6958      	ldr	r0, [r3, #20]
  2f456c:	4b0d      	ldr	r3, [pc, #52]	(2f45a4 <_ZN14ScriptCommands9ActorSail5setupEv+0x40>)
  2f456e:	58c3      	ldr	r3, [r0, r3]
  2f4570:	075a      	lsls	r2, r3, #29
  2f4572:	d404      	bmi.n	2f457e <_ZN14ScriptCommands9ActorSail5setupEv+0x1a>
  2f4574:	23bc      	movs	r3, #188
  2f4576:	00db      	lsls	r3, r3, #3
  2f4578:	58c3      	ldr	r3, [r0, r3]
  2f457a:	2b00      	cmp	r3, #0
  2f457c:	d00e      	beq.n	2f459c <_ZN14ScriptCommands9ActorSail5setupEv+0x38>
  2f457e:	4b0a      	ldr	r3, [pc, #40]	(2f45a8 <_ZN14ScriptCommands9ActorSail5setupEv+0x44>)
  2f4580:	a901      	add	r1, sp, #4
  2f4582:	58c3      	ldr	r3, [r0, r3]
  2f4584:	9301      	str	r3, [sp, #4]
  2f4586:	23a3      	movs	r3, #163
  2f4588:	00db      	lsls	r3, r3, #3
  2f458a:	58c3      	ldr	r3, [r0, r3]
  2f458c:	604b      	str	r3, [r1, #4]
  2f458e:	4b07      	ldr	r3, [pc, #28]	(2f45ac <_ZN14ScriptCommands9ActorSail5setupEv+0x48>)
  2f4590:	58c3      	ldr	r3, [r0, r3]
  2f4592:	608b      	str	r3, [r1, #8]
  2f4594:	f021 f834 	bl	315600 <_ZN9Character5driveERKN6glitch4core8vector3dIfEE>
  2f4598:	b005      	add	sp, #20
  2f459a:	bd00      	pop	{pc}
  2f459c:	f01b fa0a 	bl	30f9b4 <_ZN9Character4sailEv>
  2f45a0:	e7fa      	b.n	2f4598 <_ZN14ScriptCommands9ActorSail5setupEv+0x34>
  2f45a2:	46c0      	nop			(mov r8, r8)
  2f45a4:	00000584 	.word	0x00000584
  2f45a8:	00000514 	.word	0x00000514
  2f45ac:	0000051c 	.word	0x0000051c
