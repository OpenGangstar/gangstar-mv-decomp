/* _ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_
 * Menus::InfoStatistics::OnFSCommand(char const*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47060
 * Address: 0x00358f11  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47060
 * Status: analysis listing
 */

00358f10 <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_>:
  358f10:	b570      	push	{r4, r5, r6, lr}
  358f12:	4b14      	ldr	r3, [pc, #80]	(358f64 <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x54>)
  358f14:	4a14      	ldr	r2, [pc, #80]	(358f68 <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x58>)
  358f16:	1c04      	adds	r4, r0, #0
  358f18:	447b      	add	r3, pc
  358f1a:	189b      	adds	r3, r3, r2
  358f1c:	1c08      	adds	r0, r1, #0
  358f1e:	1c19      	adds	r1, r3, #0
  358f20:	f725 ec9c 	blx	27e85c <_stack+0x1fe85c>
  358f24:	2800      	cmp	r0, #0
  358f26:	d000      	beq.n	358f2a <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x1a>
  358f28:	bd70      	pop	{r4, r5, r6, pc}
  358f2a:	f7fc ffd7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358f2e:	23f6      	movs	r3, #246
  358f30:	005b      	lsls	r3, r3, #1
  358f32:	58c2      	ldr	r2, [r0, r3]
  358f34:	2300      	movs	r3, #0
  358f36:	2a0c      	cmp	r2, #12
  358f38:	dc07      	bgt.n	358f4a <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x3a>
  358f3a:	2571      	movs	r5, #113
  358f3c:	1c18      	adds	r0, r3, #0
  358f3e:	5d61      	ldrb	r1, [r4, r5]
  358f40:	f005 f976 	bl	35e230 <_ZN7Widgets10Statistics6UpdateEb>
  358f44:	2300      	movs	r3, #0
  358f46:	5563      	strb	r3, [r4, r5]
  358f48:	e7ee      	b.n	358f28 <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x18>
  358f4a:	23f4      	movs	r3, #244
  358f4c:	005b      	lsls	r3, r3, #1
  358f4e:	58c3      	ldr	r3, [r0, r3]
  358f50:	2571      	movs	r5, #113
  358f52:	5d61      	ldrb	r1, [r4, r5]
  358f54:	6b1b      	ldr	r3, [r3, #48]
  358f56:	1c18      	adds	r0, r3, #0
  358f58:	f005 f96a 	bl	35e230 <_ZN7Widgets10Statistics6UpdateEb>
  358f5c:	2300      	movs	r3, #0
  358f5e:	5563      	strb	r3, [r4, r5]
  358f60:	e7e2      	b.n	358f28 <_ZN5Menus14InfoStatistics11OnFSCommandEPKcS2_+0x18>
  358f62:	46c0      	nop			(mov r8, r8)
  358f64:	0031ac6c 	.word	0x0031ac6c
  358f68:	fff4fd78 	.word	0xfff4fd78
