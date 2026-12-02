/* _ZN16MissionObjective10setMessageEiiN11MenuManager5eTextE
 * MissionObjective::setMessage(int, int, MenuManager::eText)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67084
 * Address: 0x002bb4a1  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionObjective; source-marker subsystem differs:ui
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67084
 * Status: analysis listing
 */

002bb4a0 <_ZN16MissionObjective10setMessageEiiN11MenuManager5eTextE>:
  2bb4a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bb4a2:	4647      	mov	r7, r8
  2bb4a4:	b480      	push	{r7}
  2bb4a6:	1c04      	adds	r4, r0, #0
  2bb4a8:	1c0d      	adds	r5, r1, #0
  2bb4aa:	1c16      	adds	r6, r2, #0
  2bb4ac:	1c1f      	adds	r7, r3, #0
  2bb4ae:	f09a fd15 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb4b2:	1c2a      	adds	r2, r5, #0
  2bb4b4:	2300      	movs	r3, #0
  2bb4b6:	6e61      	ldr	r1, [r4, #100]
  2bb4b8:	f099 fedc 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb4bc:	f09a fd0e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb4c0:	210a      	movs	r1, #10
  2bb4c2:	f099 fc15 	bl	354cf0 <_ZNK11MenuManager12getTextWidthENS_5eTextE>
  2bb4c6:	4680      	mov	r8, r0
  2bb4c8:	f09a fd08 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2bb4cc:	2201      	movs	r2, #1
  2bb4ce:	6e61      	ldr	r1, [r4, #100]
  2bb4d0:	4252      	negs	r2, r2
  2bb4d2:	2300      	movs	r3, #0
  2bb4d4:	f099 fece 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  2bb4d8:	1c32      	adds	r2, r6, #0
  2bb4da:	1c3b      	adds	r3, r7, #0
  2bb4dc:	1c20      	adds	r0, r4, #0
  2bb4de:	1c29      	adds	r1, r5, #0
  2bb4e0:	f7ff ffa8 	bl	2bb434 <_ZN7Message10setMessageEiiN11MenuManager5eTextE>
  2bb4e4:	6da3      	ldr	r3, [r4, #88]
  2bb4e6:	6ee1      	ldr	r1, [r4, #108]
  2bb4e8:	2200      	movs	r2, #0
  2bb4ea:	6a98      	ldr	r0, [r3, #40]
  2bb4ec:	f0a8 f8c0 	bl	363670 <_ZNK7ASprite24GetAnimFrameBoundingRectEii>
  2bb4f0:	6843      	ldr	r3, [r0, #4]
  2bb4f2:	6800      	ldr	r0, [r0, #0]
  2bb4f4:	6da5      	ldr	r5, [r4, #88]
  2bb4f6:	1ac0      	subs	r0, r0, r3
  2bb4f8:	3064      	adds	r0, #100
  2bb4fa:	4440      	add	r0, r8
  2bb4fc:	f7c3 ec48 	blx	27ed90 <_stack+0x1fed90>
  2bb500:	68aa      	ldr	r2, [r5, #8]
  2bb502:	1c01      	adds	r1, r0, #0
  2bb504:	2300      	movs	r3, #0
  2bb506:	1c28      	adds	r0, r5, #0
  2bb508:	f0a7 fde6 	bl	3630d8 <_ZN10AnimObject11SetPositionEfff>
  2bb50c:	6da0      	ldr	r0, [r4, #88]
  2bb50e:	f0a7 fde9 	bl	3630e4 <_ZN10AnimObject7RestartEv>
  2bb512:	bc04      	pop	{r2}
  2bb514:	4690      	mov	r8, r2
  2bb516:	bdf0      	pop	{r4, r5, r6, r7, pc}
