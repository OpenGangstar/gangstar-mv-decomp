/* _ZN9FPSCamera4zoomEf
 * FPSCamera::zoom(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61739
 * Address: 0x00353181  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61739
 * Status: analysis listing
 */

00353180 <_ZN9FPSCamera4zoomEf>:
  353180:	b510      	push	{r4, lr}
  353182:	1c0c      	adds	r4, r1, #0
  353184:	1c08      	adds	r0, r1, #0
  353186:	4909      	ldr	r1, [pc, #36]	(3531ac <_ZN9FPSCamera4zoomEf+0x2c>)
  353188:	f72b ebf8 	blx	27e97c <_stack+0x1fe97c>
  35318c:	2800      	cmp	r0, #0
  35318e:	d005      	beq.n	35319c <_ZN9FPSCamera4zoomEf+0x1c>
  353190:	1c20      	adds	r0, r4, #0
  353192:	4907      	ldr	r1, [pc, #28]	(3531b0 <_ZN9FPSCamera4zoomEf+0x30>)
  353194:	f72b ee1a 	blx	27edcc <_stack+0x1fedcc>
  353198:	2800      	cmp	r0, #0
  35319a:	d100      	bne.n	35319e <_ZN9FPSCamera4zoomEf+0x1e>
  35319c:	bd10      	pop	{r4, pc}
  35319e:	f7fd fe65 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3531a2:	1c21      	adds	r1, r4, #0
  3531a4:	f7fd f85c 	bl	350260 <_ZN13CameraManager6setFOVEf>
  3531a8:	e7f8      	b.n	35319c <_ZN9FPSCamera4zoomEf+0x1c>
  3531aa:	46c0      	nop			(mov r8, r8)
  3531ac:	40c00000 	.word	0x40c00000
  3531b0:	42480000 	.word	0x42480000
