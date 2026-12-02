/* _ZN14ScriptCommands10ActorGetIn5setupEv
 * ScriptCommands::ActorGetIn::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52576
 * Address: 0x002f4681  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52576
 * Status: analysis listing
 */

002f4680 <_ZN14ScriptCommands10ActorGetIn5setupEv>:
  2f4680:	b570      	push	{r4, r5, r6, lr}
  2f4682:	1c04      	adds	r4, r0, #0
  2f4684:	69a1      	ldr	r1, [r4, #24]
  2f4686:	6840      	ldr	r0, [r0, #4]
  2f4688:	f7f3 fbf6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f468c:	6a21      	ldr	r1, [r4, #32]
  2f468e:	1c05      	adds	r5, r0, #0
  2f4690:	6860      	ldr	r0, [r4, #4]
  2f4692:	f7f3 fbf1 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4696:	7c63      	ldrb	r3, [r4, #17]
  2f4698:	1c01      	adds	r1, r0, #0
  2f469a:	2b00      	cmp	r3, #0
  2f469c:	d10a      	bne.n	2f46b4 <_ZN14ScriptCommands10ActorGetIn5setupEv+0x34>
  2f469e:	23ce      	movs	r3, #206
  2f46a0:	00db      	lsls	r3, r3, #3
  2f46a2:	2202      	movs	r2, #2
  2f46a4:	50ea      	str	r2, [r5, r3]
  2f46a6:	1c28      	adds	r0, r5, #0
  2f46a8:	f018 fae2 	bl	30cc70 <_ZN9Character11initDrivingEP7Vehicle>
  2f46ac:	7c22      	ldrb	r2, [r4, #16]
  2f46ae:	4b04      	ldr	r3, [pc, #16]	(2f46c0 <_ZN14ScriptCommands10ActorGetIn5setupEv+0x40>)
  2f46b0:	54ea      	strb	r2, [r5, r3]
  2f46b2:	bd70      	pop	{r4, r5, r6, pc}
  2f46b4:	23ce      	movs	r3, #206
  2f46b6:	00db      	lsls	r3, r3, #3
  2f46b8:	2201      	movs	r2, #1
  2f46ba:	50ea      	str	r2, [r5, r3]
  2f46bc:	e7f3      	b.n	2f46a6 <_ZN14ScriptCommands10ActorGetIn5setupEv+0x26>
  2f46be:	46c0      	nop			(mov r8, r8)
  2f46c0:	00000454 	.word	0x00000454
