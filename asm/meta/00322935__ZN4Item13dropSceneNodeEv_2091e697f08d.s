/* _ZN4Item13dropSceneNodeEv
 * Item::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50464
 * Address: 0x00322935  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50464
 * Status: analysis listing
 */

00322934 <_ZN4Item13dropSceneNodeEv>:
  322934:	b570      	push	{r4, r5, r6, lr}
  322936:	1c04      	adds	r4, r0, #0
  322938:	f00d f962 	bl	32fc00 <_ZN14Transformation13dropSceneNodeEv>
  32293c:	6ce3      	ldr	r3, [r4, #76]
  32293e:	2500      	movs	r5, #0
  322940:	65e5      	str	r5, [r4, #92]
  322942:	2b00      	cmp	r3, #0
  322944:	d00c      	beq.n	322960 <_ZN4Item13dropSceneNodeEv+0x2c>
  322946:	f790 ffef 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  32294a:	2362      	movs	r3, #98
  32294c:	5ee1      	ldrsh	r1, [r4, r3]
  32294e:	6ce2      	ldr	r2, [r4, #76]
  322950:	f790 fd7e 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  322954:	6ce0      	ldr	r0, [r4, #76]
  322956:	2100      	movs	r1, #0
  322958:	6803      	ldr	r3, [r0, #0]
  32295a:	6c9b      	ldr	r3, [r3, #72]
  32295c:	4798      	blx	r3
  32295e:	64e5      	str	r5, [r4, #76]
  322960:	bd70      	pop	{r4, r5, r6, pc}
