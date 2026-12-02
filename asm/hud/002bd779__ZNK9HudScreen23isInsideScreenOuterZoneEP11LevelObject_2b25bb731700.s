/* _ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject
 * HudScreen::isInsideScreenOuterZone(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62149
 * Address: 0x002bd779  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62149
 * Status: analysis listing
 */

002bd778 <_ZNK9HudScreen23isInsideScreenOuterZoneEP11LevelObject>:
  2bd778:	b500      	push	{lr}
  2bd77a:	2384      	movs	r3, #132
  2bd77c:	58c3      	ldr	r3, [r0, r3]
  2bd77e:	b085      	sub	sp, #20
  2bd780:	466a      	mov	r2, sp
  2bd782:	9300      	str	r3, [sp, #0]
  2bd784:	2388      	movs	r3, #136
  2bd786:	58c3      	ldr	r3, [r0, r3]
  2bd788:	9301      	str	r3, [sp, #4]
  2bd78a:	238c      	movs	r3, #140
  2bd78c:	58c3      	ldr	r3, [r0, r3]
  2bd78e:	9302      	str	r3, [sp, #8]
  2bd790:	2390      	movs	r3, #144
  2bd792:	58c3      	ldr	r3, [r0, r3]
  2bd794:	9303      	str	r3, [sp, #12]
  2bd796:	f7ff ffb1 	bl	2bd6fc <_ZNK9HudScreen18isInsideScreenZoneEP11LevelObjectN6glitch4core4rectIiEE>
  2bd79a:	b005      	add	sp, #20
  2bd79c:	bd00      	pop	{pc}
