/* _ZN12RenderObjectC2EP10GameObject
 * RenderObject::RenderObject(GameObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71034
 * Address: 0x0032b8a9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderObject
 * Source file candidate: RenderObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71034
 * Status: analysis listing
 */

0032b8a8 <_ZN12RenderObjectC2EP10GameObject>:
  32b8a8:	b510      	push	{r4, lr}
  32b8aa:	4b09      	ldr	r3, [pc, #36]	(32b8d0 <_ZN12RenderObjectC2EP10GameObject+0x28>)
  32b8ac:	4a09      	ldr	r2, [pc, #36]	(32b8d4 <_ZN12RenderObjectC2EP10GameObject+0x2c>)
  32b8ae:	6041      	str	r1, [r0, #4]
  32b8b0:	447b      	add	r3, pc
  32b8b2:	589a      	ldr	r2, [r3, r2]
  32b8b4:	1c04      	adds	r4, r0, #0
  32b8b6:	3208      	adds	r2, #8
  32b8b8:	6002      	str	r2, [r0, #0]
  32b8ba:	f756 fda5 	bl	282408 <_ZN11Application11GetInstanceEv>
  32b8be:	4b06      	ldr	r3, [pc, #24]	(32b8d8 <_ZN12RenderObjectC2EP10GameObject+0x30>)
  32b8c0:	58c2      	ldr	r2, [r0, r3]
  32b8c2:	69d2      	ldr	r2, [r2, #28]
  32b8c4:	60a2      	str	r2, [r4, #8]
  32b8c6:	58c3      	ldr	r3, [r0, r3]
  32b8c8:	1c20      	adds	r0, r4, #0
  32b8ca:	691b      	ldr	r3, [r3, #16]
  32b8cc:	60e3      	str	r3, [r4, #12]
  32b8ce:	bd10      	pop	{r4, pc}
  32b8d0:	003482d4 	.word	0x003482d4
  32b8d4:	00002644 	.word	0x00002644
  32b8d8:	000179bc 	.word	0x000179bc
