/* _ZNK18BulletTraceManager14getBoundingBoxEv
 * BulletTraceManager::getBoundingBox() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49882
 * Address: 0x0030ac5d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49882
 * Status: analysis listing
 */

0030ac5c <_ZNK18BulletTraceManager14getBoundingBoxEv>:
  30ac5c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30ac5e:	4c0e      	ldr	r4, [pc, #56]	(30ac98 <_ZNK18BulletTraceManager14getBoundingBoxEv+0x3c>)
  30ac60:	4e0e      	ldr	r6, [pc, #56]	(30ac9c <_ZNK18BulletTraceManager14getBoundingBoxEv+0x40>)
  30ac62:	447c      	add	r4, pc
  30ac64:	19a5      	adds	r5, r4, r6
  30ac66:	68eb      	ldr	r3, [r5, #12]
  30ac68:	07da      	lsls	r2, r3, #31
  30ac6a:	d503      	bpl.n	30ac74 <_ZNK18BulletTraceManager14getBoundingBoxEv+0x18>
  30ac6c:	19a4      	adds	r4, r4, r6
  30ac6e:	1c20      	adds	r0, r4, #0
  30ac70:	3010      	adds	r0, #16
  30ac72:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30ac74:	1c2f      	adds	r7, r5, #0
  30ac76:	370c      	adds	r7, #12
  30ac78:	1c38      	adds	r0, r7, #0
  30ac7a:	f773 efca 	blx	27ec10 <_stack+0x1fec10>
  30ac7e:	2800      	cmp	r0, #0
  30ac80:	d0f4      	beq.n	30ac6c <_ZNK18BulletTraceManager14getBoundingBoxEv+0x10>
  30ac82:	2300      	movs	r3, #0
  30ac84:	612b      	str	r3, [r5, #16]
  30ac86:	616b      	str	r3, [r5, #20]
  30ac88:	61ab      	str	r3, [r5, #24]
  30ac8a:	61eb      	str	r3, [r5, #28]
  30ac8c:	622b      	str	r3, [r5, #32]
  30ac8e:	626b      	str	r3, [r5, #36]
  30ac90:	1c38      	adds	r0, r7, #0
  30ac92:	f774 e8de 	blx	27ee50 <_stack+0x1fee50>
  30ac96:	e7e9      	b.n	30ac6c <_ZNK18BulletTraceManager14getBoundingBoxEv+0x10>
  30ac98:	00368f22 	.word	0x00368f22
  30ac9c:	00432338 	.word	0x00432338
