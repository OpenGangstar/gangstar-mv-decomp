/* _ZN7Grenade4LoadERKN7Structs7GrenadeE
 * Grenade::Load(Structs::Grenade const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71790
 * Address: 0x002c3ebd  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71790
 * Status: analysis listing
 */

002c3ebc <_ZN7Grenade4LoadERKN7Structs7GrenadeE>:
  2c3ebc:	b570      	push	{r4, r5, r6, lr}
  2c3ebe:	1c04      	adds	r4, r0, #0
  2c3ec0:	2200      	movs	r2, #0
  2c3ec2:	4e13      	ldr	r6, [pc, #76]	(2c3f10 <_ZN7Grenade4LoadERKN7Structs7GrenadeE+0x54>)
  2c3ec4:	1c0d      	adds	r5, r1, #0
  2c3ec6:	f7dd ffff 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  2c3eca:	69e0      	ldr	r0, [r4, #28]
  2c3ecc:	447e      	add	r6, pc
  2c3ece:	2800      	cmp	r0, #0
  2c3ed0:	d001      	beq.n	2c3ed6 <_ZN7Grenade4LoadERKN7Structs7GrenadeE+0x1a>
  2c3ed2:	f7bd faa1 	bl	281418 <_ZdaPv>
  2c3ed6:	2300      	movs	r3, #0
  2c3ed8:	61e3      	str	r3, [r4, #28]
  2c3eda:	6cab      	ldr	r3, [r5, #72]
  2c3edc:	490d      	ldr	r1, [pc, #52]	(2c3f14 <_ZN7Grenade4LoadERKN7Structs7GrenadeE+0x58>)
  2c3ede:	2257      	movs	r2, #87
  2c3ee0:	63a3      	str	r3, [r4, #56]
  2c3ee2:	6ceb      	ldr	r3, [r5, #76]
  2c3ee4:	1871      	adds	r1, r6, r1
  2c3ee6:	2058      	movs	r0, #88
  2c3ee8:	63e3      	str	r3, [r4, #60]
  2c3eea:	6dab      	ldr	r3, [r5, #88]
  2c3eec:	6423      	str	r3, [r4, #64]
  2c3eee:	6d2b      	ldr	r3, [r5, #80]
  2c3ef0:	6463      	str	r3, [r4, #68]
  2c3ef2:	6c2b      	ldr	r3, [r5, #64]
  2c3ef4:	64a3      	str	r3, [r4, #72]
  2c3ef6:	6d6b      	ldr	r3, [r5, #84]
  2c3ef8:	64e3      	str	r3, [r4, #76]
  2c3efa:	2301      	movs	r3, #1
  2c3efc:	f7bd fb10 	bl	281520 <_Z11CustomAllocjPKcii>
  2c3f00:	2101      	movs	r1, #1
  2c3f02:	1c05      	adds	r5, r0, #0
  2c3f04:	2200      	movs	r2, #0
  2c3f06:	2301      	movs	r3, #1
  2c3f08:	f7e4 fb72 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  2c3f0c:	61a5      	str	r5, [r4, #24]
  2c3f0e:	bd70      	pop	{r4, r5, r6, pc}
  2c3f10:	003afcb8 	.word	0x003afcb8
  2c3f14:	fff46804 	.word	0xfff46804
