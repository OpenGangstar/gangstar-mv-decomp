/* _ZN4Item5placeEiN6glitch4core8vector3dIfEE
 * Item::place(int, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49163
 * Address: 0x00322e35  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49163
 * Status: analysis listing
 */

00322e34 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE>:
  322e34:	b570      	push	{r4, r5, r6, lr}
  322e36:	4c1f      	ldr	r4, [pc, #124]	(322eb4 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x80>)
  322e38:	b082      	sub	sp, #8
  322e3a:	1c0e      	adds	r6, r1, #0
  322e3c:	447c      	add	r4, pc
  322e3e:	2810      	cmp	r0, #16
  322e40:	d831      	bhi.n	322ea6 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x72>
  322e42:	4b1d      	ldr	r3, [pc, #116]	(322eb8 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x84>)
  322e44:	0080      	lsls	r0, r0, #2
  322e46:	18e3      	adds	r3, r4, r3
  322e48:	58c1      	ldr	r1, [r0, r3]
  322e4a:	1c4b      	adds	r3, r1, #1
  322e4c:	d02b      	beq.n	322ea6 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x72>
  322e4e:	4b1b      	ldr	r3, [pc, #108]	(322ebc <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x88>)
  322e50:	58e5      	ldr	r5, [r4, r3]
  322e52:	6828      	ldr	r0, [r5, #0]
  322e54:	f77b ffac 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  322e58:	4a19      	ldr	r2, [pc, #100]	(322ec0 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x8c>)
  322e5a:	9001      	str	r0, [sp, #4]
  322e5c:	1c03      	adds	r3, r0, #0
  322e5e:	2124      	movs	r1, #36
  322e60:	58a2      	ldr	r2, [r4, r2]
  322e62:	5c5b      	ldrb	r3, [r3, r1]
  322e64:	6828      	ldr	r0, [r5, #0]
  322e66:	56d1      	ldrsb	r1, [r2, r3]
  322e68:	f77a fd1e 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  322e6c:	9801      	ldr	r0, [sp, #4]
  322e6e:	1c31      	adds	r1, r6, #0
  322e70:	6803      	ldr	r3, [r0, #0]
  322e72:	6edb      	ldr	r3, [r3, #108]
  322e74:	4798      	blx	r3
  322e76:	9b01      	ldr	r3, [sp, #4]
  322e78:	2201      	movs	r2, #1
  322e7a:	8899      	ldrh	r1, [r3, #4]
  322e7c:	430a      	orrs	r2, r1
  322e7e:	809a      	strh	r2, [r3, #4]
  322e80:	9901      	ldr	r1, [sp, #4]
  322e82:	6828      	ldr	r0, [r5, #0]
  322e84:	2201      	movs	r2, #1
  322e86:	f77a fe03 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  322e8a:	9801      	ldr	r0, [sp, #4]
  322e8c:	f7ff f898 	bl	321fc0 <_ZN4Item6unlockEv>
  322e90:	4b0c      	ldr	r3, [pc, #48]	(322ec4 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x90>)
  322e92:	58e0      	ldr	r0, [r4, r3]
  322e94:	6841      	ldr	r1, [r0, #4]
  322e96:	6883      	ldr	r3, [r0, #8]
  322e98:	4299      	cmp	r1, r3
  322e9a:	d006      	beq.n	322eaa <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x76>
  322e9c:	9b01      	ldr	r3, [sp, #4]
  322e9e:	600b      	str	r3, [r1, #0]
  322ea0:	6843      	ldr	r3, [r0, #4]
  322ea2:	3304      	adds	r3, #4
  322ea4:	6043      	str	r3, [r0, #4]
  322ea6:	b002      	add	sp, #8
  322ea8:	bd70      	pop	{r4, r5, r6, pc}
  322eaa:	aa01      	add	r2, sp, #4
  322eac:	f7ff ff82 	bl	322db4 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  322eb0:	e7f9      	b.n	322ea6 <_ZN4Item5placeEiN6glitch4core8vector3dIfEE+0x72>
  322eb2:	46c0      	nop			(mov r8, r8)
  322eb4:	00350d48 	.word	0x00350d48
  322eb8:	fff49ee8 	.word	0xfff49ee8
  322ebc:	000021ac 	.word	0x000021ac
  322ec0:	000005a4 	.word	0x000005a4
  322ec4:	00003554 	.word	0x00003554
