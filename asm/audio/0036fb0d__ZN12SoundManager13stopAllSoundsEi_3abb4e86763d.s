/* _ZN12SoundManager13stopAllSoundsEi
 * SoundManager::stopAllSounds(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66876
 * Address: 0x0036fb0d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66876
 * Status: analysis listing
 */

0036fb0c <_ZN12SoundManager13stopAllSoundsEi>:
  36fb0c:	b510      	push	{r4, lr}
  36fb0e:	4b1c      	ldr	r3, [pc, #112]	(36fb80 <_ZN12SoundManager13stopAllSoundsEi+0x74>)
  36fb10:	4a1c      	ldr	r2, [pc, #112]	(36fb84 <_ZN12SoundManager13stopAllSoundsEi+0x78>)
  36fb12:	1c04      	adds	r4, r0, #0
  36fb14:	447b      	add	r3, pc
  36fb16:	589b      	ldr	r3, [r3, r2]
  36fb18:	781b      	ldrb	r3, [r3, #0]
  36fb1a:	2b00      	cmp	r3, #0
  36fb1c:	d009      	beq.n	36fb32 <_ZN12SoundManager13stopAllSoundsEi+0x26>
  36fb1e:	2900      	cmp	r1, #0
  36fb20:	d008      	beq.n	36fb34 <_ZN12SoundManager13stopAllSoundsEi+0x28>
  36fb22:	2901      	cmp	r1, #1
  36fb24:	d001      	beq.n	36fb2a <_ZN12SoundManager13stopAllSoundsEi+0x1e>
  36fb26:	2902      	cmp	r1, #2
  36fb28:	d016      	beq.n	36fb58 <_ZN12SoundManager13stopAllSoundsEi+0x4c>
  36fb2a:	238f      	movs	r3, #143
  36fb2c:	009b      	lsls	r3, r3, #2
  36fb2e:	2201      	movs	r2, #1
  36fb30:	54e2      	strb	r2, [r4, r3]
  36fb32:	bd10      	pop	{r4, pc}
  36fb34:	f004 fb2c 	bl	374190 <nativeStopAllSounds>
  36fb38:	68a3      	ldr	r3, [r4, #8]
  36fb3a:	68e2      	ldr	r2, [r4, #12]
  36fb3c:	4293      	cmp	r3, r2
  36fb3e:	d0f4      	beq.n	36fb2a <_ZN12SoundManager13stopAllSoundsEi+0x1e>
  36fb40:	681b      	ldr	r3, [r3, #0]
  36fb42:	2200      	movs	r2, #0
  36fb44:	1c20      	adds	r0, r4, #0
  36fb46:	6819      	ldr	r1, [r3, #0]
  36fb48:	2300      	movs	r3, #0
  36fb4a:	f7ff fd81 	bl	36f650 <_ZN12SoundManager4stopEiif>
  36fb4e:	68a3      	ldr	r3, [r4, #8]
  36fb50:	68e2      	ldr	r2, [r4, #12]
  36fb52:	4293      	cmp	r3, r2
  36fb54:	d1f4      	bne.n	36fb40 <_ZN12SoundManager13stopAllSoundsEi+0x34>
  36fb56:	e7e8      	b.n	36fb2a <_ZN12SoundManager13stopAllSoundsEi+0x1e>
  36fb58:	6880      	ldr	r0, [r0, #8]
  36fb5a:	68e3      	ldr	r3, [r4, #12]
  36fb5c:	4298      	cmp	r0, r3
  36fb5e:	d0e4      	beq.n	36fb2a <_ZN12SoundManager13stopAllSoundsEi+0x1e>
  36fb60:	1d01      	adds	r1, r0, #4
  36fb62:	4299      	cmp	r1, r3
  36fb64:	d006      	beq.n	36fb74 <_ZN12SoundManager13stopAllSoundsEi+0x68>
  36fb66:	1a5a      	subs	r2, r3, r1
  36fb68:	2a00      	cmp	r2, #0
  36fb6a:	d003      	beq.n	36fb74 <_ZN12SoundManager13stopAllSoundsEi+0x68>
  36fb6c:	f70e ece4 	blx	27e538 <_stack+0x1fe538>
  36fb70:	68a0      	ldr	r0, [r4, #8]
  36fb72:	68e3      	ldr	r3, [r4, #12]
  36fb74:	3b04      	subs	r3, #4
  36fb76:	60e3      	str	r3, [r4, #12]
  36fb78:	4283      	cmp	r3, r0
  36fb7a:	d1f1      	bne.n	36fb60 <_ZN12SoundManager13stopAllSoundsEi+0x54>
  36fb7c:	e7d5      	b.n	36fb2a <_ZN12SoundManager13stopAllSoundsEi+0x1e>
  36fb7e:	46c0      	nop			(mov r8, r8)
  36fb80:	00304070 	.word	0x00304070
  36fb84:	00000a90 	.word	0x00000a90
