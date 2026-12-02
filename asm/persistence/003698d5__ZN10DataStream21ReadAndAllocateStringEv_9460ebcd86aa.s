/* _ZN10DataStream21ReadAndAllocateStringEv
 * DataStream::ReadAndAllocateString()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51196
 * Address: 0x003698d5  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:DataStream
 * Source file candidate: DataStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51196
 * Status: analysis listing
 */

003698d4 <_ZN10DataStream21ReadAndAllocateStringEv>:
  3698d4:	b570      	push	{r4, r5, r6, lr}
  3698d6:	4c0e      	ldr	r4, [pc, #56]	(369910 <_ZN10DataStream21ReadAndAllocateStringEv+0x3c>)
  3698d8:	1c06      	adds	r6, r0, #0
  3698da:	447c      	add	r4, pc
  3698dc:	f7ff fec2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  3698e0:	1e05      	subs	r5, r0, #0
  3698e2:	d10b      	bne.n	3698fc <_ZN10DataStream21ReadAndAllocateStringEv+0x28>
  3698e4:	4b0b      	ldr	r3, [pc, #44]	(369914 <_ZN10DataStream21ReadAndAllocateStringEv+0x40>)
  3698e6:	58e4      	ldr	r4, [r4, r3]
  3698e8:	6833      	ldr	r3, [r6, #0]
  3698ea:	1c30      	adds	r0, r6, #0
  3698ec:	1c2a      	adds	r2, r5, #0
  3698ee:	68db      	ldr	r3, [r3, #12]
  3698f0:	1c21      	adds	r1, r4, #0
  3698f2:	4798      	blx	r3
  3698f4:	2300      	movs	r3, #0
  3698f6:	5563      	strb	r3, [r4, r5]
  3698f8:	1c20      	adds	r0, r4, #0
  3698fa:	bd70      	pop	{r4, r5, r6, pc}
  3698fc:	4906      	ldr	r1, [pc, #24]	(369918 <_ZN10DataStream21ReadAndAllocateStringEv+0x44>)
  3698fe:	1c68      	adds	r0, r5, #1
  369900:	22b7      	movs	r2, #183
  369902:	1861      	adds	r1, r4, r1
  369904:	2302      	movs	r3, #2
  369906:	f717 fe0b 	bl	281520 <_Z11CustomAllocjPKcii>
  36990a:	1c04      	adds	r4, r0, #0
  36990c:	e7ec      	b.n	3698e8 <_ZN10DataStream21ReadAndAllocateStringEv+0x14>
  36990e:	46c0      	nop			(mov r8, r8)
  369910:	0030a2aa 	.word	0x0030a2aa
  369914:	000007b0 	.word	0x000007b0
  369918:	fff51440 	.word	0xfff51440
