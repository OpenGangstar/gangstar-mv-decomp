/* _ZN14ScriptCommands13CineExplosion5setupEv
 * ScriptCommands::CineExplosion::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59352
 * Address: 0x002fcd35  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59352
 * Status: analysis listing
 */

002fcd34 <_ZN14ScriptCommands13CineExplosion5setupEv>:
  2fcd34:	b510      	push	{r4, lr}
  2fcd36:	1c03      	adds	r3, r0, #0
  2fcd38:	b088      	sub	sp, #32
  2fcd3a:	6959      	ldr	r1, [r3, #20]
  2fcd3c:	6840      	ldr	r0, [r0, #4]
  2fcd3e:	f7eb f89b 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2fcd42:	6803      	ldr	r3, [r0, #0]
  2fcd44:	ac05      	add	r4, sp, #20
  2fcd46:	1c01      	adds	r1, r0, #0
  2fcd48:	6ddb      	ldr	r3, [r3, #92]
  2fcd4a:	1c20      	adds	r0, r4, #0
  2fcd4c:	4798      	blx	r3
  2fcd4e:	23fe      	movs	r3, #254
  2fcd50:	aa02      	add	r2, sp, #8
  2fcd52:	059b      	lsls	r3, r3, #22
  2fcd54:	6053      	str	r3, [r2, #4]
  2fcd56:	6093      	str	r3, [r2, #8]
  2fcd58:	1c21      	adds	r1, r4, #0
  2fcd5a:	2001      	movs	r0, #1
  2fcd5c:	9302      	str	r3, [sp, #8]
  2fcd5e:	f7c6 ff0f 	bl	2c3b80 <_ZN9Explosion13drawExplosionEiRKN6glitch4core8vector3dIfEES3_>
  2fcd62:	f788 f91b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fcd66:	218f      	movs	r1, #143
  2fcd68:	2300      	movs	r3, #0
  2fcd6a:	0049      	lsls	r1, r1, #1
  2fcd6c:	2200      	movs	r2, #0
  2fcd6e:	9300      	str	r3, [sp, #0]
  2fcd70:	f071 fddc 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2fcd74:	b008      	add	sp, #32
  2fcd76:	bd10      	pop	{r4, pc}
