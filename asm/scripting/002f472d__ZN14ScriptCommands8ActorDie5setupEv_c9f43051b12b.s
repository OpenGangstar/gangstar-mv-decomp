/* _ZN14ScriptCommands8ActorDie5setupEv
 * ScriptCommands::ActorDie::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71533
 * Address: 0x002f472d  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71533
 * Status: analysis listing
 */

002f472c <_ZN14ScriptCommands8ActorDie5setupEv>:
  2f472c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f472e:	1c04      	adds	r4, r0, #0
  2f4730:	69a1      	ldr	r1, [r4, #24]
  2f4732:	6840      	ldr	r0, [r0, #4]
  2f4734:	f7f3 fba0 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4738:	6863      	ldr	r3, [r4, #4]
  2f473a:	4e18      	ldr	r6, [pc, #96]	(2f479c <_ZN14ScriptCommands8ActorDie5setupEv+0x70>)
  2f473c:	1c05      	adds	r5, r0, #0
  2f473e:	6158      	str	r0, [r3, #20]
  2f4740:	5983      	ldr	r3, [r0, r6]
  2f4742:	049a      	lsls	r2, r3, #18
  2f4744:	d40b      	bmi.n	2f475e <_ZN14ScriptCommands8ActorDie5setupEv+0x32>
  2f4746:	045a      	lsls	r2, r3, #17
  2f4748:	d408      	bmi.n	2f475c <_ZN14ScriptCommands8ActorDie5setupEv+0x30>
  2f474a:	049a      	lsls	r2, r3, #18
  2f474c:	d406      	bmi.n	2f475c <_ZN14ScriptCommands8ActorDie5setupEv+0x30>
  2f474e:	6828      	ldr	r0, [r5, #0]
  2f4750:	23f4      	movs	r3, #244
  2f4752:	7c21      	ldrb	r1, [r4, #16]
  2f4754:	58c3      	ldr	r3, [r0, r3]
  2f4756:	7c62      	ldrb	r2, [r4, #17]
  2f4758:	1c28      	adds	r0, r5, #0
  2f475a:	4798      	blx	r3
  2f475c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f475e:	1c07      	adds	r7, r0, #0
  2f4760:	372c      	adds	r7, #44
  2f4762:	1c38      	adds	r0, r7, #0
  2f4764:	214a      	movs	r1, #74
  2f4766:	f040 ff57 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  2f476a:	2800      	cmp	r0, #0
  2f476c:	d001      	beq.n	2f4772 <_ZN14ScriptCommands8ActorDie5setupEv+0x46>
  2f476e:	59ab      	ldr	r3, [r5, r6]
  2f4770:	e7e9      	b.n	2f4746 <_ZN14ScriptCommands8ActorDie5setupEv+0x1a>
  2f4772:	1c38      	adds	r0, r7, #0
  2f4774:	2159      	movs	r1, #89
  2f4776:	f040 ff4f 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  2f477a:	2800      	cmp	r0, #0
  2f477c:	d1f7      	bne.n	2f476e <_ZN14ScriptCommands8ActorDie5setupEv+0x42>
  2f477e:	1c38      	adds	r0, r7, #0
  2f4780:	2148      	movs	r1, #72
  2f4782:	f040 ff49 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  2f4786:	2800      	cmp	r0, #0
  2f4788:	d1f1      	bne.n	2f476e <_ZN14ScriptCommands8ActorDie5setupEv+0x42>
  2f478a:	59ab      	ldr	r3, [r5, r6]
  2f478c:	4a04      	ldr	r2, [pc, #16]	(2f47a0 <_ZN14ScriptCommands8ActorDie5setupEv+0x74>)
  2f478e:	401a      	ands	r2, r3
  2f4790:	2380      	movs	r3, #128
  2f4792:	01db      	lsls	r3, r3, #7
  2f4794:	4313      	orrs	r3, r2
  2f4796:	51ab      	str	r3, [r5, r6]
  2f4798:	e7e0      	b.n	2f475c <_ZN14ScriptCommands8ActorDie5setupEv+0x30>
  2f479a:	46c0      	nop			(mov r8, r8)
  2f479c:	00000584 	.word	0x00000584
  2f47a0:	ffffdfff 	.word	0xffffdfff
