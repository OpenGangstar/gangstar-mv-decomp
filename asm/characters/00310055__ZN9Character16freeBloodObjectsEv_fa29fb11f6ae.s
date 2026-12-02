/* _ZN9Character16freeBloodObjectsEv
 * Character::freeBloodObjects()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54535
 * Address: 0x00310055  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54535
 * Status: analysis listing
 */

00310054 <_ZN9Character16freeBloodObjectsEv>:
  310054:	b570      	push	{r4, r5, r6, lr}
  310056:	4c10      	ldr	r4, [pc, #64]	(310098 <_ZN9Character16freeBloodObjectsEv+0x44>)
  310058:	4b10      	ldr	r3, [pc, #64]	(31009c <_ZN9Character16freeBloodObjectsEv+0x48>)
  31005a:	447c      	add	r4, pc
  31005c:	58e3      	ldr	r3, [r4, r3]
  31005e:	781b      	ldrb	r3, [r3, #0]
  310060:	2b00      	cmp	r3, #0
  310062:	d017      	beq.n	310094 <_ZN9Character16freeBloodObjectsEv+0x40>
  310064:	f7a3 fc60 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310068:	4b0d      	ldr	r3, [pc, #52]	(3100a0 <_ZN9Character16freeBloodObjectsEv+0x4c>)
  31006a:	2200      	movs	r2, #0
  31006c:	58e6      	ldr	r6, [r4, r3]
  31006e:	6831      	ldr	r1, [r6, #0]
  310070:	f7a3 f9ee 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  310074:	f7a3 fc58 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  310078:	4b0a      	ldr	r3, [pc, #40]	(3100a4 <_ZN9Character16freeBloodObjectsEv+0x50>)
  31007a:	58e5      	ldr	r5, [r4, r3]
  31007c:	4b0a      	ldr	r3, [pc, #40]	(3100a8 <_ZN9Character16freeBloodObjectsEv+0x54>)
  31007e:	6829      	ldr	r1, [r5, #0]
  310080:	58e4      	ldr	r4, [r4, r3]
  310082:	6822      	ldr	r2, [r4, #0]
  310084:	f7a3 f9e4 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  310088:	2301      	movs	r3, #1
  31008a:	425b      	negs	r3, r3
  31008c:	6033      	str	r3, [r6, #0]
  31008e:	602b      	str	r3, [r5, #0]
  310090:	2300      	movs	r3, #0
  310092:	6023      	str	r3, [r4, #0]
  310094:	bd70      	pop	{r4, r5, r6, pc}
  310096:	46c0      	nop			(mov r8, r8)
  310098:	00363b2a 	.word	0x00363b2a
  31009c:	000022a8 	.word	0x000022a8
  3100a0:	00002a9c 	.word	0x00002a9c
  3100a4:	00002a98 	.word	0x00002a98
  3100a8:	00001ff4 	.word	0x00001ff4
