/* _Z9lerpColorRN6glitch5video7SColorfERKS1_S4_f
 * lerpColor(glitch::video::SColorf&, glitch::video::SColorf const&, glitch::video::SColorf const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50137
 * Address: 0x0031e211  Size: 0x8a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50137
 * Status: analysis listing
 */

0031e210 <_Z9lerpColorRN6glitch5video7SColorfERKS1_S4_f>:
  31e210:	b5f0      	push	{r4, r5, r6, r7, lr}
  31e212:	4647      	mov	r7, r8
  31e214:	b480      	push	{r7}
  31e216:	1c1c      	adds	r4, r3, #0
  31e218:	68cb      	ldr	r3, [r1, #12]
  31e21a:	1c07      	adds	r7, r0, #0
  31e21c:	1c0e      	adds	r6, r1, #0
  31e21e:	68d0      	ldr	r0, [r2, #12]
  31e220:	1c19      	adds	r1, r3, #0
  31e222:	1c15      	adds	r5, r2, #0
  31e224:	4698      	mov	r8, r3
  31e226:	f760 eb3e 	blx	27e8a4 <_stack+0x1fe8a4>
  31e22a:	1c01      	adds	r1, r0, #0
  31e22c:	1c20      	adds	r0, r4, #0
  31e22e:	f760 efae 	blx	27f18c <_stack+0x1ff18c>
  31e232:	1c01      	adds	r1, r0, #0
  31e234:	4640      	mov	r0, r8
  31e236:	f760 eed2 	blx	27efdc <_stack+0x1fefdc>
  31e23a:	6833      	ldr	r3, [r6, #0]
  31e23c:	60f8      	str	r0, [r7, #12]
  31e23e:	6828      	ldr	r0, [r5, #0]
  31e240:	1c19      	adds	r1, r3, #0
  31e242:	4698      	mov	r8, r3
  31e244:	f760 eb2e 	blx	27e8a4 <_stack+0x1fe8a4>
  31e248:	1c01      	adds	r1, r0, #0
  31e24a:	1c20      	adds	r0, r4, #0
  31e24c:	f760 ef9e 	blx	27f18c <_stack+0x1ff18c>
  31e250:	1c01      	adds	r1, r0, #0
  31e252:	4640      	mov	r0, r8
  31e254:	f760 eec2 	blx	27efdc <_stack+0x1fefdc>
  31e258:	6873      	ldr	r3, [r6, #4]
  31e25a:	6038      	str	r0, [r7, #0]
  31e25c:	6868      	ldr	r0, [r5, #4]
  31e25e:	1c19      	adds	r1, r3, #0
  31e260:	4698      	mov	r8, r3
  31e262:	f760 eb20 	blx	27e8a4 <_stack+0x1fe8a4>
  31e266:	1c01      	adds	r1, r0, #0
  31e268:	1c20      	adds	r0, r4, #0
  31e26a:	f760 ef90 	blx	27f18c <_stack+0x1ff18c>
  31e26e:	1c01      	adds	r1, r0, #0
  31e270:	4640      	mov	r0, r8
  31e272:	f760 eeb4 	blx	27efdc <_stack+0x1fefdc>
  31e276:	68b6      	ldr	r6, [r6, #8]
  31e278:	6078      	str	r0, [r7, #4]
  31e27a:	68a8      	ldr	r0, [r5, #8]
  31e27c:	1c31      	adds	r1, r6, #0
  31e27e:	f760 eb12 	blx	27e8a4 <_stack+0x1fe8a4>
  31e282:	1c01      	adds	r1, r0, #0
  31e284:	1c20      	adds	r0, r4, #0
  31e286:	f760 ef82 	blx	27f18c <_stack+0x1ff18c>
  31e28a:	1c01      	adds	r1, r0, #0
  31e28c:	1c30      	adds	r0, r6, #0
  31e28e:	f760 eea6 	blx	27efdc <_stack+0x1fefdc>
  31e292:	60b8      	str	r0, [r7, #8]
  31e294:	bc04      	pop	{r2}
  31e296:	4690      	mov	r8, r2
  31e298:	bdf0      	pop	{r4, r5, r6, r7, pc}
