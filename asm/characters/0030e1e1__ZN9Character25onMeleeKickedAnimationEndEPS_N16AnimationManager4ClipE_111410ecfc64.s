/* _ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeKickedAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70158
 * Address: 0x0030e1e1  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70158
 * Status: analysis listing
 */

0030e1e0 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE>:
  30e1e0:	b084      	sub	sp, #16
  30e1e2:	b530      	push	{r4, r5, lr}
  30e1e4:	b085      	sub	sp, #20
  30e1e6:	1c04      	adds	r4, r0, #0
  30e1e8:	a809      	add	r0, sp, #36
  30e1ea:	6083      	str	r3, [r0, #8]
  30e1ec:	6042      	str	r2, [r0, #4]
  30e1ee:	6822      	ldr	r2, [r4, #0]
  30e1f0:	9109      	str	r1, [sp, #36]
  30e1f2:	23cc      	movs	r3, #204
  30e1f4:	58d3      	ldr	r3, [r2, r3]
  30e1f6:	210d      	movs	r1, #13
  30e1f8:	1c20      	adds	r0, r4, #0
  30e1fa:	1c25      	adds	r5, r4, #0
  30e1fc:	4798      	blx	r3
  30e1fe:	352c      	adds	r5, #44
  30e200:	f791 f824 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e204:	2349      	movs	r3, #73
  30e206:	1c29      	adds	r1, r5, #0
  30e208:	2267      	movs	r2, #103
  30e20a:	9300      	str	r3, [sp, #0]
  30e20c:	1c2b      	adds	r3, r5, #0
  30e20e:	f021 fe13 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30e212:	f791 f81b 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e216:	1c29      	adds	r1, r5, #0
  30e218:	2267      	movs	r2, #103
  30e21a:	f021 fdf1 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30e21e:	1c03      	adds	r3, r0, #0
  30e220:	2000      	movs	r0, #0
  30e222:	2b00      	cmp	r3, #0
  30e224:	dd0f      	ble.n	30e246 <_ZN9Character25onMeleeKickedAnimationEndEPS_N16AnimationManager4ClipE+0x66>
  30e226:	2106      	movs	r1, #6
  30e228:	6822      	ldr	r2, [r4, #0]
  30e22a:	9100      	str	r1, [sp, #0]
  30e22c:	217d      	movs	r1, #125
  30e22e:	9101      	str	r1, [sp, #4]
  30e230:	23c4      	movs	r3, #196
  30e232:	2100      	movs	r1, #0
  30e234:	005b      	lsls	r3, r3, #1
  30e236:	9102      	str	r1, [sp, #8]
  30e238:	58d5      	ldr	r5, [r2, r3]
  30e23a:	22fe      	movs	r2, #254
  30e23c:	1c20      	adds	r0, r4, #0
  30e23e:	2167      	movs	r1, #103
  30e240:	0592      	lsls	r2, r2, #22
  30e242:	2300      	movs	r3, #0
  30e244:	47a8      	blx	r5
  30e246:	b005      	add	sp, #20
  30e248:	bc30      	pop	{r4, r5}
  30e24a:	bc08      	pop	{r3}
  30e24c:	b004      	add	sp, #16
  30e24e:	4718      	bx	r3
