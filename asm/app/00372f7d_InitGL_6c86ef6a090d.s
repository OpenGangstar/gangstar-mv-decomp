/* InitGL
 * InitGL
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72082
 * Address: 0x00372f7d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72082
 * Status: analysis listing
 */

00372f7c <InitGL>:
  372f7c:	b510      	push	{r4, lr}
  372f7e:	480f      	ldr	r0, [pc, #60]	(372fbc <InitGL+0x40>)
  372f80:	f70b eaec 	blx	27e55c <_stack+0x1fe55c>
  372f84:	2001      	movs	r0, #1
  372f86:	f70b ebfe 	blx	27e784 <_stack+0x1fe784>
  372f8a:	480d      	ldr	r0, [pc, #52]	(372fc0 <InitGL+0x44>)
  372f8c:	f70b ec2a 	blx	27e7e4 <_stack+0x1fe7e4>
  372f90:	20fe      	movs	r0, #254
  372f92:	0580      	lsls	r0, r0, #22
  372f94:	f70b ecec 	blx	27e970 <_stack+0x1fe970>
  372f98:	2300      	movs	r3, #0
  372f9a:	1c18      	adds	r0, r3, #0
  372f9c:	1c19      	adds	r1, r3, #0
  372f9e:	1c1a      	adds	r2, r3, #0
  372fa0:	f70b ef38 	blx	27ee14 <_stack+0x1fee14>
  372fa4:	4807      	ldr	r0, [pc, #28]	(372fc4 <InitGL+0x48>)
  372fa6:	f70b eada 	blx	27e55c <_stack+0x1fe55c>
  372faa:	4807      	ldr	r0, [pc, #28]	(372fc8 <InitGL+0x4c>)
  372fac:	f70b ead6 	blx	27e55c <_stack+0x1fe55c>
  372fb0:	2082      	movs	r0, #130
  372fb2:	01c0      	lsls	r0, r0, #7
  372fb4:	f70b eacc 	blx	27e550 <_stack+0x1fe550>
  372fb8:	bd10      	pop	{r4, pc}
  372fba:	46c0      	nop			(mov r8, r8)
  372fbc:	00000b71 	.word	0x00000b71
  372fc0:	00000203 	.word	0x00000203
  372fc4:	00000be2 	.word	0x00000be2
  372fc8:	00000de1 	.word	0x00000de1
