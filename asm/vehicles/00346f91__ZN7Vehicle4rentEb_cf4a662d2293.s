/* _ZN7Vehicle4rentEb
 * Vehicle::rent(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59699
 * Address: 0x00346f91  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59699
 * Status: analysis listing
 */

00346f90 <_ZN7Vehicle4rentEb>:
  346f90:	b570      	push	{r4, r5, r6, lr}
  346f92:	1c04      	adds	r4, r0, #0
  346f94:	1e0d      	subs	r5, r1, #0
  346f96:	d010      	beq.n	346fba <_ZN7Vehicle4rentEb+0x2a>
  346f98:	23c0      	movs	r3, #192
  346f9a:	005b      	lsls	r3, r3, #1
  346f9c:	58c1      	ldr	r1, [r0, r3]
  346f9e:	2280      	movs	r2, #128
  346fa0:	0252      	lsls	r2, r2, #9
  346fa2:	430a      	orrs	r2, r1
  346fa4:	50c2      	str	r2, [r0, r3]
  346fa6:	2101      	movs	r1, #1
  346fa8:	1c20      	adds	r0, r4, #0
  346faa:	f75a fe91 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  346fae:	1c29      	adds	r1, r5, #0
  346fb0:	1c20      	adds	r0, r4, #0
  346fb2:	2201      	movs	r2, #1
  346fb4:	f76f fcc2 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  346fb8:	bd70      	pop	{r4, r5, r6, pc}
  346fba:	23c0      	movs	r3, #192
  346fbc:	005b      	lsls	r3, r3, #1
  346fbe:	58c1      	ldr	r1, [r0, r3]
  346fc0:	4a02      	ldr	r2, [pc, #8]	(346fcc <_ZN7Vehicle4rentEb+0x3c>)
  346fc2:	400a      	ands	r2, r1
  346fc4:	2101      	movs	r1, #1
  346fc6:	50c2      	str	r2, [r0, r3]
  346fc8:	4249      	negs	r1, r1
  346fca:	e7ed      	b.n	346fa8 <_ZN7Vehicle4rentEb+0x18>
  346fcc:	fffeffff 	.word	0xfffeffff
