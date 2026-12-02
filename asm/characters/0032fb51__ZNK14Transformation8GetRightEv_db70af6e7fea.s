/* _ZNK14Transformation8GetRightEv
 * Transformation::GetRight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61553
 * Address: 0x0032fb51  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61553
 * Status: analysis listing
 */

0032fb50 <_ZNK14Transformation8GetRightEv>:
  32fb50:	b510      	push	{r4, lr}
  32fb52:	4b07      	ldr	r3, [pc, #28]	(32fb70 <_ZNK14Transformation8GetRightEv+0x20>)
  32fb54:	b084      	sub	sp, #16
  32fb56:	aa01      	add	r2, sp, #4
  32fb58:	9301      	str	r3, [sp, #4]
  32fb5a:	2300      	movs	r3, #0
  32fb5c:	3138      	adds	r1, #56
  32fb5e:	6053      	str	r3, [r2, #4]
  32fb60:	6093      	str	r3, [r2, #8]
  32fb62:	1c04      	adds	r4, r0, #0
  32fb64:	f75e fcee 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  32fb68:	b004      	add	sp, #16
  32fb6a:	1c20      	adds	r0, r4, #0
  32fb6c:	bd10      	pop	{r4, pc}
  32fb6e:	46c0      	nop			(mov r8, r8)
  32fb70:	bf800000 	.word	0xbf800000
