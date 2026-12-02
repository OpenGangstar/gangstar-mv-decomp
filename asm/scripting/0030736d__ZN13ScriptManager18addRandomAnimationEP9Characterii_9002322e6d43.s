/* _ZN13ScriptManager18addRandomAnimationEP9Characterii
 * ScriptManager::addRandomAnimation(Character*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53584
 * Address: 0x0030736d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53584
 * Status: analysis listing
 */

0030736c <_ZN13ScriptManager18addRandomAnimationEP9Characterii>:
  30736c:	b5f0      	push	{r4, r5, r6, r7, lr}
  30736e:	4647      	mov	r7, r8
  307370:	b480      	push	{r7}
  307372:	1c17      	adds	r7, r2, #0
  307374:	22cc      	movs	r2, #204
  307376:	0092      	lsls	r2, r2, #2
  307378:	4698      	mov	r8, r3
  30737a:	1c05      	adds	r5, r0, #0
  30737c:	1c0e      	adds	r6, r1, #0
  30737e:	1883      	adds	r3, r0, r2
  307380:	2400      	movs	r4, #0
  307382:	681a      	ldr	r2, [r3, #0]
  307384:	2a00      	cmp	r2, #0
  307386:	d006      	beq.n	307396 <_ZN13ScriptManager18addRandomAnimationEP9Characterii+0x2a>
  307388:	3401      	adds	r4, #1
  30738a:	3310      	adds	r3, #16
  30738c:	2c08      	cmp	r4, #8
  30738e:	d1f8      	bne.n	307382 <_ZN13ScriptManager18addRandomAnimationEP9Characterii+0x16>
  307390:	bc04      	pop	{r2}
  307392:	4690      	mov	r8, r2
  307394:	bdf0      	pop	{r4, r5, r6, r7, pc}
  307396:	1c28      	adds	r0, r5, #0
  307398:	1c31      	adds	r1, r6, #0
  30739a:	f7ff fd19 	bl	306dd0 <_ZN13ScriptManager21removeRandomAnimationEP9Character>
  30739e:	1c21      	adds	r1, r4, #0
  3073a0:	23ce      	movs	r3, #206
  3073a2:	0124      	lsls	r4, r4, #4
  3073a4:	192c      	adds	r4, r5, r4
  3073a6:	009b      	lsls	r3, r3, #2
  3073a8:	3133      	adds	r1, #51
  3073aa:	4642      	mov	r2, r8
  3073ac:	0109      	lsls	r1, r1, #4
  3073ae:	18e4      	adds	r4, r4, r3
  3073b0:	514e      	str	r6, [r1, r5]
  3073b2:	6022      	str	r2, [r4, #0]
  3073b4:	1869      	adds	r1, r5, r1
  3073b6:	2201      	movs	r2, #1
  3073b8:	604f      	str	r7, [r1, #4]
  3073ba:	1c28      	adds	r0, r5, #0
  3073bc:	4252      	negs	r2, r2
  3073be:	f7ff ffb3 	bl	307328 <_ZN13ScriptManager18setRandomAnimationER20RandomAnimationEntryi>
  3073c2:	e7e5      	b.n	307390 <_ZN13ScriptManager18addRandomAnimationEP9Characterii+0x24>
