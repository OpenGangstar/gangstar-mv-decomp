/* _ZNK6Camera9getFacingEv
 * Camera::getFacing() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60634
 * Address: 0x0034ffa1  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60634
 * Status: analysis listing
 */

0034ffa0 <_ZNK6Camera9getFacingEv>:
  34ffa0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34ffa2:	4647      	mov	r7, r8
  34ffa4:	b480      	push	{r7}
  34ffa6:	1c04      	adds	r4, r0, #0
  34ffa8:	1c08      	adds	r0, r1, #0
  34ffaa:	1c0d      	adds	r5, r1, #0
  34ffac:	f7ff fff4 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  34ffb0:	1c06      	adds	r6, r0, #0
  34ffb2:	1c28      	adds	r0, r5, #0
  34ffb4:	f7ff fff2 	bl	34ff9c <_ZNK6Camera9getLookAtEv>
  34ffb8:	1c05      	adds	r5, r0, #0
  34ffba:	6869      	ldr	r1, [r5, #4]
  34ffbc:	6870      	ldr	r0, [r6, #4]
  34ffbe:	f72e ec72 	blx	27e8a4 <_stack+0x1fe8a4>
  34ffc2:	68a9      	ldr	r1, [r5, #8]
  34ffc4:	1c07      	adds	r7, r0, #0
  34ffc6:	68b0      	ldr	r0, [r6, #8]
  34ffc8:	f72e ec6c 	blx	27e8a4 <_stack+0x1fe8a4>
  34ffcc:	6829      	ldr	r1, [r5, #0]
  34ffce:	4680      	mov	r8, r0
  34ffd0:	6830      	ldr	r0, [r6, #0]
  34ffd2:	f72e ec68 	blx	27e8a4 <_stack+0x1fe8a4>
  34ffd6:	4643      	mov	r3, r8
  34ffd8:	6020      	str	r0, [r4, #0]
  34ffda:	6067      	str	r7, [r4, #4]
  34ffdc:	1c20      	adds	r0, r4, #0
  34ffde:	60a3      	str	r3, [r4, #8]
  34ffe0:	bc04      	pop	{r2}
  34ffe2:	4690      	mov	r8, r2
  34ffe4:	bdf0      	pop	{r4, r5, r6, r7, pc}
