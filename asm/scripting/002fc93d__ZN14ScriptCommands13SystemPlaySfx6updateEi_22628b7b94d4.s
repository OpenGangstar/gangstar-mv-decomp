/* _ZN14ScriptCommands13SystemPlaySfx6updateEi
 * ScriptCommands::SystemPlaySfx::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46554
 * Address: 0x002fc93d  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46554
 * Status: analysis listing
 */

002fc93c <_ZN14ScriptCommands13SystemPlaySfx6updateEi>:
  2fc93c:	b570      	push	{r4, r5, r6, lr}
  2fc93e:	b086      	sub	sp, #24
  2fc940:	1c04      	adds	r4, r0, #0
  2fc942:	f788 fb2b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc946:	6921      	ldr	r1, [r4, #16]
  2fc948:	23fe      	movs	r3, #254
  2fc94a:	249f      	movs	r4, #159
  2fc94c:	00a4      	lsls	r4, r4, #2
  2fc94e:	2201      	movs	r2, #1
  2fc950:	059b      	lsls	r3, r3, #22
  2fc952:	5502      	strb	r2, [r0, r4]
  2fc954:	2600      	movs	r6, #0
  2fc956:	9300      	str	r3, [sp, #0]
  2fc958:	9202      	str	r2, [sp, #8]
  2fc95a:	9303      	str	r3, [sp, #12]
  2fc95c:	2200      	movs	r2, #0
  2fc95e:	2300      	movs	r3, #0
  2fc960:	1c05      	adds	r5, r0, #0
  2fc962:	9601      	str	r6, [sp, #4]
  2fc964:	9604      	str	r6, [sp, #16]
  2fc966:	f073 fdf7 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  2fc96a:	b006      	add	sp, #24
  2fc96c:	552e      	strb	r6, [r5, r4]
  2fc96e:	2001      	movs	r0, #1
  2fc970:	bd70      	pop	{r4, r5, r6, pc}
