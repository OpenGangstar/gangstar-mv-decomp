/* _ZN7Structs11Achievement4ReadER10DataStream
 * Structs::Achievement::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63063
 * Address: 0x002cd735  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:meta
 * Source file candidate: Achievements.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63063
 * Status: analysis listing
 */

002cd734 <_ZN7Structs11Achievement4ReadER10DataStream>:
  2cd734:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cd736:	1c05      	adds	r5, r0, #0
  2cd738:	1c08      	adds	r0, r1, #0
  2cd73a:	1c0f      	adds	r7, r1, #0
  2cd73c:	f09b ff92 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd740:	6028      	str	r0, [r5, #0]
  2cd742:	1c38      	adds	r0, r7, #0
  2cd744:	f09b ff8e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd748:	4c11      	ldr	r4, [pc, #68]	(2cd790 <_ZN7Structs11Achievement4ReadER10DataStream+0x5c>)
  2cd74a:	4912      	ldr	r1, [pc, #72]	(2cd794 <_ZN7Structs11Achievement4ReadER10DataStream+0x60>)
  2cd74c:	6068      	str	r0, [r5, #4]
  2cd74e:	447c      	add	r4, pc
  2cd750:	2302      	movs	r3, #2
  2cd752:	0080      	lsls	r0, r0, #2
  2cd754:	1861      	adds	r1, r4, r1
  2cd756:	220c      	movs	r2, #12
  2cd758:	f7b3 fee2 	bl	281520 <_Z11CustomAllocjPKcii>
  2cd75c:	686b      	ldr	r3, [r5, #4]
  2cd75e:	1c06      	adds	r6, r0, #0
  2cd760:	60a8      	str	r0, [r5, #8]
  2cd762:	2b00      	cmp	r3, #0
  2cd764:	dd0b      	ble.n	2cd77e <_ZN7Structs11Achievement4ReadER10DataStream+0x4a>
  2cd766:	2400      	movs	r4, #0
  2cd768:	e000      	b.n	2cd76c <_ZN7Structs11Achievement4ReadER10DataStream+0x38>
  2cd76a:	68ae      	ldr	r6, [r5, #8]
  2cd76c:	1c38      	adds	r0, r7, #0
  2cd76e:	f09b ff79 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd772:	00a3      	lsls	r3, r4, #2
  2cd774:	5198      	str	r0, [r3, r6]
  2cd776:	686b      	ldr	r3, [r5, #4]
  2cd778:	3401      	adds	r4, #1
  2cd77a:	42a3      	cmp	r3, r4
  2cd77c:	dcf5      	bgt.n	2cd76a <_ZN7Structs11Achievement4ReadER10DataStream+0x36>
  2cd77e:	1c38      	adds	r0, r7, #0
  2cd780:	f09b ff70 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd784:	60e8      	str	r0, [r5, #12]
  2cd786:	1c38      	adds	r0, r7, #0
  2cd788:	f09b ff6c 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2cd78c:	6128      	str	r0, [r5, #16]
  2cd78e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cd790:	003a6436 	.word	0x003a6436
  2cd794:	fff471f4 	.word	0xfff471f4
