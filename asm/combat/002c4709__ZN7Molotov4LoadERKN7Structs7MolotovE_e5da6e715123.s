/* _ZN7Molotov4LoadERKN7Structs7MolotovE
 * Molotov::Load(Structs::Molotov const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56192
 * Address: 0x002c4709  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56192
 * Status: analysis listing
 */

002c4708 <_ZN7Molotov4LoadERKN7Structs7MolotovE>:
  2c4708:	b570      	push	{r4, r5, r6, lr}
  2c470a:	1c04      	adds	r4, r0, #0
  2c470c:	2200      	movs	r2, #0
  2c470e:	4e14      	ldr	r6, [pc, #80]	(2c4760 <_ZN7Molotov4LoadERKN7Structs7MolotovE+0x58>)
  2c4710:	1c0d      	adds	r5, r1, #0
  2c4712:	f7dd fbd9 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  2c4716:	69e0      	ldr	r0, [r4, #28]
  2c4718:	447e      	add	r6, pc
  2c471a:	2800      	cmp	r0, #0
  2c471c:	d001      	beq.n	2c4722 <_ZN7Molotov4LoadERKN7Structs7MolotovE+0x1a>
  2c471e:	f7bc fe7b 	bl	281418 <_ZdaPv>
  2c4722:	2300      	movs	r3, #0
  2c4724:	61e3      	str	r3, [r4, #28]
  2c4726:	6cab      	ldr	r3, [r5, #72]
  2c4728:	490e      	ldr	r1, [pc, #56]	(2c4764 <_ZN7Molotov4LoadERKN7Structs7MolotovE+0x5c>)
  2c472a:	2259      	movs	r2, #89
  2c472c:	63a3      	str	r3, [r4, #56]
  2c472e:	6ceb      	ldr	r3, [r5, #76]
  2c4730:	1871      	adds	r1, r6, r1
  2c4732:	2058      	movs	r0, #88
  2c4734:	63e3      	str	r3, [r4, #60]
  2c4736:	6dab      	ldr	r3, [r5, #88]
  2c4738:	6423      	str	r3, [r4, #64]
  2c473a:	6d2b      	ldr	r3, [r5, #80]
  2c473c:	6463      	str	r3, [r4, #68]
  2c473e:	6c2b      	ldr	r3, [r5, #64]
  2c4740:	64a3      	str	r3, [r4, #72]
  2c4742:	6d6b      	ldr	r3, [r5, #84]
  2c4744:	64e3      	str	r3, [r4, #76]
  2c4746:	6c6b      	ldr	r3, [r5, #68]
  2c4748:	6623      	str	r3, [r4, #96]
  2c474a:	2301      	movs	r3, #1
  2c474c:	f7bc fee8 	bl	281520 <_Z11CustomAllocjPKcii>
  2c4750:	2101      	movs	r1, #1
  2c4752:	1c05      	adds	r5, r0, #0
  2c4754:	2200      	movs	r2, #0
  2c4756:	2301      	movs	r3, #1
  2c4758:	f7e3 ff4a 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  2c475c:	61a5      	str	r5, [r4, #24]
  2c475e:	bd70      	pop	{r4, r5, r6, pc}
  2c4760:	003af46c 	.word	0x003af46c
  2c4764:	fff46840 	.word	0xfff46840
