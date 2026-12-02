/* _ZN7EnvZone18SwitchAmbientSoundEb
 * EnvZone::SwitchAmbientSound(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68884
 * Address: 0x0032109d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZone
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68884
 * Status: analysis listing
 */

0032109c <_ZN7EnvZone18SwitchAmbientSoundEb>:
  32109c:	b570      	push	{r4, r5, r6, lr}
  32109e:	4b09      	ldr	r3, [pc, #36]	(3210c4 <_ZN7EnvZone18SwitchAmbientSoundEb+0x28>)
  3210a0:	6d41      	ldr	r1, [r0, #84]
  3210a2:	6d02      	ldr	r2, [r0, #80]
  3210a4:	447b      	add	r3, pc
  3210a6:	1c04      	adds	r4, r0, #0
  3210a8:	4291      	cmp	r1, r2
  3210aa:	d009      	beq.n	3210c0 <_ZN7EnvZone18SwitchAmbientSoundEb+0x24>
  3210ac:	4a06      	ldr	r2, [pc, #24]	(3210c8 <_ZN7EnvZone18SwitchAmbientSoundEb+0x2c>)
  3210ae:	589d      	ldr	r5, [r3, r2]
  3210b0:	6829      	ldr	r1, [r5, #0]
  3210b2:	f7ff ff4b 	bl	320f4c <_ZN7EnvZone10DeactivateEi>
  3210b6:	6829      	ldr	r1, [r5, #0]
  3210b8:	1c20      	adds	r0, r4, #0
  3210ba:	2201      	movs	r2, #1
  3210bc:	f7ff ff72 	bl	320fa4 <_ZN7EnvZone8ActivateEib>
  3210c0:	bd70      	pop	{r4, r5, r6, pc}
  3210c2:	46c0      	nop			(mov r8, r8)
  3210c4:	00352ae0 	.word	0x00352ae0
  3210c8:	00000da0 	.word	0x00000da0
