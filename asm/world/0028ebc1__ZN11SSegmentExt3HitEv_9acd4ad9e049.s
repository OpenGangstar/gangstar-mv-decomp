/* _ZN11SSegmentExt3HitEv
 * SSegmentExt::Hit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57216
 * Address: 0x0028ebc1  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57216
 * Status: analysis listing
 */

0028ebc0 <_ZN11SSegmentExt3HitEv>:
  28ebc0:	b510      	push	{r4, lr}
  28ebc2:	8841      	ldrh	r1, [r0, #2]
  28ebc4:	2210      	movs	r2, #16
  28ebc6:	4b10      	ldr	r3, [pc, #64]	(28ec08 <_ZN11SSegmentExt3HitEv+0x48>)
  28ebc8:	430a      	orrs	r2, r1
  28ebca:	8042      	strh	r2, [r0, #2]
  28ebcc:	6942      	ldr	r2, [r0, #20]
  28ebce:	447b      	add	r3, pc
  28ebd0:	2a00      	cmp	r2, #0
  28ebd2:	d018      	beq.n	28ec06 <_ZN11SSegmentExt3HitEv+0x46>
  28ebd4:	2400      	movs	r4, #0
  28ebd6:	2120      	movs	r1, #32
  28ebd8:	5454      	strb	r4, [r2, r1]
  28ebda:	4a0c      	ldr	r2, [pc, #48]	(28ec0c <_ZN11SSegmentExt3HitEv+0x4c>)
  28ebdc:	589b      	ldr	r3, [r3, r2]
  28ebde:	681b      	ldr	r3, [r3, #0]
  28ebe0:	2b00      	cmp	r3, #0
  28ebe2:	d002      	beq.n	28ebea <_ZN11SSegmentExt3HitEv+0x2a>
  28ebe4:	685a      	ldr	r2, [r3, #4]
  28ebe6:	3201      	adds	r2, #1
  28ebe8:	605a      	str	r2, [r3, #4]
  28ebea:	6942      	ldr	r2, [r0, #20]
  28ebec:	6f19      	ldr	r1, [r3, #112]
  28ebee:	6852      	ldr	r2, [r2, #4]
  28ebf0:	434a      	muls	r2, r1
  28ebf2:	6899      	ldr	r1, [r3, #8]
  28ebf4:	188a      	adds	r2, r1, r2
  28ebf6:	6ad2      	ldr	r2, [r2, #44]
  28ebf8:	2110      	movs	r1, #16
  28ebfa:	8850      	ldrh	r0, [r2, #2]
  28ebfc:	4301      	orrs	r1, r0
  28ebfe:	8051      	strh	r1, [r2, #2]
  28ec00:	1c18      	adds	r0, r3, #0
  28ec02:	f7f3 fa73 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28ec06:	bd10      	pop	{r4, pc}
  28ec08:	003e4fb6 	.word	0x003e4fb6
  28ec0c:	00000b24 	.word	0x00000b24
