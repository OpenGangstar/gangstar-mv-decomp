/* _ZN27SCustomBatchCompileCallbackD0Ev
 * SCustomBatchCompileCallback::~SCustomBatchCompileCallback()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56145
 * Address: 0x0028f3c5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomBatchCompileCallback
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56145
 * Status: analysis listing
 */

0028f3c4 <_ZN27SCustomBatchCompileCallbackD0Ev>:
  28f3c4:	b510      	push	{r4, lr}
  28f3c6:	4b05      	ldr	r3, [pc, #20]	(28f3dc <_ZN27SCustomBatchCompileCallbackD0Ev+0x18>)
  28f3c8:	4a05      	ldr	r2, [pc, #20]	(28f3e0 <_ZN27SCustomBatchCompileCallbackD0Ev+0x1c>)
  28f3ca:	1c04      	adds	r4, r0, #0
  28f3cc:	447b      	add	r3, pc
  28f3ce:	589a      	ldr	r2, [r3, r2]
  28f3d0:	3208      	adds	r2, #8
  28f3d2:	6002      	str	r2, [r0, #0]
  28f3d4:	f7f2 f826 	bl	281424 <_ZdlPv>
  28f3d8:	1c20      	adds	r0, r4, #0
  28f3da:	bd10      	pop	{r4, pc}
  28f3dc:	003e47b8 	.word	0x003e47b8
  28f3e0:	0000150c 	.word	0x0000150c
