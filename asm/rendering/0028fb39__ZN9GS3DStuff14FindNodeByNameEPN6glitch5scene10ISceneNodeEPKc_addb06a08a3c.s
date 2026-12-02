/* _ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc
 * GS3DStuff::FindNodeByName(glitch::scene::ISceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71115
 * Address: 0x0028fb39  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71115
 * Status: analysis listing
 */

0028fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>:
  28fb38:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28fb3a:	1c04      	adds	r4, r0, #0
  28fb3c:	1c0d      	adds	r5, r1, #0
  28fb3e:	2800      	cmp	r0, #0
  28fb40:	d007      	beq.n	28fb52 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x1a>
  28fb42:	6803      	ldr	r3, [r0, #0]
  28fb44:	6d5b      	ldr	r3, [r3, #84]
  28fb46:	4798      	blx	r3
  28fb48:	1c29      	adds	r1, r5, #0
  28fb4a:	f7ef ea60 	blx	27f00c <_stack+0x1ff00c>
  28fb4e:	2800      	cmp	r0, #0
  28fb50:	d001      	beq.n	28fb56 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x1e>
  28fb52:	1c20      	adds	r0, r4, #0
  28fb54:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28fb56:	23f4      	movs	r3, #244
  28fb58:	1c27      	adds	r7, r4, #0
  28fb5a:	58e6      	ldr	r6, [r4, r3]
  28fb5c:	37f4      	adds	r7, #244
  28fb5e:	e00b      	b.n	28fb78 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x40>
  28fb60:	1c33      	adds	r3, r6, #0
  28fb62:	1e5a      	subs	r2, r3, #1
  28fb64:	4193      	sbcs	r3, r2
  28fb66:	1f30      	subs	r0, r6, #4
  28fb68:	425b      	negs	r3, r3
  28fb6a:	4018      	ands	r0, r3
  28fb6c:	1c29      	adds	r1, r5, #0
  28fb6e:	f7ff ffe3 	bl	28fb38 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc>
  28fb72:	2800      	cmp	r0, #0
  28fb74:	d104      	bne.n	28fb80 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x48>
  28fb76:	6836      	ldr	r6, [r6, #0]
  28fb78:	42b7      	cmp	r7, r6
  28fb7a:	d1f1      	bne.n	28fb60 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x28>
  28fb7c:	2400      	movs	r4, #0
  28fb7e:	e7e8      	b.n	28fb52 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x1a>
  28fb80:	1c04      	adds	r4, r0, #0
  28fb82:	e7e6      	b.n	28fb52 <_ZN9GS3DStuff14FindNodeByNameEPN6glitch5scene10ISceneNodeEPKc+0x1a>
