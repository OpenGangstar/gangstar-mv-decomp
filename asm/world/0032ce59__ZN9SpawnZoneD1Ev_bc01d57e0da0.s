/* _ZN9SpawnZoneD1Ev
 * SpawnZone::~SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60214
 * Address: 0x0032ce59  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60214
 * Status: analysis listing
 */

0032ce58 <_ZN9SpawnZoneD1Ev>:
  32ce58:	b510      	push	{r4, lr}
  32ce5a:	4b19      	ldr	r3, [pc, #100]	(32cec0 <_ZN9SpawnZoneD1Ev+0x68>)
  32ce5c:	4a19      	ldr	r2, [pc, #100]	(32cec4 <_ZN9SpawnZoneD1Ev+0x6c>)
  32ce5e:	1c04      	adds	r4, r0, #0
  32ce60:	447b      	add	r3, pc
  32ce62:	589a      	ldr	r2, [r3, r2]
  32ce64:	3208      	adds	r2, #8
  32ce66:	6002      	str	r2, [r0, #0]
  32ce68:	6fc0      	ldr	r0, [r0, #124]
  32ce6a:	2800      	cmp	r0, #0
  32ce6c:	d002      	beq.n	32ce74 <_ZN9SpawnZoneD1Ev+0x1c>
  32ce6e:	2100      	movs	r1, #0
  32ce70:	f754 faa2 	bl	2813b8 <_Z10CustomFreePvi>
  32ce74:	6f63      	ldr	r3, [r4, #116]
  32ce76:	6f20      	ldr	r0, [r4, #112]
  32ce78:	4283      	cmp	r3, r0
  32ce7a:	d00c      	beq.n	32ce96 <_ZN9SpawnZoneD1Ev+0x3e>
  32ce7c:	1c19      	adds	r1, r3, #0
  32ce7e:	4a12      	ldr	r2, [pc, #72]	(32cec8 <_ZN9SpawnZoneD1Ev+0x70>)
  32ce80:	392c      	subs	r1, #44
  32ce82:	1a09      	subs	r1, r1, r0
  32ce84:	0889      	lsrs	r1, r1, #2
  32ce86:	4351      	muls	r1, r2
  32ce88:	4a10      	ldr	r2, [pc, #64]	(32cecc <_ZN9SpawnZoneD1Ev+0x74>)
  32ce8a:	4011      	ands	r1, r2
  32ce8c:	222c      	movs	r2, #44
  32ce8e:	4252      	negs	r2, r2
  32ce90:	434a      	muls	r2, r1
  32ce92:	3a2c      	subs	r2, #44
  32ce94:	189b      	adds	r3, r3, r2
  32ce96:	2b00      	cmp	r3, #0
  32ce98:	d002      	beq.n	32cea0 <_ZN9SpawnZoneD1Ev+0x48>
  32ce9a:	2100      	movs	r1, #0
  32ce9c:	f754 fa8c 	bl	2813b8 <_Z10CustomFreePvi>
  32cea0:	1c20      	adds	r0, r4, #0
  32cea2:	3058      	adds	r0, #88
  32cea4:	f756 fea0 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  32cea8:	6ce0      	ldr	r0, [r4, #76]
  32ceaa:	2800      	cmp	r0, #0
  32ceac:	d002      	beq.n	32ceb4 <_ZN9SpawnZoneD1Ev+0x5c>
  32ceae:	2100      	movs	r1, #0
  32ceb0:	f754 fa82 	bl	2813b8 <_Z10CustomFreePvi>
  32ceb4:	1c20      	adds	r0, r4, #0
  32ceb6:	f7ff f889 	bl	32bfcc <_ZN10SpawnPointD2Ev>
  32ceba:	1c20      	adds	r0, r4, #0
  32cebc:	bd10      	pop	{r4, pc}
  32cebe:	46c0      	nop			(mov r8, r8)
  32cec0:	00346d24 	.word	0x00346d24
  32cec4:	00003590 	.word	0x00003590
  32cec8:	3a2e8ba3 	.word	0x3a2e8ba3
  32cecc:	3fffffff 	.word	0x3fffffff
