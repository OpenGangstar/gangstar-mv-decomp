/* _ZN12RenderObjectC1EP10GameObject
 * RenderObject::RenderObject(GameObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67492
 * Address: 0x0032b875  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: RenderObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67492
 * Status: analysis listing
 */

0032b874 <_ZN12RenderObjectC1EP10GameObject>:
  32b874:	b510      	push	{r4, lr}
  32b876:	4b09      	ldr	r3, [pc, #36]	(32b89c <_ZN12RenderObjectC1EP10GameObject+0x28>)
  32b878:	4a09      	ldr	r2, [pc, #36]	(32b8a0 <_ZN12RenderObjectC1EP10GameObject+0x2c>)
  32b87a:	6041      	str	r1, [r0, #4]
  32b87c:	447b      	add	r3, pc
  32b87e:	589a      	ldr	r2, [r3, r2]
  32b880:	1c04      	adds	r4, r0, #0
  32b882:	3208      	adds	r2, #8
  32b884:	6002      	str	r2, [r0, #0]
  32b886:	f756 fdbf 	bl	282408 <_ZN11Application11GetInstanceEv>
  32b88a:	4b06      	ldr	r3, [pc, #24]	(32b8a4 <_ZN12RenderObjectC1EP10GameObject+0x30>)
  32b88c:	58c2      	ldr	r2, [r0, r3]
  32b88e:	69d2      	ldr	r2, [r2, #28]
  32b890:	60a2      	str	r2, [r4, #8]
  32b892:	58c3      	ldr	r3, [r0, r3]
  32b894:	1c20      	adds	r0, r4, #0
  32b896:	691b      	ldr	r3, [r3, #16]
  32b898:	60e3      	str	r3, [r4, #12]
  32b89a:	bd10      	pop	{r4, pc}
  32b89c:	00348308 	.word	0x00348308
  32b8a0:	00002644 	.word	0x00002644
  32b8a4:	000179bc 	.word	0x000179bc
