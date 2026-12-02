/* _ZN14ScriptCommands15ActorFollowPath4skipEv
 * ScriptCommands::ActorFollowPath::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59440
 * Address: 0x002f46c5  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59440
 * Status: analysis listing
 */

002f46c4 <_ZN14ScriptCommands15ActorFollowPath4skipEv>:
  2f46c4:	b570      	push	{r4, r5, r6, lr}
  2f46c6:	6843      	ldr	r3, [r0, #4]
  2f46c8:	b084      	sub	sp, #16
  2f46ca:	695c      	ldr	r4, [r3, #20]
  2f46cc:	4b15      	ldr	r3, [pc, #84]	(2f4724 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x60>)
  2f46ce:	5ce3      	ldrb	r3, [r4, r3]
  2f46d0:	2b00      	cmp	r3, #0
  2f46d2:	d10a      	bne.n	2f46ea <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x26>
  2f46d4:	ad01      	add	r5, sp, #4
  2f46d6:	2300      	movs	r3, #0
  2f46d8:	1c20      	adds	r0, r4, #0
  2f46da:	1c29      	adds	r1, r5, #0
  2f46dc:	9301      	str	r3, [sp, #4]
  2f46de:	606b      	str	r3, [r5, #4]
  2f46e0:	60ab      	str	r3, [r5, #8]
  2f46e2:	f01d fdef 	bl	3122c4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  2f46e6:	2800      	cmp	r0, #0
  2f46e8:	d101      	bne.n	2f46ee <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x2a>
  2f46ea:	b004      	add	sp, #16
  2f46ec:	bd70      	pop	{r4, r5, r6, pc}
  2f46ee:	4b0e      	ldr	r3, [pc, #56]	(2f4728 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x64>)
  2f46f0:	58e3      	ldr	r3, [r4, r3]
  2f46f2:	055a      	lsls	r2, r3, #21
  2f46f4:	d405      	bmi.n	2f4702 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x3e>
  2f46f6:	6823      	ldr	r3, [r4, #0]
  2f46f8:	1c20      	adds	r0, r4, #0
  2f46fa:	1c29      	adds	r1, r5, #0
  2f46fc:	6edb      	ldr	r3, [r3, #108]
  2f46fe:	4798      	blx	r3
  2f4700:	e7f3      	b.n	2f46ea <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x26>
  2f4702:	6823      	ldr	r3, [r4, #0]
  2f4704:	2686      	movs	r6, #134
  2f4706:	0076      	lsls	r6, r6, #1
  2f4708:	599b      	ldr	r3, [r3, r6]
  2f470a:	1c20      	adds	r0, r4, #0
  2f470c:	4798      	blx	r3
  2f470e:	2800      	cmp	r0, #0
  2f4710:	d0f1      	beq.n	2f46f6 <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x32>
  2f4712:	6823      	ldr	r3, [r4, #0]
  2f4714:	1c20      	adds	r0, r4, #0
  2f4716:	599b      	ldr	r3, [r3, r6]
  2f4718:	4798      	blx	r3
  2f471a:	6803      	ldr	r3, [r0, #0]
  2f471c:	1c29      	adds	r1, r5, #0
  2f471e:	6edb      	ldr	r3, [r3, #108]
  2f4720:	4798      	blx	r3
  2f4722:	e7e2      	b.n	2f46ea <_ZN14ScriptCommands15ActorFollowPath4skipEv+0x26>
  2f4724:	000005e4 	.word	0x000005e4
  2f4728:	00000584 	.word	0x00000584
