/* _ZN8RenderFX9SetMemberEPKcS1_S1_
 * RenderFX::SetMember(char const*, char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59314
 * Address: 0x003b3405  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59314
 * Status: analysis listing
 */

003b3404 <_ZN8RenderFX9SetMemberEPKcS1_S1_>:
  3b3404:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3406:	b085      	sub	sp, #20
  3b3408:	ac01      	add	r4, sp, #4
  3b340a:	1c06      	adds	r6, r0, #0
  3b340c:	1c0d      	adds	r5, r1, #0
  3b340e:	1c17      	adds	r7, r2, #0
  3b3410:	1c20      	adds	r0, r4, #0
  3b3412:	2200      	movs	r2, #0
  3b3414:	1c19      	adds	r1, r3, #0
  3b3416:	7022      	strb	r2, [r4, #0]
  3b3418:	7062      	strb	r2, [r4, #1]
  3b341a:	f7f2 f98b 	bl	3a5734 <_ZN7gameswf8as_value10set_stringEPKc>
  3b341e:	1c30      	adds	r0, r6, #0
  3b3420:	1c29      	adds	r1, r5, #0
  3b3422:	1c3a      	adds	r2, r7, #0
  3b3424:	1c23      	adds	r3, r4, #0
  3b3426:	f7ff ff7b 	bl	3b3320 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE>
  3b342a:	1c20      	adds	r0, r4, #0
  3b342c:	f7f2 f8dc 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3b3430:	b005      	add	sp, #20
  3b3432:	bdf0      	pop	{r4, r5, r6, r7, pc}
