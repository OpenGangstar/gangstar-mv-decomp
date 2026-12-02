/* _ZN9Character17setNextAnimation2Eifbii
 * Character::setNextAnimation2(int, float, bool, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56963
 * Address: 0x0030f435  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56963
 * Status: analysis listing
 */

0030f434 <_ZN9Character17setNextAnimation2Eifbii>:
  30f434:	b5f0      	push	{r4, r5, r6, r7, lr}
  30f436:	4647      	mov	r7, r8
  30f438:	b480      	push	{r7}
  30f43a:	b084      	sub	sp, #16
  30f43c:	1c04      	adds	r4, r0, #0
  30f43e:	1c0e      	adds	r6, r1, #0
  30f440:	1c17      	adds	r7, r2, #0
  30f442:	4698      	mov	r8, r3
  30f444:	f78f ff02 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f448:	1c21      	adds	r1, r4, #0
  30f44a:	312c      	adds	r1, #44
  30f44c:	1c32      	adds	r2, r6, #0
  30f44e:	f020 fcd7 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30f452:	1c05      	adds	r5, r0, #0
  30f454:	f020 fca6 	bl	32fda4 <_ZN16AnimationManager14isSubAnimationEi>
  30f458:	2800      	cmp	r0, #0
  30f45a:	d11a      	bne.n	30f492 <_ZN9Character17setNextAnimation2Eifbii+0x5e>
  30f45c:	23df      	movs	r3, #223
  30f45e:	009b      	lsls	r3, r3, #2
  30f460:	50e5      	str	r5, [r4, r3]
  30f462:	23de      	movs	r3, #222
  30f464:	009b      	lsls	r3, r3, #2
  30f466:	50e6      	str	r6, [r4, r3]
  30f468:	f78f fef0 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30f46c:	1c28      	adds	r0, r5, #0
  30f46e:	f020 fc73 	bl	32fd58 <_ZN16AnimationManager22getAnimationDescriptorEi>
  30f472:	9b0a      	ldr	r3, [sp, #40]
  30f474:	6841      	ldr	r1, [r0, #4]
  30f476:	1c3a      	adds	r2, r7, #0
  30f478:	9300      	str	r3, [sp, #0]
  30f47a:	9b0b      	ldr	r3, [sp, #44]
  30f47c:	1c20      	adds	r0, r4, #0
  30f47e:	9301      	str	r3, [sp, #4]
  30f480:	2300      	movs	r3, #0
  30f482:	9302      	str	r3, [sp, #8]
  30f484:	4643      	mov	r3, r8
  30f486:	f7ff ff91 	bl	30f3ac <_ZN9Character16setNextAnimationEifbiiPFbPS_N16AnimationManager4ClipEE>
  30f48a:	b004      	add	sp, #16
  30f48c:	bc04      	pop	{r2}
  30f48e:	4690      	mov	r8, r2
  30f490:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30f492:	23e7      	movs	r3, #231
  30f494:	009b      	lsls	r3, r3, #2
  30f496:	50e5      	str	r5, [r4, r3]
  30f498:	23e6      	movs	r3, #230
  30f49a:	009b      	lsls	r3, r3, #2
  30f49c:	50e6      	str	r6, [r4, r3]
  30f49e:	e7e3      	b.n	30f468 <_ZN9Character17setNextAnimation2Eifbii+0x34>
