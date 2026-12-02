/* _ZN11MenuManager5popToEPKcbb
 * MenuManager::popTo(char const*, bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59512
 * Address: 0x003553c5  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59512
 * Status: analysis listing
 */

003553c4 <_ZN11MenuManager5popToEPKcbb>:
  3553c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3553c6:	4647      	mov	r7, r8
  3553c8:	b480      	push	{r7}
  3553ca:	1c04      	adds	r4, r0, #0
  3553cc:	1c20      	adds	r0, r4, #0
  3553ce:	1c0f      	adds	r7, r1, #0
  3553d0:	1c15      	adds	r5, r2, #0
  3553d2:	4698      	mov	r8, r3
  3553d4:	26b4      	movs	r6, #180
  3553d6:	f7ff facf 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  3553da:	2800      	cmp	r0, #0
  3553dc:	dd11      	ble.n	355402 <_ZN11MenuManager5popToEPKcbb+0x3e>
  3553de:	59a0      	ldr	r0, [r4, r6]
  3553e0:	f05b fbb6 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3553e4:	1c39      	adds	r1, r7, #0
  3553e6:	3008      	adds	r0, #8
  3553e8:	f729 ea38 	blx	27e85c <_stack+0x1fe85c>
  3553ec:	2800      	cmp	r0, #0
  3553ee:	d008      	beq.n	355402 <_ZN11MenuManager5popToEPKcbb+0x3e>
  3553f0:	1c20      	adds	r0, r4, #0
  3553f2:	4641      	mov	r1, r8
  3553f4:	f7ff ff9c 	bl	355330 <_ZN11MenuManager3popEb>
  3553f8:	1c20      	adds	r0, r4, #0
  3553fa:	f7ff fabd 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  3553fe:	2800      	cmp	r0, #0
  355400:	dced      	bgt.n	3553de <_ZN11MenuManager5popToEPKcbb+0x1a>
  355402:	2d00      	cmp	r5, #0
  355404:	d102      	bne.n	35540c <_ZN11MenuManager5popToEPKcbb+0x48>
  355406:	bc04      	pop	{r2}
  355408:	4690      	mov	r8, r2
  35540a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35540c:	1c20      	adds	r0, r4, #0
  35540e:	4641      	mov	r1, r8
  355410:	f7ff ff8e 	bl	355330 <_ZN11MenuManager3popEb>
  355414:	e7f7      	b.n	355406 <_ZN11MenuManager5popToEPKcbb+0x42>
