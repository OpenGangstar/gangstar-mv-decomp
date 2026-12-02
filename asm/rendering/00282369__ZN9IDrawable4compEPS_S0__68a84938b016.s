/* _ZN9IDrawable4compEPS_S0_
 * IDrawable::comp(IDrawable*, IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52132
 * Address: 0x00282369  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IDrawable; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52132
 * Status: analysis listing
 */

00282368 <_ZN9IDrawable4compEPS_S0_>:
  282368:	b570      	push	{r4, r5, r6, lr}
  28236a:	6803      	ldr	r3, [r0, #0]
  28236c:	1c0c      	adds	r4, r1, #0
  28236e:	691b      	ldr	r3, [r3, #16]
  282370:	4798      	blx	r3
  282372:	6823      	ldr	r3, [r4, #0]
  282374:	1c05      	adds	r5, r0, #0
  282376:	1c20      	adds	r0, r4, #0
  282378:	691b      	ldr	r3, [r3, #16]
  28237a:	4798      	blx	r3
  28237c:	2301      	movs	r3, #1
  28237e:	4285      	cmp	r5, r0
  282380:	db00      	blt.n	282384 <_ZN9IDrawable4compEPS_S0_+0x1c>
  282382:	2300      	movs	r3, #0
  282384:	061b      	lsls	r3, r3, #24
  282386:	0e18      	lsrs	r0, r3, #24
  282388:	bd70      	pop	{r4, r5, r6, pc}
