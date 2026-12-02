/* _ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE
 * EnvZone::Contains(glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66539
 * Address: 0x00320cf9  Size: 0x6a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66539
 * Status: analysis listing
 */

00320cf8 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE>:
  320cf8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  320cfa:	680e      	ldr	r6, [r1, #0]
  320cfc:	1c04      	adds	r4, r0, #0
  320cfe:	1c0d      	adds	r5, r1, #0
  320d00:	6ac0      	ldr	r0, [r0, #44]
  320d02:	1c31      	adds	r1, r6, #0
  320d04:	f75e e862 	blx	27edcc <_stack+0x1fedcc>
  320d08:	2700      	movs	r7, #0
  320d0a:	2800      	cmp	r0, #0
  320d0c:	d005      	beq.n	320d1a <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x22>
  320d0e:	1c30      	adds	r0, r6, #0
  320d10:	6ba1      	ldr	r1, [r4, #56]
  320d12:	f75e e85c 	blx	27edcc <_stack+0x1fedcc>
  320d16:	2800      	cmp	r0, #0
  320d18:	d121      	bne.n	320d5e <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x66>
  320d1a:	686e      	ldr	r6, [r5, #4]
  320d1c:	6b20      	ldr	r0, [r4, #48]
  320d1e:	1c31      	adds	r1, r6, #0
  320d20:	f75e e854 	blx	27edcc <_stack+0x1fedcc>
  320d24:	2800      	cmp	r0, #0
  320d26:	d005      	beq.n	320d34 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x3c>
  320d28:	1c30      	adds	r0, r6, #0
  320d2a:	6be1      	ldr	r1, [r4, #60]
  320d2c:	f75e e84e 	blx	27edcc <_stack+0x1fedcc>
  320d30:	2800      	cmp	r0, #0
  320d32:	d111      	bne.n	320d58 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x60>
  320d34:	2700      	movs	r7, #0
  320d36:	68ad      	ldr	r5, [r5, #8]
  320d38:	6b60      	ldr	r0, [r4, #52]
  320d3a:	1c29      	adds	r1, r5, #0
  320d3c:	f75e e846 	blx	27edcc <_stack+0x1fedcc>
  320d40:	2800      	cmp	r0, #0
  320d42:	d007      	beq.n	320d54 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x5c>
  320d44:	1c28      	adds	r0, r5, #0
  320d46:	6c21      	ldr	r1, [r4, #64]
  320d48:	f75e e840 	blx	27edcc <_stack+0x1fedcc>
  320d4c:	1c03      	adds	r3, r0, #0
  320d4e:	1c38      	adds	r0, r7, #0
  320d50:	2b00      	cmp	r3, #0
  320d52:	d100      	bne.n	320d56 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x5e>
  320d54:	2000      	movs	r0, #0
  320d56:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  320d58:	2301      	movs	r3, #1
  320d5a:	401f      	ands	r7, r3
  320d5c:	e7eb      	b.n	320d36 <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x3e>
  320d5e:	2701      	movs	r7, #1
  320d60:	e7db      	b.n	320d1a <_ZN7EnvZone8ContainsERKN6glitch4core8vector3dIfEE+0x22>
