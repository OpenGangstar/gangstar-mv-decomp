/* _ZN9FPSCamera4exitEv
 * FPSCamera::exit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56075
 * Address: 0x003531b5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56075
 * Status: analysis listing
 */

003531b4 <_ZN9FPSCamera4exitEv>:
  3531b4:	b570      	push	{r4, r5, r6, lr}
  3531b6:	4e09      	ldr	r6, [pc, #36]	(3531dc <_ZN9FPSCamera4exitEv+0x28>)
  3531b8:	4b09      	ldr	r3, [pc, #36]	(3531e0 <_ZN9FPSCamera4exitEv+0x2c>)
  3531ba:	2500      	movs	r5, #0
  3531bc:	6345      	str	r5, [r0, #52]
  3531be:	6406      	str	r6, [r0, #64]
  3531c0:	6443      	str	r3, [r0, #68]
  3531c2:	6385      	str	r5, [r0, #56]
  3531c4:	63c5      	str	r5, [r0, #60]
  3531c6:	6305      	str	r5, [r0, #48]
  3531c8:	1c04      	adds	r4, r0, #0
  3531ca:	f7fd fe4f 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3531ce:	1c31      	adds	r1, r6, #0
  3531d0:	f7fd f846 	bl	350260 <_ZN13CameraManager6setFOVEf>
  3531d4:	2320      	movs	r3, #32
  3531d6:	54e5      	strb	r5, [r4, r3]
  3531d8:	bd70      	pop	{r4, r5, r6, pc}
  3531da:	46c0      	nop			(mov r8, r8)
  3531dc:	42480000 	.word	0x42480000
  3531e0:	3dcccccd 	.word	0x3dcccccd
