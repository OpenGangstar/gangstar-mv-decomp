/* _ZN14ScriptCommands18SystemRepeatRandom6updateEi
 * ScriptCommands::SystemRepeatRandom::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56056
 * Address: 0x002f2175  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56056
 * Status: analysis listing
 */

002f2174 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi>:
  2f2174:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f2176:	230a      	movs	r3, #10
  2f2178:	425b      	negs	r3, r3
  2f217a:	69c2      	ldr	r2, [r0, #28]
  2f217c:	434b      	muls	r3, r1
  2f217e:	1c04      	adds	r4, r0, #0
  2f2180:	189b      	adds	r3, r3, r2
  2f2182:	61c3      	str	r3, [r0, #28]
  2f2184:	2b00      	cmp	r3, #0
  2f2186:	dd01      	ble.n	2f218c <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x18>
  2f2188:	2001      	movs	r0, #1
  2f218a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f218c:	f78d e81c 	blx	27f1c8 <_stack+0x1ff1c8>
  2f2190:	69a6      	ldr	r6, [r4, #24]
  2f2192:	6961      	ldr	r1, [r4, #20]
  2f2194:	6863      	ldr	r3, [r4, #4]
  2f2196:	1b89      	subs	r1, r1, r6
  2f2198:	695d      	ldr	r5, [r3, #20]
  2f219a:	f78c edca 	blx	27ed30 <_stack+0x1fed30>
  2f219e:	682f      	ldr	r7, [r5, #0]
  2f21a0:	198a      	adds	r2, r1, r6
  2f21a2:	1c28      	adds	r0, r5, #0
  2f21a4:	6bbb      	ldr	r3, [r7, #56]
  2f21a6:	210c      	movs	r1, #12
  2f21a8:	4798      	blx	r3
  2f21aa:	6923      	ldr	r3, [r4, #16]
  2f21ac:	61e3      	str	r3, [r4, #28]
  2f21ae:	e7eb      	b.n	2f2188 <_ZN14ScriptCommands18SystemRepeatRandom6updateEi+0x14>
