/* _ZN11MenuManager6popAllEb
 * MenuManager::popAll(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69033
 * Address: 0x00355501  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69033
 * Status: analysis listing
 */

00355500 <_ZN11MenuManager6popAllEb>:
  355500:	b5f0      	push	{r4, r5, r6, r7, lr}
  355502:	23b4      	movs	r3, #180
  355504:	58c3      	ldr	r3, [r0, r3]
  355506:	258c      	movs	r5, #140
  355508:	006d      	lsls	r5, r5, #1
  35550a:	595b      	ldr	r3, [r3, r5]
  35550c:	b083      	sub	sp, #12
  35550e:	1c04      	adds	r4, r0, #0
  355510:	1c0f      	adds	r7, r1, #0
  355512:	2b00      	cmp	r3, #0
  355514:	dd08      	ble.n	355528 <_ZN11MenuManager6popAllEb+0x28>
  355516:	26b4      	movs	r6, #180
  355518:	1c20      	adds	r0, r4, #0
  35551a:	2101      	movs	r1, #1
  35551c:	f7ff ff08 	bl	355330 <_ZN11MenuManager3popEb>
  355520:	59a3      	ldr	r3, [r4, r6]
  355522:	595b      	ldr	r3, [r3, r5]
  355524:	2b00      	cmp	r3, #0
  355526:	dcf7      	bgt.n	355518 <_ZN11MenuManager6popAllEb+0x18>
  355528:	2f00      	cmp	r7, #0
  35552a:	d107      	bne.n	35553c <_ZN11MenuManager6popAllEb+0x3c>
  35552c:	f72f fd36 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  355530:	2164      	movs	r1, #100
  355532:	2200      	movs	r2, #0
  355534:	2300      	movs	r3, #0
  355536:	9700      	str	r7, [sp, #0]
  355538:	f019 f9f8 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35553c:	b003      	add	sp, #12
  35553e:	bdf0      	pop	{r4, r5, r6, r7, pc}
