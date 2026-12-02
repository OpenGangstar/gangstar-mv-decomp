/* _ZN6Rocket4LoadERKN7Structs6RocketE
 * Rocket::Load(Structs::Rocket const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51400
 * Address: 0x002c5035  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51400
 * Status: analysis listing
 */

002c5034 <_ZN6Rocket4LoadERKN7Structs6RocketE>:
  2c5034:	b570      	push	{r4, r5, r6, lr}
  2c5036:	1c04      	adds	r4, r0, #0
  2c5038:	2200      	movs	r2, #0
  2c503a:	4e13      	ldr	r6, [pc, #76]	(2c5088 <_ZN6Rocket4LoadERKN7Structs6RocketE+0x54>)
  2c503c:	1c0d      	adds	r5, r1, #0
  2c503e:	f7dc ff43 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  2c5042:	69e0      	ldr	r0, [r4, #28]
  2c5044:	447e      	add	r6, pc
  2c5046:	2800      	cmp	r0, #0
  2c5048:	d001      	beq.n	2c504e <_ZN6Rocket4LoadERKN7Structs6RocketE+0x1a>
  2c504a:	f7bc f9e5 	bl	281418 <_ZdaPv>
  2c504e:	2300      	movs	r3, #0
  2c5050:	61e3      	str	r3, [r4, #28]
  2c5052:	6cab      	ldr	r3, [r5, #72]
  2c5054:	490d      	ldr	r1, [pc, #52]	(2c508c <_ZN6Rocket4LoadERKN7Structs6RocketE+0x58>)
  2c5056:	2248      	movs	r2, #72
  2c5058:	63a3      	str	r3, [r4, #56]
  2c505a:	6ceb      	ldr	r3, [r5, #76]
  2c505c:	1871      	adds	r1, r6, r1
  2c505e:	2058      	movs	r0, #88
  2c5060:	63e3      	str	r3, [r4, #60]
  2c5062:	6dab      	ldr	r3, [r5, #88]
  2c5064:	6423      	str	r3, [r4, #64]
  2c5066:	6d2b      	ldr	r3, [r5, #80]
  2c5068:	6463      	str	r3, [r4, #68]
  2c506a:	6c2b      	ldr	r3, [r5, #64]
  2c506c:	64a3      	str	r3, [r4, #72]
  2c506e:	6d6b      	ldr	r3, [r5, #84]
  2c5070:	64e3      	str	r3, [r4, #76]
  2c5072:	2301      	movs	r3, #1
  2c5074:	f7bc fa54 	bl	281520 <_Z11CustomAllocjPKcii>
  2c5078:	2101      	movs	r1, #1
  2c507a:	1c05      	adds	r5, r0, #0
  2c507c:	2200      	movs	r2, #0
  2c507e:	2301      	movs	r3, #1
  2c5080:	f7e3 fab6 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  2c5084:	61a5      	str	r5, [r4, #24]
  2c5086:	bd70      	pop	{r4, r5, r6, pc}
  2c5088:	003aeb40 	.word	0x003aeb40
  2c508c:	fff4687c 	.word	0xfff4687c
