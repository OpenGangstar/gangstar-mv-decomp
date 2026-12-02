/* _ZN7Vehicle13loadExplosionEPKc
 * Vehicle::loadExplosion(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48368
 * Address: 0x00347df5  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48368
 * Status: analysis listing
 */

00347df4 <_ZN7Vehicle13loadExplosionEPKc>:
  347df4:	b510      	push	{r4, lr}
  347df6:	4b0a      	ldr	r3, [pc, #40]	(347e20 <_ZN7Vehicle13loadExplosionEPKc+0x2c>)
  347df8:	4a0a      	ldr	r2, [pc, #40]	(347e24 <_ZN7Vehicle13loadExplosionEPKc+0x30>)
  347dfa:	1c04      	adds	r4, r0, #0
  347dfc:	447b      	add	r3, pc
  347dfe:	589b      	ldr	r3, [r3, r2]
  347e00:	1c08      	adds	r0, r1, #0
  347e02:	1c19      	adds	r1, r3, #0
  347e04:	f12c fa0c 	bl	474220 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  347e08:	23f1      	movs	r3, #241
  347e0a:	009b      	lsls	r3, r3, #2
  347e0c:	50e0      	str	r0, [r4, r3]
  347e0e:	2800      	cmp	r0, #0
  347e10:	d005      	beq.n	347e1e <_ZN7Vehicle13loadExplosionEPKc+0x2a>
  347e12:	6803      	ldr	r3, [r0, #0]
  347e14:	6c5b      	ldr	r3, [r3, #68]
  347e16:	4798      	blx	r3
  347e18:	23f2      	movs	r3, #242
  347e1a:	009b      	lsls	r3, r3, #2
  347e1c:	50e0      	str	r0, [r4, r3]
  347e1e:	bd10      	pop	{r4, pc}
  347e20:	0032bd88 	.word	0x0032bd88
  347e24:	00003310 	.word	0x00003310
