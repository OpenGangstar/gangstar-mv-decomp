/* _ZN13ScriptManager10clearPropsEv
 * ScriptManager::clearProps()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71136
 * Address: 0x003076b9  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71136
 * Status: analysis listing
 */

003076b8 <_ZN13ScriptManager10clearPropsEv>:
  3076b8:	b510      	push	{r4, lr}
  3076ba:	23c9      	movs	r3, #201
  3076bc:	009b      	lsls	r3, r3, #2
  3076be:	58c3      	ldr	r3, [r0, r3]
  3076c0:	1c04      	adds	r4, r0, #0
  3076c2:	2b00      	cmp	r3, #0
  3076c4:	d017      	beq.n	3076f6 <_ZN13ScriptManager10clearPropsEv+0x3e>
  3076c6:	1f1a      	subs	r2, r3, #4
  3076c8:	6812      	ldr	r2, [r2, #0]
  3076ca:	0050      	lsls	r0, r2, #1
  3076cc:	1880      	adds	r0, r0, r2
  3076ce:	0080      	lsls	r0, r0, #2
  3076d0:	1818      	adds	r0, r3, r0
  3076d2:	4283      	cmp	r3, r0
  3076d4:	d00c      	beq.n	3076f0 <_ZN13ScriptManager10clearPropsEv+0x38>
  3076d6:	1c02      	adds	r2, r0, #0
  3076d8:	3a0c      	subs	r2, #12
  3076da:	1ad3      	subs	r3, r2, r3
  3076dc:	4a08      	ldr	r2, [pc, #32]	(307700 <_ZN13ScriptManager10clearPropsEv+0x48>)
  3076de:	089b      	lsrs	r3, r3, #2
  3076e0:	4353      	muls	r3, r2
  3076e2:	4a08      	ldr	r2, [pc, #32]	(307704 <_ZN13ScriptManager10clearPropsEv+0x4c>)
  3076e4:	4013      	ands	r3, r2
  3076e6:	220c      	movs	r2, #12
  3076e8:	4252      	negs	r2, r2
  3076ea:	435a      	muls	r2, r3
  3076ec:	3a0c      	subs	r2, #12
  3076ee:	1880      	adds	r0, r0, r2
  3076f0:	3808      	subs	r0, #8
  3076f2:	f779 fe91 	bl	281418 <_ZdaPv>
  3076f6:	23c9      	movs	r3, #201
  3076f8:	009b      	lsls	r3, r3, #2
  3076fa:	2200      	movs	r2, #0
  3076fc:	50e2      	str	r2, [r4, r3]
  3076fe:	bd10      	pop	{r4, pc}
  307700:	2aaaaaab 	.word	0x2aaaaaab
  307704:	3fffffff 	.word	0x3fffffff
