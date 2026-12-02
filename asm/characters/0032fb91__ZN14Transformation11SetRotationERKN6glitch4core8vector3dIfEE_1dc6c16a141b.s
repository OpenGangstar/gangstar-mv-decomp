/* _ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE
 * Transformation::SetRotation(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58856
 * Address: 0x0032fb91  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Transformation
 * Source file candidate: Transformation.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58856
 * Status: analysis listing
 */

0032fb90 <_ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE>:
  32fb90:	b5f0      	push	{r4, r5, r6, r7, lr}
  32fb92:	4647      	mov	r7, r8
  32fb94:	b480      	push	{r7}
  32fb96:	b084      	sub	sp, #16
  32fb98:	1c04      	adds	r4, r0, #0
  32fb9a:	1c0e      	adds	r6, r1, #0
  32fb9c:	6808      	ldr	r0, [r1, #0]
  32fb9e:	4910      	ldr	r1, [pc, #64]	(32fbe0 <_ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE+0x50>)
  32fba0:	f74f eaf4 	blx	27f18c <_stack+0x1ff18c>
  32fba4:	490e      	ldr	r1, [pc, #56]	(32fbe0 <_ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE+0x50>)
  32fba6:	1c07      	adds	r7, r0, #0
  32fba8:	6870      	ldr	r0, [r6, #4]
  32fbaa:	f74f eaf0 	blx	27f18c <_stack+0x1ff18c>
  32fbae:	490c      	ldr	r1, [pc, #48]	(32fbe0 <_ZN14Transformation11SetRotationERKN6glitch4core8vector3dIfEE+0x50>)
  32fbb0:	4680      	mov	r8, r0
  32fbb2:	68b0      	ldr	r0, [r6, #8]
  32fbb4:	f74f eaea 	blx	27f18c <_stack+0x1ff18c>
  32fbb8:	1c39      	adds	r1, r7, #0
  32fbba:	1c03      	adds	r3, r0, #0
  32fbbc:	4642      	mov	r2, r8
  32fbbe:	4668      	mov	r0, sp
  32fbc0:	f76f feb2 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  32fbc4:	9b00      	ldr	r3, [sp, #0]
  32fbc6:	466d      	mov	r5, sp
  32fbc8:	b004      	add	sp, #16
  32fbca:	63a3      	str	r3, [r4, #56]
  32fbcc:	686b      	ldr	r3, [r5, #4]
  32fbce:	63e3      	str	r3, [r4, #60]
  32fbd0:	68ab      	ldr	r3, [r5, #8]
  32fbd2:	6423      	str	r3, [r4, #64]
  32fbd4:	68eb      	ldr	r3, [r5, #12]
  32fbd6:	6463      	str	r3, [r4, #68]
  32fbd8:	bc04      	pop	{r2}
  32fbda:	4690      	mov	r8, r2
  32fbdc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32fbde:	46c0      	nop			(mov r8, r8)
  32fbe0:	3c8efa35 	.word	0x3c8efa35
