/* _ZN12EventManager7refreshEv
 * EventManager::refresh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62117
 * Address: 0x00370fa5  Size: 0x56
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62117
 * Status: analysis listing
 */

00370fa4 <_ZN12EventManager7refreshEv>:
  370fa4:	b570      	push	{r4, r5, r6, lr}
  370fa6:	6ac3      	ldr	r3, [r0, #44]
  370fa8:	1c06      	adds	r6, r0, #0
  370faa:	2b00      	cmp	r3, #0
  370fac:	dd00      	ble.n	370fb0 <_ZN12EventManager7refreshEv+0xc>
  370fae:	bd70      	pop	{r4, r5, r6, pc}
  370fb0:	6a44      	ldr	r4, [r0, #36]
  370fb2:	1c05      	adds	r5, r0, #0
  370fb4:	3524      	adds	r5, #36
  370fb6:	42a5      	cmp	r5, r4
  370fb8:	d00a      	beq.n	370fd0 <_ZN12EventManager7refreshEv+0x2c>
  370fba:	7c23      	ldrb	r3, [r4, #16]
  370fbc:	2b00      	cmp	r3, #0
  370fbe:	d015      	beq.n	370fec <_ZN12EventManager7refreshEv+0x48>
  370fc0:	68a1      	ldr	r1, [r4, #8]
  370fc2:	68e2      	ldr	r2, [r4, #12]
  370fc4:	1c30      	adds	r0, r6, #0
  370fc6:	f7ff ff29 	bl	370e1c <_ZN12EventManager7_attachEiP14IEventReceiver>
  370fca:	6824      	ldr	r4, [r4, #0]
  370fcc:	42a5      	cmp	r5, r4
  370fce:	d1f4      	bne.n	370fba <_ZN12EventManager7refreshEv+0x16>
  370fd0:	6a70      	ldr	r0, [r6, #36]
  370fd2:	4285      	cmp	r5, r0
  370fd4:	d101      	bne.n	370fda <_ZN12EventManager7refreshEv+0x36>
  370fd6:	e006      	b.n	370fe6 <_ZN12EventManager7refreshEv+0x42>
  370fd8:	1c20      	adds	r0, r4, #0
  370fda:	6804      	ldr	r4, [r0, #0]
  370fdc:	2100      	movs	r1, #0
  370fde:	f710 f9eb 	bl	2813b8 <_Z10CustomFreePvi>
  370fe2:	42a5      	cmp	r5, r4
  370fe4:	d1f8      	bne.n	370fd8 <_ZN12EventManager7refreshEv+0x34>
  370fe6:	6275      	str	r5, [r6, #36]
  370fe8:	62b5      	str	r5, [r6, #40]
  370fea:	e7e0      	b.n	370fae <_ZN12EventManager7refreshEv+0xa>
  370fec:	68a1      	ldr	r1, [r4, #8]
  370fee:	68e2      	ldr	r2, [r4, #12]
  370ff0:	1c30      	adds	r0, r6, #0
  370ff2:	f7ff ff7d 	bl	370ef0 <_ZN12EventManager7_detachEiP14IEventReceiver>
  370ff6:	6824      	ldr	r4, [r4, #0]
  370ff8:	e7e8      	b.n	370fcc <_ZN12EventManager7refreshEv+0x28>
