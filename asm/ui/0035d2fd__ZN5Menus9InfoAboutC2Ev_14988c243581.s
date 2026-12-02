/* _ZN5Menus9InfoAboutC2Ev
 * Menus::InfoAbout::InfoAbout()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66635
 * Address: 0x0035d2fd  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66635
 * Status: analysis listing
 */

0035d2fc <_ZN5Menus9InfoAboutC2Ev>:
  35d2fc:	b530      	push	{r4, r5, lr}
  35d2fe:	4d0e      	ldr	r5, [pc, #56]	(35d338 <_ZN5Menus9InfoAboutC2Ev+0x3c>)
  35d300:	490e      	ldr	r1, [pc, #56]	(35d33c <_ZN5Menus9InfoAboutC2Ev+0x40>)
  35d302:	b083      	sub	sp, #12
  35d304:	447d      	add	r5, pc
  35d306:	1869      	adds	r1, r5, r1
  35d308:	1c04      	adds	r4, r0, #0
  35d30a:	f7ff ff27 	bl	35d15c <_ZN5Menus5InfosC2EPKc>
  35d30e:	4b0c      	ldr	r3, [pc, #48]	(35d340 <_ZN5Menus9InfoAboutC2Ev+0x44>)
  35d310:	2201      	movs	r2, #1
  35d312:	1c20      	adds	r0, r4, #0
  35d314:	58eb      	ldr	r3, [r5, r3]
  35d316:	4669      	mov	r1, sp
  35d318:	305c      	adds	r0, #92
  35d31a:	3308      	adds	r3, #8
  35d31c:	6023      	str	r3, [r4, #0]
  35d31e:	2372      	movs	r3, #114
  35d320:	54e2      	strb	r2, [r4, r3]
  35d322:	230e      	movs	r3, #14
  35d324:	9300      	str	r3, [sp, #0]
  35d326:	2202      	movs	r2, #2
  35d328:	2312      	movs	r3, #18
  35d32a:	9301      	str	r3, [sp, #4]
  35d32c:	f7ff fcee 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d330:	b003      	add	sp, #12
  35d332:	1c20      	adds	r0, r4, #0
  35d334:	bd30      	pop	{r4, r5, pc}
  35d336:	46c0      	nop			(mov r8, r8)
  35d338:	00316880 	.word	0x00316880
  35d33c:	fff4fed8 	.word	0xfff4fed8
  35d340:	00002b58 	.word	0x00002b58
