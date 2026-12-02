/* _ZN10DP_Driving8activateEv
 * DP_Driving::activate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62463
 * Address: 0x00372691  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:DP_Driving; source-marker subsystem differs:core
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62463
 * Status: analysis listing
 */

00372690 <_ZN10DP_Driving8activateEv>:
  372690:	b570      	push	{r4, r5, r6, lr}
  372692:	1c04      	adds	r4, r0, #0
  372694:	f70f feb8 	bl	282408 <_ZN11Application11GetInstanceEv>
  372698:	4b09      	ldr	r3, [pc, #36]	(3726c0 <_ZN10DP_Driving8activateEv+0x30>)
  37269a:	58c0      	ldr	r0, [r0, r3]
  37269c:	f74e fd5c 	bl	2c1158 <_ZNK15CControlManager9getTargetEv>
  3726a0:	1e05      	subs	r5, r0, #0
  3726a2:	d005      	beq.n	3726b0 <_ZN10DP_Driving8activateEv+0x20>
  3726a4:	1c28      	adds	r0, r5, #0
  3726a6:	f72b f865 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  3726aa:	2800      	cmp	r0, #0
  3726ac:	d000      	beq.n	3726b0 <_ZN10DP_Driving8activateEv+0x20>
  3726ae:	60e5      	str	r5, [r4, #12]
  3726b0:	2301      	movs	r3, #1
  3726b2:	425b      	negs	r3, r3
  3726b4:	6123      	str	r3, [r4, #16]
  3726b6:	1c20      	adds	r0, r4, #0
  3726b8:	f000 fa6e 	bl	372b98 <_ZN12DebugProfile8activateEv>
  3726bc:	bd70      	pop	{r4, r5, r6, pc}
  3726be:	46c0      	nop			(mov r8, r8)
  3726c0:	000179e4 	.word	0x000179e4
