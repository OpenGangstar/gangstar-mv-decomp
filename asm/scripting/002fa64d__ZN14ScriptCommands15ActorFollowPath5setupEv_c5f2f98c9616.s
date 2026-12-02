/* _ZN14ScriptCommands15ActorFollowPath5setupEv
 * ScriptCommands::ActorFollowPath::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67945
 * Address: 0x002fa64d  Size: 0x15a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67945
 * Status: analysis listing
 */

002fa64c <_ZN14ScriptCommands15ActorFollowPath5setupEv>:
  2fa64c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fa64e:	465f      	mov	r7, fp
  2fa650:	4656      	mov	r6, sl
  2fa652:	464d      	mov	r5, r9
  2fa654:	4644      	mov	r4, r8
  2fa656:	b4f0      	push	{r4, r5, r6, r7}
  2fa658:	1c05      	adds	r5, r0, #0
  2fa65a:	b08d      	sub	sp, #52
  2fa65c:	6840      	ldr	r0, [r0, #4]
  2fa65e:	6969      	ldr	r1, [r5, #20]
  2fa660:	f7ed fc0a 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fa664:	686b      	ldr	r3, [r5, #4]
  2fa666:	1c04      	adds	r4, r0, #0
  2fa668:	6158      	str	r0, [r3, #20]
  2fa66a:	238a      	movs	r3, #138
  2fa66c:	00db      	lsls	r3, r3, #3
  2fa66e:	5cc3      	ldrb	r3, [r0, r3]
  2fa670:	2b00      	cmp	r3, #0
  2fa672:	d11c      	bne.n	2fa6ae <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x62>
  2fa674:	ad09      	add	r5, sp, #36
  2fa676:	2300      	movs	r3, #0
  2fa678:	606b      	str	r3, [r5, #4]
  2fa67a:	60ab      	str	r3, [r5, #8]
  2fa67c:	1c29      	adds	r1, r5, #0
  2fa67e:	9309      	str	r3, [sp, #36]
  2fa680:	f017 fe20 	bl	3122c4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  2fa684:	2800      	cmp	r0, #0
  2fa686:	d100      	bne.n	2fa68a <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x3e>
  2fa688:	e07f      	b.n	2fa78a <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x13e>
  2fa68a:	1c20      	adds	r0, r4, #0
  2fa68c:	f794 f860 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa690:	2264      	movs	r2, #100
  2fa692:	2800      	cmp	r0, #0
  2fa694:	d000      	beq.n	2fa698 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x4c>
  2fa696:	e07c      	b.n	2fa792 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x146>
  2fa698:	1c20      	adds	r0, r4, #0
  2fa69a:	1c29      	adds	r1, r5, #0
  2fa69c:	f011 ffe8 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2fa6a0:	b00d      	add	sp, #52
  2fa6a2:	bc3c      	pop	{r2, r3, r4, r5}
  2fa6a4:	4690      	mov	r8, r2
  2fa6a6:	4699      	mov	r9, r3
  2fa6a8:	46a2      	mov	sl, r4
  2fa6aa:	46ab      	mov	fp, r5
  2fa6ac:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa6ae:	2500      	movs	r5, #0
  2fa6b0:	ae09      	add	r6, sp, #36
  2fa6b2:	af06      	add	r7, sp, #24
  2fa6b4:	6075      	str	r5, [r6, #4]
  2fa6b6:	60b5      	str	r5, [r6, #8]
  2fa6b8:	607d      	str	r5, [r7, #4]
  2fa6ba:	60bd      	str	r5, [r7, #8]
  2fa6bc:	1c31      	adds	r1, r6, #0
  2fa6be:	9509      	str	r5, [sp, #36]
  2fa6c0:	9506      	str	r5, [sp, #24]
  2fa6c2:	f017 fda5 	bl	312210 <_ZN9Character15currentWaypointERN6glitch4core8vector3dIfEE>
  2fa6c6:	2800      	cmp	r0, #0
  2fa6c8:	d0ea      	beq.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa6ca:	1c20      	adds	r0, r4, #0
  2fa6cc:	1c39      	adds	r1, r7, #0
  2fa6ce:	f017 fdc7 	bl	312260 <_ZN9Character15getNextWaypointERN6glitch4core8vector3dIfEE>
  2fa6d2:	2800      	cmp	r0, #0
  2fa6d4:	d0e4      	beq.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa6d6:	ab03      	add	r3, sp, #12
  2fa6d8:	4698      	mov	r8, r3
  2fa6da:	6823      	ldr	r3, [r4, #0]
  2fa6dc:	4640      	mov	r0, r8
  2fa6de:	1c21      	adds	r1, r4, #0
  2fa6e0:	6ddb      	ldr	r3, [r3, #92]
  2fa6e2:	4798      	blx	r3
  2fa6e4:	6833      	ldr	r3, [r6, #0]
  2fa6e6:	6876      	ldr	r6, [r6, #4]
  2fa6e8:	9903      	ldr	r1, [sp, #12]
  2fa6ea:	469b      	mov	fp, r3
  2fa6ec:	683b      	ldr	r3, [r7, #0]
  2fa6ee:	9601      	str	r6, [sp, #4]
  2fa6f0:	469a      	mov	sl, r3
  2fa6f2:	4643      	mov	r3, r8
  2fa6f4:	609d      	str	r5, [r3, #8]
  2fa6f6:	4650      	mov	r0, sl
  2fa6f8:	f784 e8d4 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa6fc:	4643      	mov	r3, r8
  2fa6fe:	6859      	ldr	r1, [r3, #4]
  2fa700:	4681      	mov	r9, r0
  2fa702:	6878      	ldr	r0, [r7, #4]
  2fa704:	f784 e8ce 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa708:	4659      	mov	r1, fp
  2fa70a:	1c06      	adds	r6, r0, #0
  2fa70c:	4650      	mov	r0, sl
  2fa70e:	f784 e8ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa712:	9901      	ldr	r1, [sp, #4]
  2fa714:	4680      	mov	r8, r0
  2fa716:	6878      	ldr	r0, [r7, #4]
  2fa718:	f784 e8c4 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa71c:	4649      	mov	r1, r9
  2fa71e:	4682      	mov	sl, r0
  2fa720:	4648      	mov	r0, r9
  2fa722:	f784 ed34 	blx	27f18c <_stack+0x1ff18c>
  2fa726:	1c31      	adds	r1, r6, #0
  2fa728:	4681      	mov	r9, r0
  2fa72a:	1c30      	adds	r0, r6, #0
  2fa72c:	f784 ed2e 	blx	27f18c <_stack+0x1ff18c>
  2fa730:	1c01      	adds	r1, r0, #0
  2fa732:	4648      	mov	r0, r9
  2fa734:	f784 ec52 	blx	27efdc <_stack+0x1fefdc>
  2fa738:	1c29      	adds	r1, r5, #0
  2fa73a:	f784 ec50 	blx	27efdc <_stack+0x1fefdc>
  2fa73e:	4641      	mov	r1, r8
  2fa740:	4681      	mov	r9, r0
  2fa742:	4640      	mov	r0, r8
  2fa744:	f784 ed22 	blx	27f18c <_stack+0x1ff18c>
  2fa748:	4651      	mov	r1, sl
  2fa74a:	1c06      	adds	r6, r0, #0
  2fa74c:	4650      	mov	r0, sl
  2fa74e:	f784 ed1e 	blx	27f18c <_stack+0x1ff18c>
  2fa752:	1c01      	adds	r1, r0, #0
  2fa754:	1c30      	adds	r0, r6, #0
  2fa756:	f784 ec42 	blx	27efdc <_stack+0x1fefdc>
  2fa75a:	1c29      	adds	r1, r5, #0
  2fa75c:	f784 ec3e 	blx	27efdc <_stack+0x1fefdc>
  2fa760:	1c01      	adds	r1, r0, #0
  2fa762:	4648      	mov	r0, r9
  2fa764:	f784 ea3c 	blx	27ebe0 <_stack+0x1febe0>
  2fa768:	2800      	cmp	r0, #0
  2fa76a:	d099      	beq.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa76c:	1c39      	adds	r1, r7, #0
  2fa76e:	1c20      	adds	r0, r4, #0
  2fa770:	f017 fda8 	bl	3122c4 <_ZN9Character12nextWaypointERN6glitch4core8vector3dIfEE>
  2fa774:	1c20      	adds	r0, r4, #0
  2fa776:	f793 ffeb 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa77a:	2264      	movs	r2, #100
  2fa77c:	2800      	cmp	r0, #0
  2fa77e:	d10f      	bne.n	2fa7a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x154>
  2fa780:	1c20      	adds	r0, r4, #0
  2fa782:	1c39      	adds	r1, r7, #0
  2fa784:	f011 ff74 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2fa788:	e78a      	b.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa78a:	1c20      	adds	r0, r4, #0
  2fa78c:	f011 fd1a 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2fa790:	e786      	b.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa792:	22fa      	movs	r2, #250
  2fa794:	0052      	lsls	r2, r2, #1
  2fa796:	1c20      	adds	r0, r4, #0
  2fa798:	1c29      	adds	r1, r5, #0
  2fa79a:	f011 ff69 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2fa79e:	e77f      	b.n	2fa6a0 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x54>
  2fa7a0:	22fa      	movs	r2, #250
  2fa7a2:	0052      	lsls	r2, r2, #1
  2fa7a4:	e7ec      	b.n	2fa780 <_ZN14ScriptCommands15ActorFollowPath5setupEv+0x134>
