/* _ZN9SpawnZoneD2Ev
 * SpawnZone::~SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54508
 * Address: 0x0032ced1  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54508
 * Status: analysis listing
 */

0032ced0 <_ZN9SpawnZoneD2Ev>:
  32ced0:	b510      	push	{r4, lr}
  32ced2:	4b19      	ldr	r3, [pc, #100]	(32cf38 <_ZN9SpawnZoneD2Ev+0x68>)
  32ced4:	4a19      	ldr	r2, [pc, #100]	(32cf3c <_ZN9SpawnZoneD2Ev+0x6c>)
  32ced6:	1c04      	adds	r4, r0, #0
  32ced8:	447b      	add	r3, pc
  32ceda:	589a      	ldr	r2, [r3, r2]
  32cedc:	3208      	adds	r2, #8
  32cede:	6002      	str	r2, [r0, #0]
  32cee0:	6fc0      	ldr	r0, [r0, #124]
  32cee2:	2800      	cmp	r0, #0
  32cee4:	d002      	beq.n	32ceec <_ZN9SpawnZoneD2Ev+0x1c>
  32cee6:	2100      	movs	r1, #0
  32cee8:	f754 fa66 	bl	2813b8 <_Z10CustomFreePvi>
  32ceec:	6f63      	ldr	r3, [r4, #116]
  32ceee:	6f20      	ldr	r0, [r4, #112]
  32cef0:	4283      	cmp	r3, r0
  32cef2:	d00c      	beq.n	32cf0e <_ZN9SpawnZoneD2Ev+0x3e>
  32cef4:	1c19      	adds	r1, r3, #0
  32cef6:	4a12      	ldr	r2, [pc, #72]	(32cf40 <_ZN9SpawnZoneD2Ev+0x70>)
  32cef8:	392c      	subs	r1, #44
  32cefa:	1a09      	subs	r1, r1, r0
  32cefc:	0889      	lsrs	r1, r1, #2
  32cefe:	4351      	muls	r1, r2
  32cf00:	4a10      	ldr	r2, [pc, #64]	(32cf44 <_ZN9SpawnZoneD2Ev+0x74>)
  32cf02:	4011      	ands	r1, r2
  32cf04:	222c      	movs	r2, #44
  32cf06:	4252      	negs	r2, r2
  32cf08:	434a      	muls	r2, r1
  32cf0a:	3a2c      	subs	r2, #44
  32cf0c:	189b      	adds	r3, r3, r2
  32cf0e:	2b00      	cmp	r3, #0
  32cf10:	d002      	beq.n	32cf18 <_ZN9SpawnZoneD2Ev+0x48>
  32cf12:	2100      	movs	r1, #0
  32cf14:	f754 fa50 	bl	2813b8 <_Z10CustomFreePvi>
  32cf18:	1c20      	adds	r0, r4, #0
  32cf1a:	3058      	adds	r0, #88
  32cf1c:	f756 fe64 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  32cf20:	6ce0      	ldr	r0, [r4, #76]
  32cf22:	2800      	cmp	r0, #0
  32cf24:	d002      	beq.n	32cf2c <_ZN9SpawnZoneD2Ev+0x5c>
  32cf26:	2100      	movs	r1, #0
  32cf28:	f754 fa46 	bl	2813b8 <_Z10CustomFreePvi>
  32cf2c:	1c20      	adds	r0, r4, #0
  32cf2e:	f7ff f84d 	bl	32bfcc <_ZN10SpawnPointD2Ev>
  32cf32:	1c20      	adds	r0, r4, #0
  32cf34:	bd10      	pop	{r4, pc}
  32cf36:	46c0      	nop			(mov r8, r8)
  32cf38:	00346cac 	.word	0x00346cac
  32cf3c:	00003590 	.word	0x00003590
  32cf40:	3a2e8ba3 	.word	0x3a2e8ba3
  32cf44:	3fffffff 	.word	0x3fffffff
