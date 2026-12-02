/* _Z10UseMipMapsv
 * UseMipMaps()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69712
 * Address: 0x002df90d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:UseMipMaps
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69712
 * Status: analysis listing
 */

002df90c <_Z10UseMipMapsv>:
  2df90c:	4b05      	ldr	r3, [pc, #20]	(2df924 <_Z10UseMipMapsv+0x18>)
  2df90e:	4a06      	ldr	r2, [pc, #24]	(2df928 <_Z10UseMipMapsv+0x1c>)
  2df910:	2000      	movs	r0, #0
  2df912:	447b      	add	r3, pc
  2df914:	589a      	ldr	r2, [r3, r2]
  2df916:	7812      	ldrb	r2, [r2, #0]
  2df918:	2a00      	cmp	r2, #0
  2df91a:	d002      	beq.n	2df922 <_Z10UseMipMapsv+0x16>
  2df91c:	4a03      	ldr	r2, [pc, #12]	(2df92c <_Z10UseMipMapsv+0x20>)
  2df91e:	589b      	ldr	r3, [r3, r2]
  2df920:	7918      	ldrb	r0, [r3, #4]
  2df922:	4770      	bx	lr
  2df924:	00394272 	.word	0x00394272
  2df928:	00001590 	.word	0x00001590
  2df92c:	00001354 	.word	0x00001354
