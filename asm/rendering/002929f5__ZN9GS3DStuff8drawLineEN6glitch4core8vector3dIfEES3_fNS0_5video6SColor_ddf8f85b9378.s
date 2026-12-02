/* _ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE
 * GS3DStuff::drawLine(glitch::core::vector3d<float>, glitch::core::vector3d<float>, float, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65671
 * Address: 0x002929f5  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65671
 * Status: analysis listing
 */

002929f4 <_ZN9GS3DStuff8drawLineEN6glitch4core8vector3dIfEES3_fNS0_5video6SColorE>:
  2929f4:	b570      	push	{r4, r5, r6, lr}
  2929f6:	1c16      	adds	r6, r2, #0
  2929f8:	b082      	sub	sp, #8
  2929fa:	1c05      	adds	r5, r0, #0
  2929fc:	1c0c      	adds	r4, r1, #0
  2929fe:	9301      	str	r3, [sp, #4]
  292a00:	f7ef fd02 	bl	282408 <_ZN11Application11GetInstanceEv>
  292a04:	68a8      	ldr	r0, [r5, #8]
  292a06:	1c31      	adds	r1, r6, #0
  292a08:	f7ec eae8 	blx	27efdc <_stack+0x1fefdc>
  292a0c:	60a8      	str	r0, [r5, #8]
  292a0e:	68a0      	ldr	r0, [r4, #8]
  292a10:	1c31      	adds	r1, r6, #0
  292a12:	f7ec eae4 	blx	27efdc <_stack+0x1fefdc>
  292a16:	9a01      	ldr	r2, [sp, #4]
  292a18:	60a0      	str	r0, [r4, #8]
  292a1a:	1c21      	adds	r1, r4, #0
  292a1c:	1c28      	adds	r0, r5, #0
  292a1e:	f7ff fe9d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292a22:	b002      	add	sp, #8
  292a24:	bd70      	pop	{r4, r5, r6, pc}
