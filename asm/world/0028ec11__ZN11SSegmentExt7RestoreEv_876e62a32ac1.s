/* _ZN11SSegmentExt7RestoreEv
 * SSegmentExt::Restore()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55010
 * Address: 0x0028ec11  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SSegmentExt; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55010
 * Status: analysis listing
 */

0028ec10 <_ZN11SSegmentExt7RestoreEv>:
  28ec10:	b570      	push	{r4, r5, r6, lr}
  28ec12:	8842      	ldrh	r2, [r0, #2]
  28ec14:	2110      	movs	r1, #16
  28ec16:	4b13      	ldr	r3, [pc, #76]	(28ec64 <_ZN11SSegmentExt7RestoreEv+0x54>)
  28ec18:	438a      	bics	r2, r1
  28ec1a:	8042      	strh	r2, [r0, #2]
  28ec1c:	4a12      	ldr	r2, [pc, #72]	(28ec68 <_ZN11SSegmentExt7RestoreEv+0x58>)
  28ec1e:	447b      	add	r3, pc
  28ec20:	589a      	ldr	r2, [r3, r2]
  28ec22:	6a54      	ldr	r4, [r2, #36]
  28ec24:	6942      	ldr	r2, [r0, #20]
  28ec26:	2a00      	cmp	r2, #0
  28ec28:	d017      	beq.n	28ec5a <_ZN11SSegmentExt7RestoreEv+0x4a>
  28ec2a:	4910      	ldr	r1, [pc, #64]	(28ec6c <_ZN11SSegmentExt7RestoreEv+0x5c>)
  28ec2c:	585b      	ldr	r3, [r3, r1]
  28ec2e:	681b      	ldr	r3, [r3, #0]
  28ec30:	2b00      	cmp	r3, #0
  28ec32:	d003      	beq.n	28ec3c <_ZN11SSegmentExt7RestoreEv+0x2c>
  28ec34:	685a      	ldr	r2, [r3, #4]
  28ec36:	3201      	adds	r2, #1
  28ec38:	605a      	str	r2, [r3, #4]
  28ec3a:	6942      	ldr	r2, [r0, #20]
  28ec3c:	6f18      	ldr	r0, [r3, #112]
  28ec3e:	6851      	ldr	r1, [r2, #4]
  28ec40:	2510      	movs	r5, #16
  28ec42:	4341      	muls	r1, r0
  28ec44:	6898      	ldr	r0, [r3, #8]
  28ec46:	1841      	adds	r1, r0, r1
  28ec48:	6ac9      	ldr	r1, [r1, #44]
  28ec4a:	8848      	ldrh	r0, [r1, #2]
  28ec4c:	43a8      	bics	r0, r5
  28ec4e:	8048      	strh	r0, [r1, #2]
  28ec50:	2c05      	cmp	r4, #5
  28ec52:	d003      	beq.n	28ec5c <_ZN11SSegmentExt7RestoreEv+0x4c>
  28ec54:	1c18      	adds	r0, r3, #0
  28ec56:	f7f3 fa49 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  28ec5a:	bd70      	pop	{r4, r5, r6, pc}
  28ec5c:	2001      	movs	r0, #1
  28ec5e:	2120      	movs	r1, #32
  28ec60:	5450      	strb	r0, [r2, r1]
  28ec62:	e7f7      	b.n	28ec54 <_ZN11SSegmentExt7RestoreEv+0x44>
  28ec64:	003e4f66 	.word	0x003e4f66
  28ec68:	000005c4 	.word	0x000005c4
  28ec6c:	00000b24 	.word	0x00000b24
