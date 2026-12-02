/* _ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable
 * Application::UnRegisterForDrawingInScene(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63728
 * Address: 0x00285525  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63728
 * Status: analysis listing
 */

00285524 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable>:
  285524:	b570      	push	{r4, r5, r6, lr}
  285526:	1e0d      	subs	r5, r1, #0
  285528:	d00c      	beq.n	285544 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x20>
  28552a:	4b0b      	ldr	r3, [pc, #44]	(285558 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x34>)
  28552c:	4a0a      	ldr	r2, [pc, #40]	(285558 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x34>)
  28552e:	58c3      	ldr	r3, [r0, r3]
  285530:	1886      	adds	r6, r0, r2
  285532:	429e      	cmp	r6, r3
  285534:	d006      	beq.n	285544 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x20>
  285536:	689a      	ldr	r2, [r3, #8]
  285538:	681c      	ldr	r4, [r3, #0]
  28553a:	4295      	cmp	r5, r2
  28553c:	d003      	beq.n	285546 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x22>
  28553e:	1c23      	adds	r3, r4, #0
  285540:	429e      	cmp	r6, r3
  285542:	d1f8      	bne.n	285536 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x12>
  285544:	bd70      	pop	{r4, r5, r6, pc}
  285546:	685a      	ldr	r2, [r3, #4]
  285548:	1c18      	adds	r0, r3, #0
  28554a:	2100      	movs	r1, #0
  28554c:	6014      	str	r4, [r2, #0]
  28554e:	6062      	str	r2, [r4, #4]
  285550:	f7fb ff32 	bl	2813b8 <_Z10CustomFreePvi>
  285554:	1c23      	adds	r3, r4, #0
  285556:	e7f3      	b.n	285540 <_ZN11Application27UnRegisterForDrawingInSceneEP9IDrawable+0x1c>
  285558:	000179a4 	.word	0x000179a4
