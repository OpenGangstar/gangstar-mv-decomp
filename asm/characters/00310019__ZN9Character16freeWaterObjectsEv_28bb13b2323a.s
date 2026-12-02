/* _ZN9Character16freeWaterObjectsEv
 * Character::freeWaterObjects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53118
 * Address: 0x00310019  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53118
 * Status: analysis listing
 */

00310018 <_ZN9Character16freeWaterObjectsEv>:
  310018:	b570      	push	{r4, r5, r6, lr}
  31001a:	4c0b      	ldr	r4, [pc, #44]	(310048 <_ZN9Character16freeWaterObjectsEv+0x30>)
  31001c:	f7a3 fc84 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310020:	4b0a      	ldr	r3, [pc, #40]	(31004c <_ZN9Character16freeWaterObjectsEv+0x34>)
  310022:	447c      	add	r4, pc
  310024:	2200      	movs	r2, #0
  310026:	58e5      	ldr	r5, [r4, r3]
  310028:	6829      	ldr	r1, [r5, #0]
  31002a:	f7a3 fa11 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  31002e:	f7a3 fc7b 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310032:	4b07      	ldr	r3, [pc, #28]	(310050 <_ZN9Character16freeWaterObjectsEv+0x38>)
  310034:	2200      	movs	r2, #0
  310036:	58e4      	ldr	r4, [r4, r3]
  310038:	6821      	ldr	r1, [r4, #0]
  31003a:	f7a3 fa09 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  31003e:	2301      	movs	r3, #1
  310040:	425b      	negs	r3, r3
  310042:	602b      	str	r3, [r5, #0]
  310044:	6023      	str	r3, [r4, #0]
  310046:	bd70      	pop	{r4, r5, r6, pc}
  310048:	00363b62 	.word	0x00363b62
  31004c:	00000aa0 	.word	0x00000aa0
  310050:	00000ed4 	.word	0x00000ed4
