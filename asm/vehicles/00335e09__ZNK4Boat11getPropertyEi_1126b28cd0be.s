/* _ZNK4Boat11getPropertyEi
 * Boat::getProperty(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51481
 * Address: 0x00335e09  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51481
 * Status: analysis listing
 */

00335e08 <_ZNK4Boat11getPropertyEi>:
  335e08:	b570      	push	{r4, r5, r6, lr}
  335e0a:	4c12      	ldr	r4, [pc, #72]	(335e54 <_ZNK4Boat11getPropertyEi+0x4c>)
  335e0c:	1c05      	adds	r5, r0, #0
  335e0e:	447c      	add	r4, pc
  335e10:	2995      	cmp	r1, #149
  335e12:	d002      	beq.n	335e1a <_ZNK4Boat11getPropertyEi+0x12>
  335e14:	f011 f83a 	bl	346e8c <_ZNK7Vehicle11getPropertyEi>
  335e18:	bd70      	pop	{r4, r5, r6, pc}
  335e1a:	f769 fc59 	bl	29f6d0 <_ZNK11LevelObject11GetMetatypeEv>
  335e1e:	2860      	cmp	r0, #96
  335e20:	d016      	beq.n	335e50 <_ZNK4Boat11getPropertyEi+0x48>
  335e22:	69ab      	ldr	r3, [r5, #24]
  335e24:	6b1b      	ldr	r3, [r3, #48]
  335e26:	881a      	ldrh	r2, [r3, #0]
  335e28:	4b0b      	ldr	r3, [pc, #44]	(335e58 <_ZNK4Boat11getPropertyEi+0x50>)
  335e2a:	58e3      	ldr	r3, [r4, r3]
  335e2c:	681b      	ldr	r3, [r3, #0]
  335e2e:	429a      	cmp	r2, r3
  335e30:	d00e      	beq.n	335e50 <_ZNK4Boat11getPropertyEi+0x48>
  335e32:	682a      	ldr	r2, [r5, #0]
  335e34:	238c      	movs	r3, #140
  335e36:	1c28      	adds	r0, r5, #0
  335e38:	58d3      	ldr	r3, [r2, r3]
  335e3a:	4798      	blx	r3
  335e3c:	21fe      	movs	r1, #254
  335e3e:	0589      	lsls	r1, r1, #22
  335e40:	2400      	movs	r4, #0
  335e42:	f748 efc4 	blx	27edcc <_stack+0x1fedcc>
  335e46:	2800      	cmp	r0, #0
  335e48:	d000      	beq.n	335e4c <_ZNK4Boat11getPropertyEi+0x44>
  335e4a:	2401      	movs	r4, #1
  335e4c:	1c20      	adds	r0, r4, #0
  335e4e:	e7e3      	b.n	335e18 <_ZNK4Boat11getPropertyEi+0x10>
  335e50:	2000      	movs	r0, #0
  335e52:	e7e1      	b.n	335e18 <_ZNK4Boat11getPropertyEi+0x10>
  335e54:	0033dd76 	.word	0x0033dd76
  335e58:	000033a4 	.word	0x000033a4
