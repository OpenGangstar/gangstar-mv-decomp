/* _Z19OnInternalInterruptb
 * OnInternalInterrupt(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47585
 * Address: 0x00515091  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:OnInternalInterrupt
 * Source file candidate: app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47585
 * Status: analysis listing
 */

00515090 <_Z19OnInternalInterruptb>:
  515090:	b510      	push	{r4, lr}
  515092:	4b05      	ldr	r3, [pc, #20]	(5150a8 <_Z19OnInternalInterruptb+0x18>)
  515094:	4a05      	ldr	r2, [pc, #20]	(5150ac <_Z19OnInternalInterruptb+0x1c>)
  515096:	1c01      	adds	r1, r0, #0
  515098:	447b      	add	r3, pc
  51509a:	589b      	ldr	r3, [r3, r2]
  51509c:	6818      	ldr	r0, [r3, #0]
  51509e:	6803      	ldr	r3, [r0, #0]
  5150a0:	6b5b      	ldr	r3, [r3, #52]
  5150a2:	4798      	blx	r3
  5150a4:	bd10      	pop	{r4, pc}
  5150a6:	46c0      	nop			(mov r8, r8)
  5150a8:	0015eaec 	.word	0x0015eaec
  5150ac:	000009d0 	.word	0x000009d0
