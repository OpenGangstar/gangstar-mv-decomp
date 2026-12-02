/* _Z14AndroidDestroyv
 * AndroidDestroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49847
 * Address: 0x0051501d  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidDestroy
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49847
 * Status: analysis listing
 */

0051501c <_Z14AndroidDestroyv>:
  51501c:	b510      	push	{r4, lr}
  51501e:	4b04      	ldr	r3, [pc, #16]	(515030 <_Z14AndroidDestroyv+0x14>)
  515020:	4a04      	ldr	r2, [pc, #16]	(515034 <_Z14AndroidDestroyv+0x18>)
  515022:	447b      	add	r3, pc
  515024:	589b      	ldr	r3, [r3, r2]
  515026:	6818      	ldr	r0, [r3, #0]
  515028:	6803      	ldr	r3, [r0, #0]
  51502a:	68db      	ldr	r3, [r3, #12]
  51502c:	4798      	blx	r3
  51502e:	bd10      	pop	{r4, pc}
  515030:	0015eb62 	.word	0x0015eb62
  515034:	000009d0 	.word	0x000009d0
