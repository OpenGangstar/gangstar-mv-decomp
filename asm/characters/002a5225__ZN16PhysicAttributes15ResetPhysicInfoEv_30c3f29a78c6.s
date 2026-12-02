/* _ZN16PhysicAttributes15ResetPhysicInfoEv
 * PhysicAttributes::ResetPhysicInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64085
 * Address: 0x002a5225  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64085
 * Status: analysis listing
 */

002a5224 <_ZN16PhysicAttributes15ResetPhysicInfoEv>:
  2a5224:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a5226:	4b0f      	ldr	r3, [pc, #60]	(2a5264 <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x40>)
  2a5228:	6b42      	ldr	r2, [r0, #52]
  2a522a:	1c05      	adds	r5, r0, #0
  2a522c:	447b      	add	r3, pc
  2a522e:	2a00      	cmp	r2, #0
  2a5230:	dd17      	ble.n	2a5262 <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x3e>
  2a5232:	4a0d      	ldr	r2, [pc, #52]	(2a5268 <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x44>)
  2a5234:	2400      	movs	r4, #0
  2a5236:	2600      	movs	r6, #0
  2a5238:	589f      	ldr	r7, [r3, r2]
  2a523a:	6b28      	ldr	r0, [r5, #48]
  2a523c:	6839      	ldr	r1, [r7, #0]
  2a523e:	1900      	adds	r0, r0, r4
  2a5240:	f7ff ff42 	bl	2a50c8 <_ZN10PhysicInfo5ResetEP7b2World>
  2a5244:	4273      	negs	r3, r6
  2a5246:	4173      	adcs	r3, r6
  2a5248:	6b2a      	ldr	r2, [r5, #48]
  2a524a:	3601      	adds	r6, #1
  2a524c:	1912      	adds	r2, r2, r4
  2a524e:	328c      	adds	r2, #140
  2a5250:	7013      	strb	r3, [r2, #0]
  2a5252:	6b2a      	ldr	r2, [r5, #48]
  2a5254:	1912      	adds	r2, r2, r4
  2a5256:	328d      	adds	r2, #141
  2a5258:	7013      	strb	r3, [r2, #0]
  2a525a:	6b6b      	ldr	r3, [r5, #52]
  2a525c:	34d0      	adds	r4, #208
  2a525e:	42b3      	cmp	r3, r6
  2a5260:	dceb      	bgt.n	2a523a <_ZN16PhysicAttributes15ResetPhysicInfoEv+0x16>
  2a5262:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a5264:	003ce958 	.word	0x003ce958
  2a5268:	000012ac 	.word	0x000012ac
