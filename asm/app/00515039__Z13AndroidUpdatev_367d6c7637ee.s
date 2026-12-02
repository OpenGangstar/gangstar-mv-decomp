/* _Z13AndroidUpdatev
 * AndroidUpdate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54817
 * Address: 0x00515039  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:AndroidUpdate
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54817
 * Status: analysis listing
 */

00515038 <_Z13AndroidUpdatev>:
  515038:	b510      	push	{r4, lr}
  51503a:	4b04      	ldr	r3, [pc, #16]	(51504c <_Z13AndroidUpdatev+0x14>)
  51503c:	4a04      	ldr	r2, [pc, #16]	(515050 <_Z13AndroidUpdatev+0x18>)
  51503e:	447b      	add	r3, pc
  515040:	589b      	ldr	r3, [r3, r2]
  515042:	6818      	ldr	r0, [r3, #0]
  515044:	6803      	ldr	r3, [r0, #0]
  515046:	689b      	ldr	r3, [r3, #8]
  515048:	4798      	blx	r3
  51504a:	bd10      	pop	{r4, pc}
  51504c:	0015eb46 	.word	0x0015eb46
  515050:	000009d0 	.word	0x000009d0
