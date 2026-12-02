/* _ZN6GSFade6draw2dEPK12StateMachine
 * GSFade::draw2d(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47054
 * Address: 0x0029978d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47054
 * Status: analysis listing
 */

0029978c <_ZN6GSFade6draw2dEPK12StateMachine>:
  29978c:	b500      	push	{lr}
  29978e:	6842      	ldr	r2, [r0, #4]
  299790:	b083      	sub	sp, #12
  299792:	1c03      	adds	r3, r0, #0
  299794:	2a01      	cmp	r2, #1
  299796:	d010      	beq.n	2997ba <_ZN6GSFade6draw2dEPK12StateMachine+0x2e>
  299798:	68c2      	ldr	r2, [r0, #12]
  29979a:	6899      	ldr	r1, [r3, #8]
  29979c:	0210      	lsls	r0, r2, #8
  29979e:	1a10      	subs	r0, r2, r0
  2997a0:	f7e5 e82c 	blx	27e7fc <_stack+0x1fe7fc>
  2997a4:	30ff      	adds	r0, #255
  2997a6:	2800      	cmp	r0, #0
  2997a8:	dd05      	ble.n	2997b6 <_ZN6GSFade6draw2dEPK12StateMachine+0x2a>
  2997aa:	f7e8 fe2d 	bl	282408 <_ZN11Application11GetInstanceEv>
  2997ae:	a901      	add	r1, sp, #4
  2997b0:	466a      	mov	r2, sp
  2997b2:	f7e9 ff8b 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2997b6:	b003      	add	sp, #12
  2997b8:	bd00      	pop	{pc}
  2997ba:	68c2      	ldr	r2, [r0, #12]
  2997bc:	6899      	ldr	r1, [r3, #8]
  2997be:	0210      	lsls	r0, r2, #8
  2997c0:	1a80      	subs	r0, r0, r2
  2997c2:	f7e5 e81c 	blx	27e7fc <_stack+0x1fe7fc>
  2997c6:	e7ee      	b.n	2997a6 <_ZN6GSFade6draw2dEPK12StateMachine+0x1a>
