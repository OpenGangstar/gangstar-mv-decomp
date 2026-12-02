/* _ZN11LevelObject13dropSceneNodeEv
 * LevelObject::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71176
 * Address: 0x002a1df5  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71176
 * Status: analysis listing
 */

002a1df4 <_ZN11LevelObject13dropSceneNodeEv>:
  2a1df4:	b570      	push	{r4, r5, r6, lr}
  2a1df6:	4d16      	ldr	r5, [pc, #88]	(2a1e50 <_ZN11LevelObject13dropSceneNodeEv+0x5c>)
  2a1df8:	4e16      	ldr	r6, [pc, #88]	(2a1e54 <_ZN11LevelObject13dropSceneNodeEv+0x60>)
  2a1dfa:	2324      	movs	r3, #36
  2a1dfc:	447d      	add	r5, pc
  2a1dfe:	59aa      	ldr	r2, [r5, r6]
  2a1e00:	5cc3      	ldrb	r3, [r0, r3]
  2a1e02:	1c04      	adds	r4, r0, #0
  2a1e04:	5cd3      	ldrb	r3, [r2, r3]
  2a1e06:	2bff      	cmp	r3, #255
  2a1e08:	d020      	beq.n	2a1e4c <_ZN11LevelObject13dropSceneNodeEv+0x58>
  2a1e0a:	6900      	ldr	r0, [r0, #16]
  2a1e0c:	2800      	cmp	r0, #0
  2a1e0e:	d01d      	beq.n	2a1e4c <_ZN11LevelObject13dropSceneNodeEv+0x58>
  2a1e10:	6963      	ldr	r3, [r4, #20]
  2a1e12:	2b00      	cmp	r3, #0
  2a1e14:	d009      	beq.n	2a1e2a <_ZN11LevelObject13dropSceneNodeEv+0x36>
  2a1e16:	2325      	movs	r3, #37
  2a1e18:	5ce3      	ldrb	r3, [r4, r3]
  2a1e1a:	2bff      	cmp	r3, #255
  2a1e1c:	d005      	beq.n	2a1e2a <_ZN11LevelObject13dropSceneNodeEv+0x36>
  2a1e1e:	2101      	movs	r1, #1
  2a1e20:	1c20      	adds	r0, r4, #0
  2a1e22:	4249      	negs	r1, r1
  2a1e24:	f7ff ff54 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  2a1e28:	6920      	ldr	r0, [r4, #16]
  2a1e2a:	6803      	ldr	r3, [r0, #0]
  2a1e2c:	2100      	movs	r1, #0
  2a1e2e:	6c9b      	ldr	r3, [r3, #72]
  2a1e30:	4798      	blx	r3
  2a1e32:	f011 fd79 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a1e36:	2324      	movs	r3, #36
  2a1e38:	59aa      	ldr	r2, [r5, r6]
  2a1e3a:	5ce3      	ldrb	r3, [r4, r3]
  2a1e3c:	5cd1      	ldrb	r1, [r2, r3]
  2a1e3e:	6922      	ldr	r2, [r4, #16]
  2a1e40:	f011 fb06 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  2a1e44:	2800      	cmp	r0, #0
  2a1e46:	d001      	beq.n	2a1e4c <_ZN11LevelObject13dropSceneNodeEv+0x58>
  2a1e48:	2300      	movs	r3, #0
  2a1e4a:	6123      	str	r3, [r4, #16]
  2a1e4c:	bd70      	pop	{r4, r5, r6, pc}
  2a1e4e:	46c0      	nop			(mov r8, r8)
  2a1e50:	003d1d88 	.word	0x003d1d88
  2a1e54:	00001e74 	.word	0x00001e74
