/* _ZN12EventManager5raiseERK6IEvent
 * EventManager::raise(IEvent const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56241
 * Address: 0x00370ffd  Size: 0x6e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56241
 * Status: analysis listing
 */

00370ffc <_ZN12EventManager5raiseERK6IEvent>:
  370ffc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  370ffe:	1c05      	adds	r5, r0, #0
  371000:	1c0e      	adds	r6, r1, #0
  371002:	f7ff ffcf 	bl	370fa4 <_ZN12EventManager7refreshEv>
  371006:	6aeb      	ldr	r3, [r5, #44]
  371008:	1c30      	adds	r0, r6, #0
  37100a:	3301      	adds	r3, #1
  37100c:	62eb      	str	r3, [r5, #44]
  37100e:	6833      	ldr	r3, [r6, #0]
  371010:	689b      	ldr	r3, [r3, #8]
  371012:	4798      	blx	r3
  371014:	68af      	ldr	r7, [r5, #8]
  371016:	1d29      	adds	r1, r5, #4
  371018:	2f00      	cmp	r7, #0
  37101a:	d024      	beq.n	371066 <_ZN12EventManager5raiseERK6IEvent+0x6a>
  37101c:	1c0a      	adds	r2, r1, #0
  37101e:	e004      	b.n	37102a <_ZN12EventManager5raiseERK6IEvent+0x2e>
  371020:	68bb      	ldr	r3, [r7, #8]
  371022:	2b00      	cmp	r3, #0
  371024:	d008      	beq.n	371038 <_ZN12EventManager5raiseERK6IEvent+0x3c>
  371026:	1c3a      	adds	r2, r7, #0
  371028:	1c1f      	adds	r7, r3, #0
  37102a:	693b      	ldr	r3, [r7, #16]
  37102c:	4298      	cmp	r0, r3
  37102e:	ddf7      	ble.n	371020 <_ZN12EventManager5raiseERK6IEvent+0x24>
  371030:	68fb      	ldr	r3, [r7, #12]
  371032:	1c17      	adds	r7, r2, #0
  371034:	2b00      	cmp	r3, #0
  371036:	d1f6      	bne.n	371026 <_ZN12EventManager5raiseERK6IEvent+0x2a>
  371038:	42b9      	cmp	r1, r7
  37103a:	d002      	beq.n	371042 <_ZN12EventManager5raiseERK6IEvent+0x46>
  37103c:	693b      	ldr	r3, [r7, #16]
  37103e:	4298      	cmp	r0, r3
  371040:	db11      	blt.n	371066 <_ZN12EventManager5raiseERK6IEvent+0x6a>
  371042:	42b9      	cmp	r1, r7
  371044:	d00b      	beq.n	37105e <_ZN12EventManager5raiseERK6IEvent+0x62>
  371046:	697c      	ldr	r4, [r7, #20]
  371048:	3714      	adds	r7, #20
  37104a:	e006      	b.n	37105a <_ZN12EventManager5raiseERK6IEvent+0x5e>
  37104c:	68a0      	ldr	r0, [r4, #8]
  37104e:	1c31      	adds	r1, r6, #0
  371050:	1c2a      	adds	r2, r5, #0
  371052:	6803      	ldr	r3, [r0, #0]
  371054:	689b      	ldr	r3, [r3, #8]
  371056:	4798      	blx	r3
  371058:	6824      	ldr	r4, [r4, #0]
  37105a:	42a7      	cmp	r7, r4
  37105c:	d1f6      	bne.n	37104c <_ZN12EventManager5raiseERK6IEvent+0x50>
  37105e:	6aeb      	ldr	r3, [r5, #44]
  371060:	3b01      	subs	r3, #1
  371062:	62eb      	str	r3, [r5, #44]
  371064:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  371066:	1c0f      	adds	r7, r1, #0
  371068:	e7eb      	b.n	371042 <_ZN12EventManager5raiseERK6IEvent+0x46>
