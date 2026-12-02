/* _ZN5Menus8Tutorial4ShowEv
 * Menus::Tutorial::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58317
 * Address: 0x0035b215  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58317
 * Status: analysis listing
 */

0035b214 <_ZN5Menus8Tutorial4ShowEv>:
  35b214:	b500      	push	{lr}
  35b216:	b083      	sub	sp, #12
  35b218:	f7ff ffe0 	bl	35b1dc <_ZN9MenuState4ShowEv>
  35b21c:	f729 febe 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b220:	2300      	movs	r3, #0
  35b222:	216a      	movs	r1, #106
  35b224:	2200      	movs	r2, #0
  35b226:	9300      	str	r3, [sp, #0]
  35b228:	f013 fb80 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b22c:	b003      	add	sp, #12
  35b22e:	bd00      	pop	{pc}
