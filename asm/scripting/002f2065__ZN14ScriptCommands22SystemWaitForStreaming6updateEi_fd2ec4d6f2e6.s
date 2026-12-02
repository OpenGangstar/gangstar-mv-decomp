/* _ZN14ScriptCommands22SystemWaitForStreaming6updateEi
 * ScriptCommands::SystemWaitForStreaming::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49531
 * Address: 0x002f2065  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49531
 * Status: analysis listing
 */

002f2064 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi>:
  2f2064:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f2066:	4c24      	ldr	r4, [pc, #144]	(2f20f8 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x94>)
  2f2068:	7c46      	ldrb	r6, [r0, #17]
  2f206a:	1c05      	adds	r5, r0, #0
  2f206c:	447c      	add	r4, pc
  2f206e:	1c0f      	adds	r7, r1, #0
  2f2070:	2e00      	cmp	r6, #0
  2f2072:	d01d      	beq.n	2f20b0 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x4c>
  2f2074:	4b21      	ldr	r3, [pc, #132]	(2f20fc <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x98>)
  2f2076:	2200      	movs	r2, #0
  2f2078:	58e3      	ldr	r3, [r4, r3]
  2f207a:	701a      	strb	r2, [r3, #0]
  2f207c:	4b20      	ldr	r3, [pc, #128]	(2f2100 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x9c>)
  2f207e:	58e3      	ldr	r3, [r4, r3]
  2f2080:	681a      	ldr	r2, [r3, #0]
  2f2082:	2a00      	cmp	r2, #0
  2f2084:	d105      	bne.n	2f2092 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x2e>
  2f2086:	4a1f      	ldr	r2, [pc, #124]	(2f2104 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xa0>)
  2f2088:	58a2      	ldr	r2, [r4, r2]
  2f208a:	6811      	ldr	r1, [r2, #0]
  2f208c:	6019      	str	r1, [r3, #0]
  2f208e:	4b1e      	ldr	r3, [pc, #120]	(2f2108 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xa4>)
  2f2090:	6013      	str	r3, [r2, #0]
  2f2092:	4b1e      	ldr	r3, [pc, #120]	(2f210c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xa8>)
  2f2094:	491e      	ldr	r1, [pc, #120]	(2f2110 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xac>)
  2f2096:	58e3      	ldr	r3, [r4, r3]
  2f2098:	681a      	ldr	r2, [r3, #0]
  2f209a:	428a      	cmp	r2, r1
  2f209c:	dc26      	bgt.n	2f20ec <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x88>
  2f209e:	18bf      	adds	r7, r7, r2
  2f20a0:	601f      	str	r7, [r3, #0]
  2f20a2:	2010      	movs	r0, #16
  2f20a4:	f21e faa8 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  2f20a8:	2000      	movs	r0, #0
  2f20aa:	2300      	movs	r3, #0
  2f20ac:	746b      	strb	r3, [r5, #17]
  2f20ae:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f20b0:	f79e fe7e 	bl	290db0 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  2f20b4:	2800      	cmp	r0, #0
  2f20b6:	d0dd      	beq.n	2f2074 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x10>
  2f20b8:	4b10      	ldr	r3, [pc, #64]	(2f20fc <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x98>)
  2f20ba:	2201      	movs	r2, #1
  2f20bc:	58e3      	ldr	r3, [r4, r3]
  2f20be:	701a      	strb	r2, [r3, #0]
  2f20c0:	4b0f      	ldr	r3, [pc, #60]	(2f2100 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x9c>)
  2f20c2:	58e3      	ldr	r3, [r4, r3]
  2f20c4:	681a      	ldr	r2, [r3, #0]
  2f20c6:	2a00      	cmp	r2, #0
  2f20c8:	d003      	beq.n	2f20d2 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x6e>
  2f20ca:	490e      	ldr	r1, [pc, #56]	(2f2104 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xa0>)
  2f20cc:	601e      	str	r6, [r3, #0]
  2f20ce:	5861      	ldr	r1, [r4, r1]
  2f20d0:	600a      	str	r2, [r1, #0]
  2f20d2:	4b0e      	ldr	r3, [pc, #56]	(2f210c <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xa8>)
  2f20d4:	2001      	movs	r0, #1
  2f20d6:	58e3      	ldr	r3, [r4, r3]
  2f20d8:	681a      	ldr	r2, [r3, #0]
  2f20da:	4b0d      	ldr	r3, [pc, #52]	(2f2110 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0xac>)
  2f20dc:	429a      	cmp	r2, r3
  2f20de:	dde4      	ble.n	2f20aa <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x46>
  2f20e0:	f016 fe52 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f20e4:	f015 f9f6 	bl	3074d4 <_ZN13ScriptManager11hideLoadingEv>
  2f20e8:	2001      	movs	r0, #1
  2f20ea:	e7de      	b.n	2f20aa <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x46>
  2f20ec:	f016 fe4c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f20f0:	f015 f9fa 	bl	3074e8 <_ZN13ScriptManager11showLoadingEv>
  2f20f4:	e7d5      	b.n	2f20a2 <_ZN14ScriptCommands22SystemWaitForStreaming6updateEi+0x3e>
  2f20f6:	46c0      	nop			(mov r8, r8)
  2f20f8:	00381b18 	.word	0x00381b18
  2f20fc:	00002a08 	.word	0x00002a08
  2f2100:	00001944 	.word	0x00001944
  2f2104:	0000366c 	.word	0x0000366c
  2f2108:	000005dc 	.word	0x000005dc
  2f210c:	00000678 	.word	0x00000678
  2f2110:	00000bb7 	.word	0x00000bb7
