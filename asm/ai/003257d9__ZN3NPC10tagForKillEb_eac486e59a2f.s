/* _ZN3NPC10tagForKillEb
 * NPC::tagForKill(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67965
 * Address: 0x003257d9  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67965
 * Status: analysis listing
 */

003257d8 <_ZN3NPC10tagForKillEb>:
  3257d8:	b510      	push	{r4, lr}
  3257da:	1c04      	adds	r4, r0, #0
  3257dc:	2900      	cmp	r1, #0
  3257de:	d10e      	bne.n	3257fe <_ZN3NPC10tagForKillEb+0x26>
  3257e0:	4b10      	ldr	r3, [pc, #64]	(325824 <_ZN3NPC10tagForKillEb+0x4c>)
  3257e2:	4a11      	ldr	r2, [pc, #68]	(325828 <_ZN3NPC10tagForKillEb+0x50>)
  3257e4:	58c1      	ldr	r1, [r0, r3]
  3257e6:	400a      	ands	r2, r1
  3257e8:	50c2      	str	r2, [r0, r3]
  3257ea:	2100      	movs	r1, #0
  3257ec:	2201      	movs	r2, #1
  3257ee:	f791 f8a5 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  3257f2:	2101      	movs	r1, #1
  3257f4:	1c20      	adds	r0, r4, #0
  3257f6:	4249      	negs	r1, r1
  3257f8:	f77c fa6a 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  3257fc:	bd10      	pop	{r4, pc}
  3257fe:	4a09      	ldr	r2, [pc, #36]	(325824 <_ZN3NPC10tagForKillEb+0x4c>)
  325800:	2380      	movs	r3, #128
  325802:	039b      	lsls	r3, r3, #14
  325804:	5881      	ldr	r1, [r0, r2]
  325806:	430b      	orrs	r3, r1
  325808:	5083      	str	r3, [r0, r2]
  32580a:	8882      	ldrh	r2, [r0, #4]
  32580c:	2304      	movs	r3, #4
  32580e:	2101      	movs	r1, #1
  325810:	4313      	orrs	r3, r2
  325812:	8083      	strh	r3, [r0, #4]
  325814:	2201      	movs	r2, #1
  325816:	f791 f891 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  32581a:	1c20      	adds	r0, r4, #0
  32581c:	2100      	movs	r1, #0
  32581e:	f77c fa57 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  325822:	e7eb      	b.n	3257fc <_ZN3NPC10tagForKillEb+0x24>
  325824:	000006fc 	.word	0x000006fc
  325828:	ffdfffff 	.word	0xffdfffff
