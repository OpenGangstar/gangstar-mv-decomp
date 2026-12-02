/* _Z13ResumeFromIntv
 * ResumeFromInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52276
 * Address: 0x00515075  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:ResumeFromInt
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52276
 * Status: analysis listing
 */

00515074 <_Z13ResumeFromIntv>:
  515074:	b510      	push	{r4, lr}
  515076:	4b04      	ldr	r3, [pc, #16]	(515088 <_Z13ResumeFromIntv+0x14>)
  515078:	4a04      	ldr	r2, [pc, #16]	(51508c <_Z13ResumeFromIntv+0x18>)
  51507a:	447b      	add	r3, pc
  51507c:	589b      	ldr	r3, [r3, r2]
  51507e:	6818      	ldr	r0, [r3, #0]
  515080:	6803      	ldr	r3, [r0, #0]
  515082:	6b1b      	ldr	r3, [r3, #48]
  515084:	4798      	blx	r3
  515086:	bd10      	pop	{r4, pc}
  515088:	0015eb0a 	.word	0x0015eb0a
  51508c:	000009d0 	.word	0x000009d0
