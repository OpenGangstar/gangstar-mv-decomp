/* _ZN5Trail4InitEiiiff
 * Trail::Init(int, int, int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68861
 * Address: 0x002e29c9  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68861
 * Status: analysis listing
 */

002e29c8 <_ZN5Trail4InitEiiiff>:
  2e29c8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e29ca:	1c0c      	adds	r4, r1, #0
  2e29cc:	9907      	ldr	r1, [sp, #28]
  2e29ce:	1c05      	adds	r5, r0, #0
  2e29d0:	60c2      	str	r2, [r0, #12]
  2e29d2:	1c08      	adds	r0, r1, #0
  2e29d4:	1c1f      	adds	r7, r3, #0
  2e29d6:	f79c ebda 	blx	27f18c <_stack+0x1ff18c>
  2e29da:	9906      	ldr	r1, [sp, #24]
  2e29dc:	63e8      	str	r0, [r5, #60]
  2e29de:	606f      	str	r7, [r5, #4]
  2e29e0:	1c28      	adds	r0, r5, #0
  2e29e2:	f7ff f8ff 	bl	2e1be4 <_ZN5Trail15SetSegmentWidthEf>
  2e29e6:	4e18      	ldr	r6, [pc, #96]	(2e2a48 <_ZN5Trail4InitEiiiff+0x80>)
  2e29e8:	0063      	lsls	r3, r4, #1
  2e29ea:	61eb      	str	r3, [r5, #28]
  2e29ec:	4917      	ldr	r1, [pc, #92]	(2e2a4c <_ZN5Trail4InitEiiiff+0x84>)
  2e29ee:	1e63      	subs	r3, r4, #1
  2e29f0:	005a      	lsls	r2, r3, #1
  2e29f2:	616b      	str	r3, [r5, #20]
  2e29f4:	00e0      	lsls	r0, r4, #3
  2e29f6:	009b      	lsls	r3, r3, #2
  2e29f8:	447e      	add	r6, pc
  2e29fa:	61aa      	str	r2, [r5, #24]
  2e29fc:	1b00      	subs	r0, r0, r4
  2e29fe:	189a      	adds	r2, r3, r2
  2e2a00:	622a      	str	r2, [r5, #32]
  2e2a02:	612c      	str	r4, [r5, #16]
  2e2a04:	0080      	lsls	r0, r0, #2
  2e2a06:	1871      	adds	r1, r6, r1
  2e2a08:	223a      	movs	r2, #58
  2e2a0a:	2302      	movs	r3, #2
  2e2a0c:	f79e fd88 	bl	281520 <_Z11CustomAllocjPKcii>
  2e2a10:	2c00      	cmp	r4, #0
  2e2a12:	d00e      	beq.n	2e2a32 <_ZN5Trail4InitEiiiff+0x6a>
  2e2a14:	1c03      	adds	r3, r0, #0
  2e2a16:	2100      	movs	r1, #0
  2e2a18:	2200      	movs	r2, #0
  2e2a1a:	2600      	movs	r6, #0
  2e2a1c:	3101      	adds	r1, #1
  2e2a1e:	601a      	str	r2, [r3, #0]
  2e2a20:	605a      	str	r2, [r3, #4]
  2e2a22:	609a      	str	r2, [r3, #8]
  2e2a24:	60da      	str	r2, [r3, #12]
  2e2a26:	611a      	str	r2, [r3, #16]
  2e2a28:	615a      	str	r2, [r3, #20]
  2e2a2a:	619e      	str	r6, [r3, #24]
  2e2a2c:	331c      	adds	r3, #28
  2e2a2e:	42a1      	cmp	r1, r4
  2e2a30:	d1f4      	bne.n	2e2a1c <_ZN5Trail4InitEiiiff+0x54>
  2e2a32:	2300      	movs	r3, #0
  2e2a34:	2244      	movs	r2, #68
  2e2a36:	6268      	str	r0, [r5, #36]
  2e2a38:	656b      	str	r3, [r5, #84]
  2e2a3a:	1c28      	adds	r0, r5, #0
  2e2a3c:	54ab      	strb	r3, [r5, r2]
  2e2a3e:	f7ff fd7b 	bl	2e2538 <_ZN5Trail19CreateMeshSceneNodeEv>
  2e2a42:	2001      	movs	r0, #1
  2e2a44:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e2a46:	46c0      	nop			(mov r8, r8)
  2e2a48:	0039118c 	.word	0x0039118c
  2e2a4c:	fff47b80 	.word	0xfff47b80
