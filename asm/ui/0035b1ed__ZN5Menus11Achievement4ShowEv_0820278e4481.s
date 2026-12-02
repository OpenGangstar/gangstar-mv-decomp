/* _ZN5Menus11Achievement4ShowEv
 * Menus::Achievement::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47456
 * Address: 0x0035b1ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47456
 * Status: analysis listing
 */

0035b1ec <_ZN5Menus11Achievement4ShowEv>:
  35b1ec:	b510      	push	{r4, lr}
  35b1ee:	b082      	sub	sp, #8
  35b1f0:	1c04      	adds	r4, r0, #0
  35b1f2:	f7ff fff3 	bl	35b1dc <_ZN9MenuState4ShowEv>
  35b1f6:	f729 fed1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b1fa:	2300      	movs	r3, #0
  35b1fc:	2169      	movs	r1, #105
  35b1fe:	2200      	movs	r2, #0
  35b200:	9300      	str	r3, [sp, #0]
  35b202:	f013 fb93 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b206:	4b02      	ldr	r3, [pc, #8]	(35b210 <_ZN5Menus11Achievement4ShowEv+0x24>)
  35b208:	b002      	add	sp, #8
  35b20a:	6723      	str	r3, [r4, #112]
  35b20c:	bd10      	pop	{r4, pc}
  35b20e:	46c0      	nop			(mov r8, r8)
  35b210:	00001388 	.word	0x00001388
