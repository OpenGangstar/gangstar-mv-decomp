/* _Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi
 * ParseSceneNodeList(glitch::scene::ISceneNode&, int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69135
 * Address: 0x0031ff09  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ParseSceneNodeList
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69135
 * Status: analysis listing
 */

0031ff08 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi>:
  31ff08:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  31ff0a:	4657      	mov	r7, sl
  31ff0c:	4646      	mov	r6, r8
  31ff0e:	b4c0      	push	{r6, r7}
  31ff10:	22f4      	movs	r2, #244
  31ff12:	4b17      	ldr	r3, [pc, #92]	(31ff70 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x68>)
  31ff14:	5885      	ldr	r5, [r0, r2]
  31ff16:	4a17      	ldr	r2, [pc, #92]	(31ff74 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x6c>)
  31ff18:	447b      	add	r3, pc
  31ff1a:	1c07      	adds	r7, r0, #0
  31ff1c:	37f4      	adds	r7, #244
  31ff1e:	189b      	adds	r3, r3, r2
  31ff20:	468a      	mov	sl, r1
  31ff22:	4698      	mov	r8, r3
  31ff24:	42af      	cmp	r7, r5
  31ff26:	d019      	beq.n	31ff5c <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x54>
  31ff28:	1c2b      	adds	r3, r5, #0
  31ff2a:	1e5a      	subs	r2, r3, #1
  31ff2c:	4193      	sbcs	r3, r2
  31ff2e:	425b      	negs	r3, r3
  31ff30:	1f2c      	subs	r4, r5, #4
  31ff32:	401c      	ands	r4, r3
  31ff34:	6823      	ldr	r3, [r4, #0]
  31ff36:	1c20      	adds	r0, r4, #0
  31ff38:	6a5b      	ldr	r3, [r3, #36]
  31ff3a:	4798      	blx	r3
  31ff3c:	4641      	mov	r1, r8
  31ff3e:	f75f e866 	blx	27f00c <_stack+0x1ff00c>
  31ff42:	2800      	cmp	r0, #0
  31ff44:	d00e      	beq.n	31ff64 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x5c>
  31ff46:	6823      	ldr	r3, [r4, #0]
  31ff48:	4650      	mov	r0, sl
  31ff4a:	6c9e      	ldr	r6, [r3, #72]
  31ff4c:	f7ff fe8c 	bl	31fc68 <_Z13IsNeonVisibleRi>
  31ff50:	1c01      	adds	r1, r0, #0
  31ff52:	1c20      	adds	r0, r4, #0
  31ff54:	47b0      	blx	r6
  31ff56:	682d      	ldr	r5, [r5, #0]
  31ff58:	42af      	cmp	r7, r5
  31ff5a:	d1e5      	bne.n	31ff28 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x20>
  31ff5c:	bc0c      	pop	{r2, r3}
  31ff5e:	4690      	mov	r8, r2
  31ff60:	469a      	mov	sl, r3
  31ff62:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  31ff64:	1c20      	adds	r0, r4, #0
  31ff66:	4651      	mov	r1, sl
  31ff68:	f7ff ffce 	bl	31ff08 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi>
  31ff6c:	682d      	ldr	r5, [r5, #0]
  31ff6e:	e7f3      	b.n	31ff58 <_Z18ParseSceneNodeListRN6glitch5scene10ISceneNodeERi+0x50>
  31ff70:	00353c6c 	.word	0x00353c6c
  31ff74:	fff449b4 	.word	0xfff449b4
