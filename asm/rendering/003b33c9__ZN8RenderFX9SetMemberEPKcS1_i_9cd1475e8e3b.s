/* _ZN8RenderFX9SetMemberEPKcS1_i
 * RenderFX::SetMember(char const*, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63445
 * Address: 0x003b33c9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63445
 * Status: analysis listing
 */

003b33c8 <_ZN8RenderFX9SetMemberEPKcS1_i>:
  3b33c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b33ca:	b087      	sub	sp, #28
  3b33cc:	ac01      	add	r4, sp, #4
  3b33ce:	1c17      	adds	r7, r2, #0
  3b33d0:	2200      	movs	r2, #0
  3b33d2:	1c06      	adds	r6, r0, #0
  3b33d4:	7022      	strb	r2, [r4, #0]
  3b33d6:	1c18      	adds	r0, r3, #0
  3b33d8:	2202      	movs	r2, #2
  3b33da:	1c0d      	adds	r5, r1, #0
  3b33dc:	7062      	strb	r2, [r4, #1]
  3b33de:	f6cb eeb8 	blx	27f150 <_stack+0x1ff150>
  3b33e2:	9004      	str	r0, [sp, #16]
  3b33e4:	9105      	str	r1, [sp, #20]
  3b33e6:	9b04      	ldr	r3, [sp, #16]
  3b33e8:	1c30      	adds	r0, r6, #0
  3b33ea:	1c29      	adds	r1, r5, #0
  3b33ec:	9302      	str	r3, [sp, #8]
  3b33ee:	9b05      	ldr	r3, [sp, #20]
  3b33f0:	1c3a      	adds	r2, r7, #0
  3b33f2:	9303      	str	r3, [sp, #12]
  3b33f4:	1c23      	adds	r3, r4, #0
  3b33f6:	f7ff ff93 	bl	3b3320 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE>
  3b33fa:	1c20      	adds	r0, r4, #0
  3b33fc:	f7f2 f8f4 	bl	3a55e8 <_ZN7gameswf8as_value9drop_refsEv>
  3b3400:	b007      	add	sp, #28
  3b3402:	bdf0      	pop	{r4, r5, r6, r7, pc}
