/* _ZN12TargetMarker11getInstanceEv
 * TargetMarker::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58484
 * Address: 0x002bba91  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:TargetMarker
 * Source file candidate: MiniMap.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58484
 * Status: analysis listing
 */

002bba90 <_ZN12TargetMarker11getInstanceEv>:
  2bba90:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2bba92:	4c0f      	ldr	r4, [pc, #60]	(2bbad0 <_ZN12TargetMarker11getInstanceEv+0x40>)
  2bba94:	4b0f      	ldr	r3, [pc, #60]	(2bbad4 <_ZN12TargetMarker11getInstanceEv+0x44>)
  2bba96:	447c      	add	r4, pc
  2bba98:	58e5      	ldr	r5, [r4, r3]
  2bba9a:	682b      	ldr	r3, [r5, #0]
  2bba9c:	07da      	lsls	r2, r3, #31
  2bba9e:	d502      	bpl.n	2bbaa6 <_ZN12TargetMarker11getInstanceEv+0x16>
  2bbaa0:	4e0d      	ldr	r6, [pc, #52]	(2bbad8 <_ZN12TargetMarker11getInstanceEv+0x48>)
  2bbaa2:	59a0      	ldr	r0, [r4, r6]
  2bbaa4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2bbaa6:	1c28      	adds	r0, r5, #0
  2bbaa8:	f7c3 e8b2 	blx	27ec10 <_stack+0x1fec10>
  2bbaac:	2800      	cmp	r0, #0
  2bbaae:	d0f7      	beq.n	2bbaa0 <_ZN12TargetMarker11getInstanceEv+0x10>
  2bbab0:	4e09      	ldr	r6, [pc, #36]	(2bbad8 <_ZN12TargetMarker11getInstanceEv+0x48>)
  2bbab2:	59a7      	ldr	r7, [r4, r6]
  2bbab4:	1c38      	adds	r0, r7, #0
  2bbab6:	f003 fabf 	bl	2bf038 <_ZN12TargetMarkerC1Ev>
  2bbaba:	1c28      	adds	r0, r5, #0
  2bbabc:	f7c3 e9c8 	blx	27ee50 <_stack+0x1fee50>
  2bbac0:	4b06      	ldr	r3, [pc, #24]	(2bbadc <_ZN12TargetMarker11getInstanceEv+0x4c>)
  2bbac2:	1c38      	adds	r0, r7, #0
  2bbac4:	58e1      	ldr	r1, [r4, r3]
  2bbac6:	4b06      	ldr	r3, [pc, #24]	(2bbae0 <_ZN12TargetMarker11getInstanceEv+0x50>)
  2bbac8:	58e2      	ldr	r2, [r4, r3]
  2bbaca:	f7c2 eebc 	blx	27e844 <_stack+0x1fe844>
  2bbace:	e7e8      	b.n	2bbaa2 <_ZN12TargetMarker11getInstanceEv+0x12>
  2bbad0:	003b80ee 	.word	0x003b80ee
  2bbad4:	000016e0 	.word	0x000016e0
  2bbad8:	00000c0c 	.word	0x00000c0c
  2bbadc:	0000188c 	.word	0x0000188c
  2bbae0:	00001220 	.word	0x00001220
