/* _ZN8GSUpsell4ctorEPK12StateMachine
 * GSUpsell::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68786
 * Address: 0x0029c4a5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSUpsell
 * Source file candidate: GSUpsell.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68786
 * Status: analysis listing
 */

0029c4a4 <_ZN8GSUpsell4ctorEPK12StateMachine>:
  29c4a4:	b570      	push	{r4, r5, r6, lr}
  29c4a6:	4c0c      	ldr	r4, [pc, #48]	(29c4d8 <_ZN8GSUpsell4ctorEPK12StateMachine+0x34>)
  29c4a8:	4b0c      	ldr	r3, [pc, #48]	(29c4dc <_ZN8GSUpsell4ctorEPK12StateMachine+0x38>)
  29c4aa:	1c05      	adds	r5, r0, #0
  29c4ac:	447c      	add	r4, pc
  29c4ae:	58e3      	ldr	r3, [r4, r3]
  29c4b0:	6818      	ldr	r0, [r3, #0]
  29c4b2:	f0ca fec3 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29c4b6:	f0b9 fd11 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c4ba:	f0b8 fa5d 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  29c4be:	6068      	str	r0, [r5, #4]
  29c4c0:	f0b9 fd0c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c4c4:	f0b8 fc60 	bl	354d88 <_ZN11MenuManager9showTextsEv>
  29c4c8:	f0b9 fd08 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29c4cc:	4904      	ldr	r1, [pc, #16]	(29c4e0 <_ZN8GSUpsell4ctorEPK12StateMachine+0x3c>)
  29c4ce:	2201      	movs	r2, #1
  29c4d0:	1861      	adds	r1, r4, r1
  29c4d2:	f0b8 ffc7 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  29c4d6:	bd70      	pop	{r4, r5, r6, pc}
  29c4d8:	003d76d8 	.word	0x003d76d8
  29c4dc:	00000554 	.word	0x00000554
  29c4e0:	fff45420 	.word	0xfff45420
