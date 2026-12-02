/* _ZN5Trail10ModifyLifeEf
 * Trail::ModifyLife(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66949
 * Address: 0x002e1cc5  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66949
 * Status: analysis listing
 */

002e1cc4 <_ZN5Trail10ModifyLifeEf>:
  2e1cc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e1cc6:	4647      	mov	r7, r8
  2e1cc8:	b480      	push	{r7}
  2e1cca:	2300      	movs	r3, #0
  2e1ccc:	62c3      	str	r3, [r0, #44]
  2e1cce:	6903      	ldr	r3, [r0, #16]
  2e1cd0:	1c04      	adds	r4, r0, #0
  2e1cd2:	4688      	mov	r8, r1
  2e1cd4:	2b00      	cmp	r3, #0
  2e1cd6:	dd1b      	ble.n	2e1d10 <_ZN5Trail10ModifyLifeEf+0x4c>
  2e1cd8:	6a45      	ldr	r5, [r0, #36]
  2e1cda:	69a8      	ldr	r0, [r5, #24]
  2e1cdc:	2800      	cmp	r0, #0
  2e1cde:	dd17      	ble.n	2e1d10 <_ZN5Trail10ModifyLifeEf+0x4c>
  2e1ce0:	271c      	movs	r7, #28
  2e1ce2:	2600      	movs	r6, #0
  2e1ce4:	e005      	b.n	2e1cf2 <_ZN5Trail10ModifyLifeEf+0x2e>
  2e1ce6:	6a65      	ldr	r5, [r4, #36]
  2e1ce8:	19ed      	adds	r5, r5, r7
  2e1cea:	69a8      	ldr	r0, [r5, #24]
  2e1cec:	371c      	adds	r7, #28
  2e1cee:	2800      	cmp	r0, #0
  2e1cf0:	dd0e      	ble.n	2e1d10 <_ZN5Trail10ModifyLifeEf+0x4c>
  2e1cf2:	f79d e84e 	blx	27ed90 <_stack+0x1fed90>
  2e1cf6:	4641      	mov	r1, r8
  2e1cf8:	f79d ea48 	blx	27f18c <_stack+0x1ff18c>
  2e1cfc:	f79c ee4a 	blx	27e994 <_stack+0x1fe994>
  2e1d00:	61a8      	str	r0, [r5, #24]
  2e1d02:	6ae3      	ldr	r3, [r4, #44]
  2e1d04:	3601      	adds	r6, #1
  2e1d06:	3301      	adds	r3, #1
  2e1d08:	62e3      	str	r3, [r4, #44]
  2e1d0a:	6923      	ldr	r3, [r4, #16]
  2e1d0c:	42b3      	cmp	r3, r6
  2e1d0e:	dcea      	bgt.n	2e1ce6 <_ZN5Trail10ModifyLifeEf+0x22>
  2e1d10:	bc04      	pop	{r2}
  2e1d12:	4690      	mov	r8, r2
  2e1d14:	bdf0      	pop	{r4, r5, r6, r7, pc}
