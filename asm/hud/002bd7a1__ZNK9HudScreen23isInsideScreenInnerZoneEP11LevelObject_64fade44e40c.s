/* _ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject
 * HudScreen::isInsideScreenInnerZone(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50009
 * Address: 0x002bd7a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50009
 * Status: analysis listing
 */

002bd7a0 <_ZNK9HudScreen23isInsideScreenInnerZoneEP11LevelObject>:
  2bd7a0:	b500      	push	{lr}
  2bd7a2:	6f43      	ldr	r3, [r0, #116]
  2bd7a4:	b085      	sub	sp, #20
  2bd7a6:	466a      	mov	r2, sp
  2bd7a8:	9300      	str	r3, [sp, #0]
  2bd7aa:	6f83      	ldr	r3, [r0, #120]
  2bd7ac:	9301      	str	r3, [sp, #4]
  2bd7ae:	6fc3      	ldr	r3, [r0, #124]
  2bd7b0:	9302      	str	r3, [sp, #8]
  2bd7b2:	2380      	movs	r3, #128
  2bd7b4:	58c3      	ldr	r3, [r0, r3]
  2bd7b6:	9303      	str	r3, [sp, #12]
  2bd7b8:	f7ff ffa0 	bl	2bd6fc <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>
  2bd7bc:	b005      	add	sp, #20
  2bd7be:	bd00      	pop	{pc}
