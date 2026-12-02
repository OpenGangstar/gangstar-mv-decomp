/* _ZN20FlyingControlHandler5enterEf
 * FlyingControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57345
 * Address: 0x002c2a7d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingControlHandler
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57345
 * Status: analysis listing
 */

002c2a7c <_ZN20FlyingControlHandler5enterEf>:
  2c2a7c:	b530      	push	{r4, r5, lr}
  2c2a7e:	b083      	sub	sp, #12
  2c2a80:	1c05      	adds	r5, r0, #0
  2c2a82:	1c0c      	adds	r4, r1, #0
  2c2a84:	f7bf fcc0 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c2a88:	4b07      	ldr	r3, [pc, #28]	(2c2aa8 <_ZN20FlyingControlHandler5enterEf+0x2c>)
  2c2a8a:	58c3      	ldr	r3, [r0, r3]
  2c2a8c:	7e9b      	ldrb	r3, [r3, #26]
  2c2a8e:	2b00      	cmp	r3, #0
  2c2a90:	d008      	beq.n	2c2aa4 <_ZN20FlyingControlHandler5enterEf+0x28>
  2c2a92:	f08e f9eb 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c2a96:	2300      	movs	r3, #0
  2c2a98:	9300      	str	r3, [sp, #0]
  2c2a9a:	686a      	ldr	r2, [r5, #4]
  2c2a9c:	2102      	movs	r1, #2
  2c2a9e:	1c23      	adds	r3, r4, #0
  2c2aa0:	f08d ff82 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2c2aa4:	b003      	add	sp, #12
  2c2aa6:	bd30      	pop	{r4, r5, pc}
  2c2aa8:	000179e4 	.word	0x000179e4
