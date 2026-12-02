/* _ZN12EventManager7_attachEiP14IEventReceiver
 * EventManager::_attach(int, IEventReceiver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52629
 * Address: 0x00370e1d  Size: 0x8e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52629
 * Status: analysis listing
 */

00370e1c <_ZN12EventManager7_attachEiP14IEventReceiver>:
  370e1c:	b570      	push	{r4, r5, r6, lr}
  370e1e:	b082      	sub	sp, #8
  370e20:	9101      	str	r1, [sp, #4]
  370e22:	6884      	ldr	r4, [r0, #8]
  370e24:	1c16      	adds	r6, r2, #0
  370e26:	1d05      	adds	r5, r0, #4
  370e28:	2c00      	cmp	r4, #0
  370e2a:	d02a      	beq.n	370e82 <_ZN12EventManager7_attachEiP14IEventReceiver+0x66>
  370e2c:	1c2a      	adds	r2, r5, #0
  370e2e:	e004      	b.n	370e3a <_ZN12EventManager7_attachEiP14IEventReceiver+0x1e>
  370e30:	68a3      	ldr	r3, [r4, #8]
  370e32:	2b00      	cmp	r3, #0
  370e34:	d008      	beq.n	370e48 <_ZN12EventManager7_attachEiP14IEventReceiver+0x2c>
  370e36:	1c22      	adds	r2, r4, #0
  370e38:	1c1c      	adds	r4, r3, #0
  370e3a:	6923      	ldr	r3, [r4, #16]
  370e3c:	428b      	cmp	r3, r1
  370e3e:	daf7      	bge.n	370e30 <_ZN12EventManager7_attachEiP14IEventReceiver+0x14>
  370e40:	68e3      	ldr	r3, [r4, #12]
  370e42:	1c14      	adds	r4, r2, #0
  370e44:	2b00      	cmp	r3, #0
  370e46:	d1f6      	bne.n	370e36 <_ZN12EventManager7_attachEiP14IEventReceiver+0x1a>
  370e48:	42a5      	cmp	r5, r4
  370e4a:	d002      	beq.n	370e52 <_ZN12EventManager7_attachEiP14IEventReceiver+0x36>
  370e4c:	6923      	ldr	r3, [r4, #16]
  370e4e:	428b      	cmp	r3, r1
  370e50:	dc17      	bgt.n	370e82 <_ZN12EventManager7_attachEiP14IEventReceiver+0x66>
  370e52:	42a5      	cmp	r5, r4
  370e54:	d019      	beq.n	370e8a <_ZN12EventManager7_attachEiP14IEventReceiver+0x6e>
  370e56:	1c22      	adds	r2, r4, #0
  370e58:	6965      	ldr	r5, [r4, #20]
  370e5a:	3214      	adds	r2, #20
  370e5c:	e003      	b.n	370e66 <_ZN12EventManager7_attachEiP14IEventReceiver+0x4a>
  370e5e:	68ab      	ldr	r3, [r5, #8]
  370e60:	42b3      	cmp	r3, r6
  370e62:	d010      	beq.n	370e86 <_ZN12EventManager7_attachEiP14IEventReceiver+0x6a>
  370e64:	682d      	ldr	r5, [r5, #0]
  370e66:	4295      	cmp	r5, r2
  370e68:	d1f9      	bne.n	370e5e <_ZN12EventManager7_attachEiP14IEventReceiver+0x42>
  370e6a:	200c      	movs	r0, #12
  370e6c:	f710 fc1c 	bl	2816a8 <_Z11CustomAllocj>
  370e70:	6086      	str	r6, [r0, #8]
  370e72:	69a3      	ldr	r3, [r4, #24]
  370e74:	6005      	str	r5, [r0, #0]
  370e76:	6043      	str	r3, [r0, #4]
  370e78:	6018      	str	r0, [r3, #0]
  370e7a:	61a0      	str	r0, [r4, #24]
  370e7c:	2001      	movs	r0, #1
  370e7e:	b002      	add	sp, #8
  370e80:	bd70      	pop	{r4, r5, r6, pc}
  370e82:	1c2c      	adds	r4, r5, #0
  370e84:	e7e5      	b.n	370e52 <_ZN12EventManager7_attachEiP14IEventReceiver+0x36>
  370e86:	2000      	movs	r0, #0
  370e88:	e7f9      	b.n	370e7e <_ZN12EventManager7_attachEiP14IEventReceiver+0x62>
  370e8a:	a901      	add	r1, sp, #4
  370e8c:	1c28      	adds	r0, r5, #0
  370e8e:	f7ff ff75 	bl	370d7c <_ZNSt3mapIiSt4listIP14IEventReceiver13GameAllocatorIS2_EESt4lessIiESaISt4pairIKiS5_EEEixIiEERS5_RKT_>
  370e92:	1c04      	adds	r4, r0, #0
  370e94:	200c      	movs	r0, #12
  370e96:	f710 fc07 	bl	2816a8 <_Z11CustomAllocj>
  370e9a:	6086      	str	r6, [r0, #8]
  370e9c:	6863      	ldr	r3, [r4, #4]
  370e9e:	6004      	str	r4, [r0, #0]
  370ea0:	6043      	str	r3, [r0, #4]
  370ea2:	6018      	str	r0, [r3, #0]
  370ea4:	6060      	str	r0, [r4, #4]
  370ea6:	2001      	movs	r0, #1
  370ea8:	e7e9      	b.n	370e7e <_ZN12EventManager7_attachEiP14IEventReceiver+0x62>
