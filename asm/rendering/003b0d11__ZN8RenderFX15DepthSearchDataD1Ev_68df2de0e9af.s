/* _ZN8RenderFX15DepthSearchDataD1Ev
 * RenderFX::DepthSearchData::~DepthSearchData()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70176
 * Address: 0x003b0d11  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70176
 * Status: analysis listing
 */

003b0d10 <_ZN8RenderFX15DepthSearchDataD1Ev>:
  3b0d10:	b570      	push	{r4, r5, r6, lr}
  3b0d12:	1c04      	adds	r4, r0, #0
  3b0d14:	6963      	ldr	r3, [r4, #20]
  3b0d16:	3010      	adds	r0, #16
  3b0d18:	2b00      	cmp	r3, #0
  3b0d1a:	dd0f      	ble.n	3b0d3c <_ZN8RenderFX15DepthSearchDataD1Ev+0x2c>
  3b0d1c:	2300      	movs	r3, #0
  3b0d1e:	6163      	str	r3, [r4, #20]
  3b0d20:	2100      	movs	r1, #0
  3b0d22:	f7ff ff8b 	bl	3b0c3c <_ZN7gameswf5arrayIN8RenderFX16DepthSearchEntryEE7reserveEi>
  3b0d26:	6863      	ldr	r3, [r4, #4]
  3b0d28:	2b00      	cmp	r3, #0
  3b0d2a:	dd14      	ble.n	3b0d56 <_ZN8RenderFX15DepthSearchDataD1Ev+0x46>
  3b0d2c:	2300      	movs	r3, #0
  3b0d2e:	1c20      	adds	r0, r4, #0
  3b0d30:	6063      	str	r3, [r4, #4]
  3b0d32:	2100      	movs	r1, #0
  3b0d34:	f7a8 f858 	bl	358de8 <_ZN7gameswf5arrayIiE7reserveEi>
  3b0d38:	1c20      	adds	r0, r4, #0
  3b0d3a:	bd70      	pop	{r4, r5, r6, pc}
  3b0d3c:	2b00      	cmp	r3, #0
  3b0d3e:	daed      	bge.n	3b0d1c <_ZN8RenderFX15DepthSearchDataD1Ev+0xc>
  3b0d40:	00da      	lsls	r2, r3, #3
  3b0d42:	2500      	movs	r5, #0
  3b0d44:	6921      	ldr	r1, [r4, #16]
  3b0d46:	3301      	adds	r3, #1
  3b0d48:	1889      	adds	r1, r1, r2
  3b0d4a:	600d      	str	r5, [r1, #0]
  3b0d4c:	604d      	str	r5, [r1, #4]
  3b0d4e:	3208      	adds	r2, #8
  3b0d50:	2b00      	cmp	r3, #0
  3b0d52:	d1f7      	bne.n	3b0d44 <_ZN8RenderFX15DepthSearchDataD1Ev+0x34>
  3b0d54:	e7e2      	b.n	3b0d1c <_ZN8RenderFX15DepthSearchDataD1Ev+0xc>
  3b0d56:	2b00      	cmp	r3, #0
  3b0d58:	dae8      	bge.n	3b0d2c <_ZN8RenderFX15DepthSearchDataD1Ev+0x1c>
  3b0d5a:	009a      	lsls	r2, r3, #2
  3b0d5c:	2000      	movs	r0, #0
  3b0d5e:	6821      	ldr	r1, [r4, #0]
  3b0d60:	3301      	adds	r3, #1
  3b0d62:	5088      	str	r0, [r1, r2]
  3b0d64:	3204      	adds	r2, #4
  3b0d66:	2b00      	cmp	r3, #0
  3b0d68:	d1f9      	bne.n	3b0d5e <_ZN8RenderFX15DepthSearchDataD1Ev+0x4e>
  3b0d6a:	e7df      	b.n	3b0d2c <_ZN8RenderFX15DepthSearchDataD1Ev+0x1c>
