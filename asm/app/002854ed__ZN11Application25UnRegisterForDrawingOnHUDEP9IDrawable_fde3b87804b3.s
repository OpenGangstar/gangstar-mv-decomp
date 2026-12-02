/* _ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable
 * Application::UnRegisterForDrawingOnHUD(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48099
 * Address: 0x002854ed  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48099
 * Status: analysis listing
 */

002854ec <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable>:
  2854ec:	b570      	push	{r4, r5, r6, lr}
  2854ee:	1e0d      	subs	r5, r1, #0
  2854f0:	d00c      	beq.n	28550c <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x20>
  2854f2:	4b0b      	ldr	r3, [pc, #44]	(285520 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x34>)
  2854f4:	4a0a      	ldr	r2, [pc, #40]	(285520 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x34>)
  2854f6:	58c3      	ldr	r3, [r0, r3]
  2854f8:	1886      	adds	r6, r0, r2
  2854fa:	429e      	cmp	r6, r3
  2854fc:	d006      	beq.n	28550c <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x20>
  2854fe:	689a      	ldr	r2, [r3, #8]
  285500:	681c      	ldr	r4, [r3, #0]
  285502:	4295      	cmp	r5, r2
  285504:	d003      	beq.n	28550e <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x22>
  285506:	1c23      	adds	r3, r4, #0
  285508:	429e      	cmp	r6, r3
  28550a:	d1f8      	bne.n	2854fe <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x12>
  28550c:	bd70      	pop	{r4, r5, r6, pc}
  28550e:	685a      	ldr	r2, [r3, #4]
  285510:	1c18      	adds	r0, r3, #0
  285512:	2100      	movs	r1, #0
  285514:	6014      	str	r4, [r2, #0]
  285516:	6062      	str	r2, [r4, #4]
  285518:	f7fb ff4e 	bl	2813b8 <_Z10CustomFreePvi>
  28551c:	1c23      	adds	r3, r4, #0
  28551e:	e7f3      	b.n	285508 <_ZN11Application25UnRegisterForDrawingOnHUDEP9IDrawable+0x1c>
  285520:	000179ac 	.word	0x000179ac
