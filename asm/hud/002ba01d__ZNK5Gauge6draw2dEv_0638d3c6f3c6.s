/* _ZNK5Gauge6draw2dEv
 * Gauge::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71514
 * Address: 0x002ba01d  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71514
 * Status: analysis listing
 */

002ba01c <_ZNK5Gauge6draw2dEv>:
  2ba01c:	b530      	push	{r4, r5, lr}
  2ba01e:	1c04      	adds	r4, r0, #0
  2ba020:	b083      	sub	sp, #12
  2ba022:	f000 fda1 	bl	2bab68 <_ZNK10HudElement6draw2dEv>
  2ba026:	1c20      	adds	r0, r4, #0
  2ba028:	f000 fcb0 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2ba02c:	2378      	movs	r3, #120
  2ba02e:	5ce2      	ldrb	r2, [r4, r3]
  2ba030:	2301      	movs	r3, #1
  2ba032:	4053      	eors	r3, r2
  2ba034:	061b      	lsls	r3, r3, #24
  2ba036:	2b00      	cmp	r3, #0
  2ba038:	d10e      	bne.n	2ba058 <_ZNK5Gauge6draw2dEv+0x3c>
  2ba03a:	238c      	movs	r3, #140
  2ba03c:	58e1      	ldr	r1, [r4, r3]
  2ba03e:	2900      	cmp	r1, #0
  2ba040:	db05      	blt.n	2ba04e <_ZNK5Gauge6draw2dEv+0x32>
  2ba042:	2300      	movs	r3, #0
  2ba044:	6ae0      	ldr	r0, [r4, #44]
  2ba046:	2200      	movs	r2, #0
  2ba048:	9300      	str	r3, [sp, #0]
  2ba04a:	f0aa fbbb 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba04e:	1c20      	adds	r0, r4, #0
  2ba050:	f000 fc5a 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2ba054:	b003      	add	sp, #12
  2ba056:	bd30      	pop	{r4, r5, pc}
  2ba058:	6ae3      	ldr	r3, [r4, #44]
  2ba05a:	6e60      	ldr	r0, [r4, #100]
  2ba05c:	6ea1      	ldr	r1, [r4, #104]
  2ba05e:	6ee2      	ldr	r2, [r4, #108]
  2ba060:	6e25      	ldr	r5, [r4, #96]
  2ba062:	6298      	str	r0, [r3, #40]
  2ba064:	631a      	str	r2, [r3, #48]
  2ba066:	625d      	str	r5, [r3, #36]
  2ba068:	62d9      	str	r1, [r3, #44]
  2ba06a:	2388      	movs	r3, #136
  2ba06c:	2500      	movs	r5, #0
  2ba06e:	58e1      	ldr	r1, [r4, r3]
  2ba070:	2200      	movs	r2, #0
  2ba072:	2300      	movs	r3, #0
  2ba074:	6ae0      	ldr	r0, [r4, #44]
  2ba076:	9500      	str	r5, [sp, #0]
  2ba078:	f0aa fba4 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2ba07c:	6ae3      	ldr	r3, [r4, #44]
  2ba07e:	2201      	movs	r2, #1
  2ba080:	4252      	negs	r2, r2
  2ba082:	625d      	str	r5, [r3, #36]
  2ba084:	629d      	str	r5, [r3, #40]
  2ba086:	62da      	str	r2, [r3, #44]
  2ba088:	631a      	str	r2, [r3, #48]
  2ba08a:	e7d6      	b.n	2ba03a <_ZNK5Gauge6draw2dEv+0x1e>
