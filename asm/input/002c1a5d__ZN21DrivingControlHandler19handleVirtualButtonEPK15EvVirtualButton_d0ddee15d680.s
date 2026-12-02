/* _ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleVirtualButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70853
 * Address: 0x002c1a5d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70853
 * Status: analysis listing
 */

002c1a5c <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton>:
  2c1a5c:	b510      	push	{r4, lr}
  2c1a5e:	4b21      	ldr	r3, [pc, #132]	(2c1ae4 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x88>)
  2c1a60:	68ca      	ldr	r2, [r1, #12]
  2c1a62:	447b      	add	r3, pc
  2c1a64:	2a10      	cmp	r2, #16
  2c1a66:	d80a      	bhi.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1a68:	4c1f      	ldr	r4, [pc, #124]	(2c1ae8 <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x8c>)
  2c1a6a:	0092      	lsls	r2, r2, #2
  2c1a6c:	191c      	adds	r4, r3, r4
  2c1a6e:	58a2      	ldr	r2, [r4, r2]
  2c1a70:	1914      	adds	r4, r2, r4
  2c1a72:	46a7      	mov	pc, r4
  2c1a74:	688b      	ldr	r3, [r1, #8]
  2c1a76:	2b02      	cmp	r3, #2
  2c1a78:	d101      	bne.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1a7a:	f022 fdf7 	bl	2e466c <_ZN18SideMissionManager5startEv>
  2c1a7e:	bd10      	pop	{r4, pc}
  2c1a80:	f7ff febc 	bl	2c17fc <_ZN21DrivingControlHandler20handleMiniSaveButtonEPK15EvVirtualButton>
  2c1a84:	e7fb      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1a86:	f7ff ff9b 	bl	2c19c0 <_ZN21DrivingControlHandler18handleAttackButtonEPK15EvVirtualButton>
  2c1a8a:	e7f8      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1a8c:	f7ff ff20 	bl	2c18d0 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>
  2c1a90:	e7f5      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1a92:	4a16      	ldr	r2, [pc, #88]	(2c1aec <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x90>)
  2c1a94:	21fe      	movs	r1, #254
  2c1a96:	0589      	lsls	r1, r1, #22
  2c1a98:	589b      	ldr	r3, [r3, r2]
  2c1a9a:	681b      	ldr	r3, [r3, #0]
  2c1a9c:	685a      	ldr	r2, [r3, #4]
  2c1a9e:	1d18      	adds	r0, r3, #4
  2c1aa0:	23e0      	movs	r3, #224
  2c1aa2:	58d3      	ldr	r3, [r2, r3]
  2c1aa4:	4798      	blx	r3
  2c1aa6:	e7ea      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1aa8:	4a10      	ldr	r2, [pc, #64]	(2c1aec <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x90>)
  2c1aaa:	21fe      	movs	r1, #254
  2c1aac:	0589      	lsls	r1, r1, #22
  2c1aae:	589b      	ldr	r3, [r3, r2]
  2c1ab0:	681b      	ldr	r3, [r3, #0]
  2c1ab2:	685a      	ldr	r2, [r3, #4]
  2c1ab4:	1d18      	adds	r0, r3, #4
  2c1ab6:	23e4      	movs	r3, #228
  2c1ab8:	58d3      	ldr	r3, [r2, r3]
  2c1aba:	4798      	blx	r3
  2c1abc:	e7df      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1abe:	2201      	movs	r2, #1
  2c1ac0:	f7ff ff6c 	bl	2c199c <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c1ac4:	e7db      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1ac6:	2201      	movs	r2, #1
  2c1ac8:	4252      	negs	r2, r2
  2c1aca:	f7ff ff67 	bl	2c199c <_ZN21DrivingControlHandler24handleSwitchWeaponButtonEPK15EvVirtualButtoni>
  2c1ace:	e7d6      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1ad0:	f7ff fed6 	bl	2c1880 <_ZN21DrivingControlHandler19handleMiniMapButtonEPK15EvVirtualButton>
  2c1ad4:	e7d3      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1ad6:	f7ff fe9b 	bl	2c1810 <_ZN21DrivingControlHandler23handleRadioToggleButtonEPK15EvVirtualButton>
  2c1ada:	e7d0      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1adc:	f7ff fe52 	bl	2c1784 <_ZN21DrivingControlHandler17handleRadioButtonEPK15EvVirtualButton>
  2c1ae0:	e7cd      	b.n	2c1a7e <_ZN21DrivingControlHandler19handleVirtualButtonEPK15EvVirtualButton+0x22>
  2c1ae2:	46c0      	nop			(mov r8, r8)
  2c1ae4:	003b2122 	.word	0x003b2122
  2c1ae8:	fff4639c 	.word	0xfff4639c
  2c1aec:	00002844 	.word	0x00002844
