/* _ZN7EnvZone3MixEPS_fRN6glitch5video6SColorES4_S4_
 * EnvZone::Mix(EnvZone*, float, glitch::video::SColor&, glitch::video::SColor&, glitch::video::SColor&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54759
 * Address: 0x003210cd  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54759
 * Status: analysis listing
 */

003210cc <_ZN7EnvZone3MixEPS_fRN6glitch5video6SColorES4_S4_>:
  3210cc:	b570      	push	{r4, r5, r6, lr}
  3210ce:	1c05      	adds	r5, r0, #0
  3210d0:	1c0c      	adds	r4, r1, #0
  3210d2:	1c16      	adds	r6, r2, #0
  3210d4:	2900      	cmp	r1, #0
  3210d6:	d018      	beq.n	32110a <_ZN7EnvZone3MixEPS_fRN6glitch5video6SColorES4_S4_+0x3e>
  3210d8:	1c2a      	adds	r2, r5, #0
  3210da:	1c21      	adds	r1, r4, #0
  3210dc:	1c18      	adds	r0, r3, #0
  3210de:	3144      	adds	r1, #68
  3210e0:	1c33      	adds	r3, r6, #0
  3210e2:	3244      	adds	r2, #68
  3210e4:	f7fd f832 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  3210e8:	1c2a      	adds	r2, r5, #0
  3210ea:	1c21      	adds	r1, r4, #0
  3210ec:	1c33      	adds	r3, r6, #0
  3210ee:	9804      	ldr	r0, [sp, #16]
  3210f0:	3148      	adds	r1, #72
  3210f2:	3248      	adds	r2, #72
  3210f4:	f7fd f82a 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  3210f8:	1c2a      	adds	r2, r5, #0
  3210fa:	1c21      	adds	r1, r4, #0
  3210fc:	1c33      	adds	r3, r6, #0
  3210fe:	314c      	adds	r1, #76
  321100:	324c      	adds	r2, #76
  321102:	9805      	ldr	r0, [sp, #20]
  321104:	f7fd f822 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  321108:	bd70      	pop	{r4, r5, r6, pc}
  32110a:	1c04      	adds	r4, r0, #0
  32110c:	e7e4      	b.n	3210d8 <_ZN7EnvZone3MixEPS_fRN6glitch5video6SColorES4_S4_+0xc>
