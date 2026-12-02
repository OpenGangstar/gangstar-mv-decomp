/* _ZN11CHudManager15setThrottleModeENS_12ThrottleModeE
 * CHudManager::setThrottleMode(CHudManager::ThrottleMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54054
 * Address: 0x002c201d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source-marker subsystem differs:input
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54054
 * Status: analysis listing
 */

002c201c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>:
  2c201c:	b510      	push	{r4, lr}
  2c201e:	23e0      	movs	r3, #224
  2c2020:	02db      	lsls	r3, r3, #11
  2c2022:	1c04      	adds	r4, r0, #0
  2c2024:	4299      	cmp	r1, r3
  2c2026:	d023      	beq.n	2c2070 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x54>
  2c2028:	4b1c      	ldr	r3, [pc, #112]	(2c209c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x80>)
  2c202a:	4299      	cmp	r1, r3
  2c202c:	d011      	beq.n	2c2052 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x36>
  2c202e:	4b1c      	ldr	r3, [pc, #112]	(2c20a0 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x84>)
  2c2030:	4299      	cmp	r1, r3
  2c2032:	d00e      	beq.n	2c2052 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x36>
  2c2034:	68e0      	ldr	r0, [r4, #12]
  2c2036:	6803      	ldr	r3, [r0, #0]
  2c2038:	689b      	ldr	r3, [r3, #8]
  2c203a:	4798      	blx	r3
  2c203c:	2800      	cmp	r0, #0
  2c203e:	d007      	beq.n	2c2050 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x34>
  2c2040:	68e0      	ldr	r0, [r4, #12]
  2c2042:	6803      	ldr	r3, [r0, #0]
  2c2044:	685b      	ldr	r3, [r3, #4]
  2c2046:	4798      	blx	r3
  2c2048:	68e0      	ldr	r0, [r4, #12]
  2c204a:	6803      	ldr	r3, [r0, #0]
  2c204c:	681b      	ldr	r3, [r3, #0]
  2c204e:	4798      	blx	r3
  2c2050:	bd10      	pop	{r4, pc}
  2c2052:	68e3      	ldr	r3, [r4, #12]
  2c2054:	689a      	ldr	r2, [r3, #8]
  2c2056:	68d9      	ldr	r1, [r3, #12]
  2c2058:	0210      	lsls	r0, r2, #8
  2c205a:	d514      	bpl.n	2c2086 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x6a>
  2c205c:	480f      	ldr	r0, [pc, #60]	(2c209c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x80>)
  2c205e:	4302      	orrs	r2, r0
  2c2060:	609a      	str	r2, [r3, #8]
  2c2062:	68e3      	ldr	r3, [r4, #12]
  2c2064:	4a0f      	ldr	r2, [pc, #60]	(2c20a4 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x88>)
  2c2066:	6899      	ldr	r1, [r3, #8]
  2c2068:	400a      	ands	r2, r1
  2c206a:	609a      	str	r2, [r3, #8]
  2c206c:	6220      	str	r0, [r4, #32]
  2c206e:	e7e1      	b.n	2c2034 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x18>
  2c2070:	68c3      	ldr	r3, [r0, #12]
  2c2072:	689a      	ldr	r2, [r3, #8]
  2c2074:	430a      	orrs	r2, r1
  2c2076:	609a      	str	r2, [r3, #8]
  2c2078:	68c3      	ldr	r3, [r0, #12]
  2c207a:	4a0b      	ldr	r2, [pc, #44]	(2c20a8 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x8c>)
  2c207c:	6898      	ldr	r0, [r3, #8]
  2c207e:	4002      	ands	r2, r0
  2c2080:	609a      	str	r2, [r3, #8]
  2c2082:	6221      	str	r1, [r4, #32]
  2c2084:	e7d6      	b.n	2c2034 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x18>
  2c2086:	4806      	ldr	r0, [pc, #24]	(2c20a0 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x84>)
  2c2088:	60d9      	str	r1, [r3, #12]
  2c208a:	4302      	orrs	r2, r0
  2c208c:	609a      	str	r2, [r3, #8]
  2c208e:	68e3      	ldr	r3, [r4, #12]
  2c2090:	4a06      	ldr	r2, [pc, #24]	(2c20ac <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x90>)
  2c2092:	6899      	ldr	r1, [r3, #8]
  2c2094:	400a      	ands	r2, r1
  2c2096:	609a      	str	r2, [r3, #8]
  2c2098:	6220      	str	r0, [r4, #32]
  2c209a:	e7cb      	b.n	2c2034 <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE+0x18>
  2c209c:	00300008 	.word	0x00300008
  2c20a0:	0000c004 	.word	0x0000c004
  2c20a4:	fff83ffb 	.word	0xfff83ffb
  2c20a8:	ffcf3ff3 	.word	0xffcf3ff3
  2c20ac:	ffc8fff7 	.word	0xffc8fff7
