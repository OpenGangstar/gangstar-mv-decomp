/* _ZN14ScriptCommands12ActorStunned5setupEv
 * ScriptCommands::ActorStunned::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55124
 * Address: 0x002f23e1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55124
 * Status: analysis listing
 */

002f23e0 <_ZN14ScriptCommands12ActorStunned5setupEv>:
  2f23e0:	b570      	push	{r4, r5, r6, lr}
  2f23e2:	6843      	ldr	r3, [r0, #4]
  2f23e4:	24b6      	movs	r4, #182
  2f23e6:	00e4      	lsls	r4, r4, #3
  2f23e8:	695b      	ldr	r3, [r3, #20]
  2f23ea:	1c05      	adds	r5, r0, #0
  2f23ec:	591e      	ldr	r6, [r3, r4]
  2f23ee:	f790 f80b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f23f2:	4b08      	ldr	r3, [pc, #32]	(2f2414 <_ZN14ScriptCommands12ActorStunned5setupEv+0x34>)
  2f23f4:	58c3      	ldr	r3, [r0, r3]
  2f23f6:	6a18      	ldr	r0, [r3, #32]
  2f23f8:	6803      	ldr	r3, [r0, #0]
  2f23fa:	691b      	ldr	r3, [r3, #16]
  2f23fc:	4798      	blx	r3
  2f23fe:	23fa      	movs	r3, #250
  2f2400:	00db      	lsls	r3, r3, #3
  2f2402:	18f6      	adds	r6, r6, r3
  2f2404:	42b0      	cmp	r0, r6
  2f2406:	d303      	bcc.n	2f2410 <_ZN14ScriptCommands12ActorStunned5setupEv+0x30>
  2f2408:	686b      	ldr	r3, [r5, #4]
  2f240a:	2200      	movs	r2, #0
  2f240c:	695b      	ldr	r3, [r3, #20]
  2f240e:	511a      	str	r2, [r3, r4]
  2f2410:	bd70      	pop	{r4, r5, r6, pc}
  2f2412:	46c0      	nop			(mov r8, r8)
  2f2414:	000179bc 	.word	0x000179bc
