/* _ZN9FPSCamera16incVerticalAngleEf
 * FPSCamera::incVerticalAngle(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68282
 * Address: 0x00353029  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68282
 * Status: analysis listing
 */

00353028 <_ZN9FPSCamera16incVerticalAngleEf>:
  353028:	b570      	push	{r4, r5, r6, lr}
  35302a:	1c05      	adds	r5, r0, #0
  35302c:	1c0c      	adds	r4, r1, #0
  35302e:	1c08      	adds	r0, r1, #0
  353030:	2100      	movs	r1, #0
  353032:	f72b ec02 	blx	27e838 <_stack+0x1fe838>
  353036:	2800      	cmp	r0, #0
  353038:	d00c      	beq.n	353054 <_ZN9FPSCamera16incVerticalAngleEf+0x2c>
  35303a:	6aee      	ldr	r6, [r5, #44]
  35303c:	490f      	ldr	r1, [pc, #60]	(35307c <_ZN9FPSCamera16incVerticalAngleEf+0x54>)
  35303e:	1c30      	adds	r0, r6, #0
  353040:	f72b edce 	blx	27ebe0 <_stack+0x1febe0>
  353044:	2800      	cmp	r0, #0
  353046:	d005      	beq.n	353054 <_ZN9FPSCamera16incVerticalAngleEf+0x2c>
  353048:	1c20      	adds	r0, r4, #0
  35304a:	1c31      	adds	r1, r6, #0
  35304c:	f72b efc6 	blx	27efdc <_stack+0x1fefdc>
  353050:	62e8      	str	r0, [r5, #44]
  353052:	bd70      	pop	{r4, r5, r6, pc}
  353054:	1c20      	adds	r0, r4, #0
  353056:	2100      	movs	r1, #0
  353058:	f72b edc2 	blx	27ebe0 <_stack+0x1febe0>
  35305c:	2800      	cmp	r0, #0
  35305e:	d0f8      	beq.n	353052 <_ZN9FPSCamera16incVerticalAngleEf+0x2a>
  353060:	6aee      	ldr	r6, [r5, #44]
  353062:	4907      	ldr	r1, [pc, #28]	(353080 <_ZN9FPSCamera16incVerticalAngleEf+0x58>)
  353064:	1c30      	adds	r0, r6, #0
  353066:	f72b ebe8 	blx	27e838 <_stack+0x1fe838>
  35306a:	2800      	cmp	r0, #0
  35306c:	d0f1      	beq.n	353052 <_ZN9FPSCamera16incVerticalAngleEf+0x2a>
  35306e:	1c20      	adds	r0, r4, #0
  353070:	1c31      	adds	r1, r6, #0
  353072:	f72b efb4 	blx	27efdc <_stack+0x1fefdc>
  353076:	62e8      	str	r0, [r5, #44]
  353078:	e7eb      	b.n	353052 <_ZN9FPSCamera16incVerticalAngleEf+0x2a>
  35307a:	46c0      	nop			(mov r8, r8)
  35307c:	41f00000 	.word	0x41f00000
  353080:	c25c0000 	.word	0xc25c0000
