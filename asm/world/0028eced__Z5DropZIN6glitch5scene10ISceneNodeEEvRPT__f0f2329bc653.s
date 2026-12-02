/* _Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_
 * void DropZ<glitch::scene::ISceneNode>(glitch::scene::ISceneNode*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69605
 * Address: 0x0028eced  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DropZ; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69605
 * Status: analysis listing
 */

0028ecec <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_>:
  28ecec:	b510      	push	{r4, lr}
  28ecee:	1c04      	adds	r4, r0, #0
  28ecf0:	6800      	ldr	r0, [r0, #0]
  28ecf2:	2800      	cmp	r0, #0
  28ecf4:	d00b      	beq.n	28ed0e <_Z5DropZIN6glitch5scene10ISceneNodeEEvRPT_+0x22>
  28ecf6:	6803      	ldr	r3, [r0, #0]
  28ecf8:	6e9b      	ldr	r3, [r3, #104]
  28ecfa:	4798      	blx	r3
  28ecfc:	6823      	ldr	r3, [r4, #0]
  28ecfe:	681a      	ldr	r2, [r3, #0]
  28ed00:	3a0c      	subs	r2, #12
  28ed02:	6810      	ldr	r0, [r2, #0]
  28ed04:	1818      	adds	r0, r3, r0
  28ed06:	f7f3 f9f1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28ed0a:	2300      	movs	r3, #0
  28ed0c:	6023      	str	r3, [r4, #0]
  28ed0e:	bd10      	pop	{r4, pc}
