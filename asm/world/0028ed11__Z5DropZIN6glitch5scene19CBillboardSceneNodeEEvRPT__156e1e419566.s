/* _Z5DropZIN6glitch5scene19CBillboardSceneNodeEEvRPT_
 * void DropZ<glitch::scene::CBillboardSceneNode>(glitch::scene::CBillboardSceneNode*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47536
 * Address: 0x0028ed11  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DropZ; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47536
 * Status: analysis listing
 */

0028ed10 <_Z5DropZIN6glitch5scene19CBillboardSceneNodeEEvRPT_>:
  28ed10:	b510      	push	{r4, lr}
  28ed12:	6803      	ldr	r3, [r0, #0]
  28ed14:	1c04      	adds	r4, r0, #0
  28ed16:	2b00      	cmp	r3, #0
  28ed18:	d00c      	beq.n	28ed34 <_Z5DropZIN6glitch5scene19CBillboardSceneNodeEEvRPT_+0x24>
  28ed1a:	1d18      	adds	r0, r3, #4
  28ed1c:	685b      	ldr	r3, [r3, #4]
  28ed1e:	6e9b      	ldr	r3, [r3, #104]
  28ed20:	4798      	blx	r3
  28ed22:	6823      	ldr	r3, [r4, #0]
  28ed24:	681a      	ldr	r2, [r3, #0]
  28ed26:	3a10      	subs	r2, #16
  28ed28:	6810      	ldr	r0, [r2, #0]
  28ed2a:	1818      	adds	r0, r3, r0
  28ed2c:	f7f3 f9de 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28ed30:	2300      	movs	r3, #0
  28ed32:	6023      	str	r3, [r4, #0]
  28ed34:	bd10      	pop	{r4, pc}
