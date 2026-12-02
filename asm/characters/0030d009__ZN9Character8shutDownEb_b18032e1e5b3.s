/* _ZN9Character8shutDownEb
 * Character::shutDown(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63524
 * Address: 0x0030d009  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63524
 * Status: analysis listing
 */

0030d008 <_ZN9Character8shutDownEb>:
  30d008:	b570      	push	{r4, r5, r6, lr}
  30d00a:	4b0f      	ldr	r3, [pc, #60]	(30d048 <_ZN9Character8shutDownEb+0x40>)
  30d00c:	1c04      	adds	r4, r0, #0
  30d00e:	447b      	add	r3, pc
  30d010:	1e0d      	subs	r5, r1, #0
  30d012:	d110      	bne.n	30d036 <_ZN9Character8shutDownEb+0x2e>
  30d014:	239d      	movs	r3, #157
  30d016:	00db      	lsls	r3, r3, #3
  30d018:	58c6      	ldr	r6, [r0, r3]
  30d01a:	f7bc f809 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  30d01e:	4b0b      	ldr	r3, [pc, #44]	(30d04c <_ZN9Character8shutDownEb+0x44>)
  30d020:	58e1      	ldr	r1, [r4, r3]
  30d022:	f7bc f80f 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  30d026:	1c01      	adds	r1, r0, #0
  30d028:	1c30      	adds	r0, r6, #0
  30d02a:	f7bb f89f 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  30d02e:	2394      	movs	r3, #148
  30d030:	00db      	lsls	r3, r3, #3
  30d032:	54e5      	strb	r5, [r4, r3]
  30d034:	bd70      	pop	{r4, r5, r6, pc}
  30d036:	229d      	movs	r2, #157
  30d038:	00d2      	lsls	r2, r2, #3
  30d03a:	5880      	ldr	r0, [r0, r2]
  30d03c:	4a04      	ldr	r2, [pc, #16]	(30d050 <_ZN9Character8shutDownEb+0x48>)
  30d03e:	589b      	ldr	r3, [r3, r2]
  30d040:	6819      	ldr	r1, [r3, #0]
  30d042:	f7bb f893 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  30d046:	e7f2      	b.n	30d02e <_ZN9Character8shutDownEb+0x26>
  30d048:	00366b76 	.word	0x00366b76
  30d04c:	000004ec 	.word	0x000004ec
  30d050:	00000510 	.word	0x00000510
