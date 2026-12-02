/* appDestroy
 * appDestroy
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66277
 * Address: 0x00372bd9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66277
 * Status: analysis listing
 */

00372bd8 <appDestroy>:
  372bd8:	4b03      	ldr	r3, [pc, #12]	(372be8 <appDestroy+0x10>)
  372bda:	4a04      	ldr	r2, [pc, #16]	(372bec <appDestroy+0x14>)
  372bdc:	447b      	add	r3, pc
  372bde:	589b      	ldr	r3, [r3, r2]
  372be0:	2201      	movs	r2, #1
  372be2:	701a      	strb	r2, [r3, #0]
  372be4:	4770      	bx	lr
  372be6:	46c0      	nop			(mov r8, r8)
  372be8:	00300fa8 	.word	0x00300fa8
  372bec:	000019e4 	.word	0x000019e4
