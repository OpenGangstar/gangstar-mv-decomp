/* _ZN7Vehicle7setAnimEPKcbf
 * Vehicle::setAnim(char const*, bool, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57758
 * Address: 0x00347749  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57758
 * Status: analysis listing
 */

00347748 <_ZN7Vehicle7setAnimEPKcbf>:
  347748:	b5f0      	push	{r4, r5, r6, r7, lr}
  34774a:	4647      	mov	r7, r8
  34774c:	b480      	push	{r7}
  34774e:	1c04      	adds	r4, r0, #0
  347750:	6900      	ldr	r0, [r0, #16]
  347752:	1c0e      	adds	r6, r1, #0
  347754:	4698      	mov	r8, r3
  347756:	f0a1 fecd 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34775a:	6803      	ldr	r3, [r0, #0]
  34775c:	1c31      	adds	r1, r6, #0
  34775e:	26f4      	movs	r6, #244
  347760:	689d      	ldr	r5, [r3, #8]
  347762:	00b6      	lsls	r6, r6, #2
  347764:	682b      	ldr	r3, [r5, #0]
  347766:	1c28      	adds	r0, r5, #0
  347768:	6b9b      	ldr	r3, [r3, #56]
  34776a:	4798      	blx	r3
  34776c:	59a3      	ldr	r3, [r4, r6]
  34776e:	1c07      	adds	r7, r0, #0
  347770:	4298      	cmp	r0, r3
  347772:	d014      	beq.n	34779e <_ZN7Vehicle7setAnimEPKcbf+0x56>
  347774:	682b      	ldr	r3, [r5, #0]
  347776:	1c28      	adds	r0, r5, #0
  347778:	6c5b      	ldr	r3, [r3, #68]
  34777a:	4798      	blx	r3
  34777c:	6803      	ldr	r3, [r0, #0]
  34777e:	4641      	mov	r1, r8
  347780:	6c9b      	ldr	r3, [r3, #72]
  347782:	4798      	blx	r3
  347784:	682b      	ldr	r3, [r5, #0]
  347786:	1c28      	adds	r0, r5, #0
  347788:	1c39      	adds	r1, r7, #0
  34778a:	6b1b      	ldr	r3, [r3, #48]
  34778c:	4798      	blx	r3
  34778e:	1c20      	adds	r0, r4, #0
  347790:	51a7      	str	r7, [r4, r6]
  347792:	6921      	ldr	r1, [r4, #16]
  347794:	f7ff ffc2 	bl	34771c <_ZN7Vehicle21setTransitionCallbackEPN6glitch5scene10ISceneNodeE>
  347798:	1c20      	adds	r0, r4, #0
  34779a:	f7ff ffb3 	bl	347704 <_ZN7Vehicle20playCurAnimFromStartEv>
  34779e:	bc04      	pop	{r2}
  3477a0:	4690      	mov	r8, r2
  3477a2:	bdf0      	pop	{r4, r5, r6, r7, pc}
