/* _ZN14ScriptCommands6CamSet4skipEv
 * ScriptCommands::CamSet::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54228
 * Address: 0x002f24a5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54228
 * Status: analysis listing
 */

002f24a4 <_ZN14ScriptCommands6CamSet4skipEv>:
  2f24a4:	b510      	push	{r4, lr}
  2f24a6:	6843      	ldr	r3, [r0, #4]
  2f24a8:	b082      	sub	sp, #8
  2f24aa:	695b      	ldr	r3, [r3, #20]
  2f24ac:	1c1c      	adds	r4, r3, #0
  2f24ae:	1e5a      	subs	r2, r3, #1
  2f24b0:	4193      	sbcs	r3, r2
  2f24b2:	425b      	negs	r3, r3
  2f24b4:	3c2c      	subs	r4, #44
  2f24b6:	401c      	ands	r4, r3
  2f24b8:	f05e fcd8 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2f24bc:	6204      	str	r4, [r0, #32]
  2f24be:	f05e fcd5 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2f24c2:	2300      	movs	r3, #0
  2f24c4:	9300      	str	r3, [sp, #0]
  2f24c6:	2103      	movs	r1, #3
  2f24c8:	2200      	movs	r2, #0
  2f24ca:	2300      	movs	r3, #0
  2f24cc:	f05e fa6c 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2f24d0:	b002      	add	sp, #8
  2f24d2:	bd10      	pop	{r4, pc}
