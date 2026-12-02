/* _ZN7MiniMap22registerForMapTrackingEP11LevelObjectb
 * MiniMap::registerForMapTracking(LevelObject*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71361
 * Address: 0x002bbcc5  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:MiniMap
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71361
 * Status: analysis listing
 */

002bbcc4 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb>:
  2bbcc4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bbcc6:	4647      	mov	r7, r8
  2bbcc8:	b480      	push	{r7}
  2bbcca:	4f1b      	ldr	r7, [pc, #108]	(2bbd38 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x74>)
  2bbccc:	1c06      	adds	r6, r0, #0
  2bbcce:	1c08      	adds	r0, r1, #0
  2bbcd0:	447f      	add	r7, pc
  2bbcd2:	1c0d      	adds	r5, r1, #0
  2bbcd4:	4690      	mov	r8, r2
  2bbcd6:	f7e3 fc4b 	bl	29f570 <_ZNK11LevelObject10getMapIconEv>
  2bbcda:	3001      	adds	r0, #1
  2bbcdc:	d028      	beq.n	2bbd30 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x6c>
  2bbcde:	1c32      	adds	r2, r6, #0
  2bbce0:	6df4      	ldr	r4, [r6, #92]
  2bbce2:	325c      	adds	r2, #92
  2bbce4:	e003      	b.n	2bbcee <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x2a>
  2bbce6:	68a3      	ldr	r3, [r4, #8]
  2bbce8:	429d      	cmp	r5, r3
  2bbcea:	d021      	beq.n	2bbd30 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x6c>
  2bbcec:	6824      	ldr	r4, [r4, #0]
  2bbcee:	4294      	cmp	r4, r2
  2bbcf0:	d1f9      	bne.n	2bbce6 <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x22>
  2bbcf2:	4912      	ldr	r1, [pc, #72]	(2bbd3c <_ZN7MiniMap22registerForMapTrackingEP11LevelObjectb+0x78>)
  2bbcf4:	225a      	movs	r2, #90
  2bbcf6:	2301      	movs	r3, #1
  2bbcf8:	1879      	adds	r1, r7, r1
  2bbcfa:	202c      	movs	r0, #44
  2bbcfc:	f7c5 fc10 	bl	281520 <_Z11CustomAllocjPKcii>
  2bbd00:	1c07      	adds	r7, r0, #0
  2bbd02:	f0a7 f99d 	bl	363040 <_ZN10AnimObjectC1Ev>
  2bbd06:	6af3      	ldr	r3, [r6, #44]
  2bbd08:	1c28      	adds	r0, r5, #0
  2bbd0a:	62bb      	str	r3, [r7, #40]
  2bbd0c:	f7e3 fc30 	bl	29f570 <_ZNK11LevelObject10getMapIconEv>
  2bbd10:	1c01      	adds	r1, r0, #0
  2bbd12:	1c38      	adds	r0, r7, #0
  2bbd14:	f0a7 f9ea 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2bbd18:	2014      	movs	r0, #20
  2bbd1a:	f7c5 fcc5 	bl	2816a8 <_Z11CustomAllocj>
  2bbd1e:	4643      	mov	r3, r8
  2bbd20:	7403      	strb	r3, [r0, #16]
  2bbd22:	60c7      	str	r7, [r0, #12]
  2bbd24:	6085      	str	r5, [r0, #8]
  2bbd26:	6e33      	ldr	r3, [r6, #96]
  2bbd28:	6004      	str	r4, [r0, #0]
  2bbd2a:	6043      	str	r3, [r0, #4]
  2bbd2c:	6018      	str	r0, [r3, #0]
  2bbd2e:	6630      	str	r0, [r6, #96]
  2bbd30:	bc04      	pop	{r2}
  2bbd32:	4690      	mov	r8, r2
  2bbd34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bbd36:	46c0      	nop			(mov r8, r8)
  2bbd38:	003b7eb4 	.word	0x003b7eb4
  2bbd3c:	fff45f6c 	.word	0xfff45f6c
