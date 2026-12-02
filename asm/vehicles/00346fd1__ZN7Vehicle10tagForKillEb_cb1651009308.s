/* _ZN7Vehicle10tagForKillEb
 * Vehicle::tagForKill(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66865
 * Address: 0x00346fd1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66865
 * Status: analysis listing
 */

00346fd0 <_ZN7Vehicle10tagForKillEb>:
  346fd0:	b510      	push	{r4, lr}
  346fd2:	1c04      	adds	r4, r0, #0
  346fd4:	2900      	cmp	r1, #0
  346fd6:	d10f      	bne.n	346ff8 <_ZN7Vehicle10tagForKillEb+0x28>
  346fd8:	23c0      	movs	r3, #192
  346fda:	005b      	lsls	r3, r3, #1
  346fdc:	58c1      	ldr	r1, [r0, r3]
  346fde:	4a10      	ldr	r2, [pc, #64]	(347020 <_ZN7Vehicle10tagForKillEb+0x50>)
  346fe0:	400a      	ands	r2, r1
  346fe2:	2101      	movs	r1, #1
  346fe4:	50c2      	str	r2, [r0, r3]
  346fe6:	4249      	negs	r1, r1
  346fe8:	f75a fe72 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  346fec:	1c20      	adds	r0, r4, #0
  346fee:	2100      	movs	r1, #0
  346ff0:	2201      	movs	r2, #1
  346ff2:	f76f fca3 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  346ff6:	bd10      	pop	{r4, pc}
  346ff8:	23c0      	movs	r3, #192
  346ffa:	005b      	lsls	r3, r3, #1
  346ffc:	58c1      	ldr	r1, [r0, r3]
  346ffe:	2280      	movs	r2, #128
  347000:	0492      	lsls	r2, r2, #18
  347002:	430a      	orrs	r2, r1
  347004:	50c2      	str	r2, [r0, r3]
  347006:	8882      	ldrh	r2, [r0, #4]
  347008:	2304      	movs	r3, #4
  34700a:	2100      	movs	r1, #0
  34700c:	4313      	orrs	r3, r2
  34700e:	8083      	strh	r3, [r0, #4]
  347010:	f75a fe5e 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  347014:	1c20      	adds	r0, r4, #0
  347016:	2101      	movs	r1, #1
  347018:	2201      	movs	r2, #1
  34701a:	f76f fc8f 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  34701e:	e7ea      	b.n	346ff6 <_ZN7Vehicle10tagForKillEb+0x26>
  347020:	fdffffff 	.word	0xfdffffff
