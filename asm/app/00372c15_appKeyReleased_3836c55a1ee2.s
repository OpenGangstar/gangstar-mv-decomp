/* appKeyReleased
 * appKeyReleased
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47341
 * Address: 0x00372c15  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47341
 * Status: analysis listing
 */

00372c14 <appKeyReleased>:
  372c14:	4b03      	ldr	r3, [pc, #12]	(372c24 <appKeyReleased+0x10>)
  372c16:	4a04      	ldr	r2, [pc, #16]	(372c28 <appKeyReleased+0x14>)
  372c18:	447b      	add	r3, pc
  372c1a:	589b      	ldr	r3, [r3, r2]
  372c1c:	2200      	movs	r2, #0
  372c1e:	701a      	strb	r2, [r3, #0]
  372c20:	4770      	bx	lr
  372c22:	46c0      	nop			(mov r8, r8)
  372c24:	00300f6c 	.word	0x00300f6c
  372c28:	00001d00 	.word	0x00001d00
