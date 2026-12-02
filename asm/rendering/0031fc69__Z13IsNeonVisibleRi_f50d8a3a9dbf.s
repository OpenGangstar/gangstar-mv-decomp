/* _Z13IsNeonVisibleRi
 * IsNeonVisible(int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53357
 * Address: 0x0031fc69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IsNeonVisible; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53357
 * Status: analysis listing
 */

0031fc68 <_Z13IsNeonVisibleRi>:
  31fc68:	b570      	push	{r4, r5, r6, lr}
  31fc6a:	4c09      	ldr	r4, [pc, #36]	(31fc90 <_Z13IsNeonVisibleRi+0x28>)
  31fc6c:	4b09      	ldr	r3, [pc, #36]	(31fc94 <_Z13IsNeonVisibleRi+0x2c>)
  31fc6e:	6806      	ldr	r6, [r0, #0]
  31fc70:	447c      	add	r4, pc
  31fc72:	58e3      	ldr	r3, [r4, r3]
  31fc74:	1c05      	adds	r5, r0, #0
  31fc76:	1c30      	adds	r0, r6, #0
  31fc78:	6819      	ldr	r1, [r3, #0]
  31fc7a:	f75f e85a 	blx	27ed30 <_stack+0x1fed30>
  31fc7e:	4b06      	ldr	r3, [pc, #24]	(31fc98 <_Z13IsNeonVisibleRi+0x30>)
  31fc80:	3601      	adds	r6, #1
  31fc82:	58e3      	ldr	r3, [r4, r3]
  31fc84:	681b      	ldr	r3, [r3, #0]
  31fc86:	5658      	ldrsb	r0, [r3, r1]
  31fc88:	602e      	str	r6, [r5, #0]
  31fc8a:	1e43      	subs	r3, r0, #1
  31fc8c:	4198      	sbcs	r0, r3
  31fc8e:	bd70      	pop	{r4, r5, r6, pc}
  31fc90:	00353f14 	.word	0x00353f14
  31fc94:	0000328c 	.word	0x0000328c
  31fc98:	000009dc 	.word	0x000009dc
