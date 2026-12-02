/* _ZN7Vehicle13onCameraEnterEv
 * Vehicle::onCameraEnter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62831
 * Address: 0x0034bf75  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62831
 * Status: analysis listing
 */

0034bf74 <_ZN7Vehicle13onCameraEnterEv>:
  34bf74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34bf76:	4c18      	ldr	r4, [pc, #96]	(34bfd8 <_ZN7Vehicle13onCameraEnterEv+0x64>)
  34bf78:	4b18      	ldr	r3, [pc, #96]	(34bfdc <_ZN7Vehicle13onCameraEnterEv+0x68>)
  34bf7a:	1c06      	adds	r6, r0, #0
  34bf7c:	447c      	add	r4, pc
  34bf7e:	58e3      	ldr	r3, [r4, r3]
  34bf80:	781b      	ldrb	r3, [r3, #0]
  34bf82:	2b00      	cmp	r3, #0
  34bf84:	d01b      	beq.n	34bfbe <_ZN7Vehicle13onCameraEnterEv+0x4a>
  34bf86:	25c0      	movs	r5, #192
  34bf88:	006d      	lsls	r5, r5, #1
  34bf8a:	5943      	ldr	r3, [r0, r5]
  34bf8c:	2780      	movs	r7, #128
  34bf8e:	047f      	lsls	r7, r7, #17
  34bf90:	421f      	tst	r7, r3
  34bf92:	d015      	beq.n	34bfc0 <_ZN7Vehicle13onCameraEnterEv+0x4c>
  34bf94:	f739 f802 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34bf98:	23c8      	movs	r3, #200
  34bf9a:	58f1      	ldr	r1, [r6, r3]
  34bf9c:	f023 f826 	bl	36efec <_ZN12SoundManager9playRadioEi>
  34bfa0:	4b0f      	ldr	r3, [pc, #60]	(34bfe0 <_ZN7Vehicle13onCameraEnterEv+0x6c>)
  34bfa2:	58e3      	ldr	r3, [r4, r3]
  34bfa4:	681c      	ldr	r4, [r3, #0]
  34bfa6:	1c20      	adds	r0, r4, #0
  34bfa8:	f769 fba4 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  34bfac:	f7bc feec 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  34bfb0:	f7ba fed2 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  34bfb4:	2800      	cmp	r0, #0
  34bfb6:	d102      	bne.n	34bfbe <_ZN7Vehicle13onCameraEnterEv+0x4a>
  34bfb8:	1c20      	adds	r0, r4, #0
  34bfba:	f769 fb87 	bl	2b56cc <_ZN11CHudManager4showEv>
  34bfbe:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34bfc0:	f738 ffec 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34bfc4:	2390      	movs	r3, #144
  34bfc6:	005b      	lsls	r3, r3, #1
  34bfc8:	58f1      	ldr	r1, [r6, r3]
  34bfca:	f023 f80f 	bl	36efec <_ZN12SoundManager9playRadioEi>
  34bfce:	5973      	ldr	r3, [r6, r5]
  34bfd0:	431f      	orrs	r7, r3
  34bfd2:	5177      	str	r7, [r6, r5]
  34bfd4:	e7e4      	b.n	34bfa0 <_ZN7Vehicle13onCameraEnterEv+0x2c>
  34bfd6:	46c0      	nop			(mov r8, r8)
  34bfd8:	00327c08 	.word	0x00327c08
  34bfdc:	000004dc 	.word	0x000004dc
  34bfe0:	000034a4 	.word	0x000034a4
