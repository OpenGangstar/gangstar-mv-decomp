/* _ZN14ScriptCommands15SystemPlayMusic6updateEi
 * ScriptCommands::SystemPlayMusic::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48667
 * Address: 0x002fc975  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48667
 * Status: analysis listing
 */

002fc974 <_ZN14ScriptCommands15SystemPlayMusic6updateEi>:
  2fc974:	b570      	push	{r4, r5, r6, lr}
  2fc976:	b086      	sub	sp, #24
  2fc978:	1c04      	adds	r4, r0, #0
  2fc97a:	f788 fb0f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2fc97e:	6923      	ldr	r3, [r4, #16]
  2fc980:	6961      	ldr	r1, [r4, #20]
  2fc982:	249f      	movs	r4, #159
  2fc984:	3b01      	subs	r3, #1
  2fc986:	425a      	negs	r2, r3
  2fc988:	4153      	adcs	r3, r2
  2fc98a:	22fe      	movs	r2, #254
  2fc98c:	1c05      	adds	r5, r0, #0
  2fc98e:	00a4      	lsls	r4, r4, #2
  2fc990:	2001      	movs	r0, #1
  2fc992:	0592      	lsls	r2, r2, #22
  2fc994:	5528      	strb	r0, [r5, r4]
  2fc996:	2600      	movs	r6, #0
  2fc998:	9200      	str	r2, [sp, #0]
  2fc99a:	9002      	str	r0, [sp, #8]
  2fc99c:	9203      	str	r2, [sp, #12]
  2fc99e:	1c28      	adds	r0, r5, #0
  2fc9a0:	2200      	movs	r2, #0
  2fc9a2:	9601      	str	r6, [sp, #4]
  2fc9a4:	9604      	str	r6, [sp, #16]
  2fc9a6:	f073 fdd7 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  2fc9aa:	b006      	add	sp, #24
  2fc9ac:	552e      	strb	r6, [r5, r4]
  2fc9ae:	2001      	movs	r0, #1
  2fc9b0:	bd70      	pop	{r4, r5, r6, pc}
