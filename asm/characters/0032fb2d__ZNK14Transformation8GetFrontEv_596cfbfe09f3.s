/* _ZNK14Transformation8GetFrontEv
 * Transformation::GetFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53352
 * Address: 0x0032fb2d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53352
 * Status: analysis listing
 */

0032fb2c <_ZNK14Transformation8GetFrontEv>:
  32fb2c:	b510      	push	{r4, lr}
  32fb2e:	1c04      	adds	r4, r0, #0
  32fb30:	4806      	ldr	r0, [pc, #24]	(32fb4c <_ZNK14Transformation8GetFrontEv+0x20>)
  32fb32:	b084      	sub	sp, #16
  32fb34:	aa01      	add	r2, sp, #4
  32fb36:	2300      	movs	r3, #0
  32fb38:	6050      	str	r0, [r2, #4]
  32fb3a:	3138      	adds	r1, #56
  32fb3c:	1c20      	adds	r0, r4, #0
  32fb3e:	6093      	str	r3, [r2, #8]
  32fb40:	9301      	str	r3, [sp, #4]
  32fb42:	f75e fcff 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  32fb46:	b004      	add	sp, #16
  32fb48:	1c20      	adds	r0, r4, #0
  32fb4a:	bd10      	pop	{r4, pc}
  32fb4c:	bf800000 	.word	0xbf800000
