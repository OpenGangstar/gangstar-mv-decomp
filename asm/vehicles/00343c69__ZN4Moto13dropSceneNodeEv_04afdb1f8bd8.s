/* _ZN4Moto13dropSceneNodeEv
 * Moto::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55605
 * Address: 0x00343c69  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55605
 * Status: analysis listing
 */

00343c68 <_ZN4Moto13dropSceneNodeEv>:
  343c68:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  343c6a:	1c04      	adds	r4, r0, #0
  343c6c:	f007 ff76 	bl	34bb5c <_ZN7Vehicle13dropSceneNodeEv>
  343c70:	4b09      	ldr	r3, [pc, #36]	(343c98 <_ZN4Moto13dropSceneNodeEv+0x30>)
  343c72:	2200      	movs	r2, #0
  343c74:	2588      	movs	r5, #136
  343c76:	50e2      	str	r2, [r4, r3]
  343c78:	f76f fe56 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  343c7c:	4e07      	ldr	r6, [pc, #28]	(343c9c <_ZN4Moto13dropSceneNodeEv+0x34>)
  343c7e:	5963      	ldr	r3, [r4, r5]
  343c80:	1c07      	adds	r7, r0, #0
  343c82:	59a1      	ldr	r1, [r4, r6]
  343c84:	685a      	ldr	r2, [r3, #4]
  343c86:	f76f fbe3 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  343c8a:	5963      	ldr	r3, [r4, r5]
  343c8c:	59a1      	ldr	r1, [r4, r6]
  343c8e:	1c38      	adds	r0, r7, #0
  343c90:	6cda      	ldr	r2, [r3, #76]
  343c92:	f76f fbdd 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  343c96:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  343c98:	00000424 	.word	0x00000424
  343c9c:	00000454 	.word	0x00000454
