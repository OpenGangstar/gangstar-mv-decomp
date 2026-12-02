/* _ZN12SoundManager6unInitEv
 * SoundManager::unInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51651
 * Address: 0x0036fb89  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51651
 * Status: analysis listing
 */

0036fb88 <_ZN12SoundManager6unInitEv>:
  36fb88:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36fb8a:	238c      	movs	r3, #140
  36fb8c:	009b      	lsls	r3, r3, #2
  36fb8e:	58c3      	ldr	r3, [r0, r3]
  36fb90:	1c04      	adds	r4, r0, #0
  36fb92:	079a      	lsls	r2, r3, #30
  36fb94:	d400      	bmi.n	36fb98 <_ZN12SoundManager6unInitEv+0x10>
  36fb96:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  36fb98:	2100      	movs	r1, #0
  36fb9a:	f7ff ffb7 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  36fb9e:	2395      	movs	r3, #149
  36fba0:	009b      	lsls	r3, r3, #2
  36fba2:	58e2      	ldr	r2, [r4, r3]
  36fba4:	2a00      	cmp	r2, #0
  36fba6:	dd13      	ble.n	36fbd0 <_ZN12SoundManager6unInitEv+0x48>
  36fba8:	2600      	movs	r6, #0
  36fbaa:	2700      	movs	r7, #0
  36fbac:	469c      	mov	ip, r3
  36fbae:	0135      	lsls	r5, r6, #4
  36fbb0:	2300      	movs	r3, #0
  36fbb2:	69e2      	ldr	r2, [r4, #28]
  36fbb4:	0099      	lsls	r1, r3, #2
  36fbb6:	1952      	adds	r2, r2, r5
  36fbb8:	5888      	ldr	r0, [r1, r2]
  36fbba:	2800      	cmp	r0, #0
  36fbbc:	d000      	beq.n	36fbc0 <_ZN12SoundManager6unInitEv+0x38>
  36fbbe:	508f      	str	r7, [r1, r2]
  36fbc0:	3301      	adds	r3, #1
  36fbc2:	2b04      	cmp	r3, #4
  36fbc4:	d1f5      	bne.n	36fbb2 <_ZN12SoundManager6unInitEv+0x2a>
  36fbc6:	4662      	mov	r2, ip
  36fbc8:	58a3      	ldr	r3, [r4, r2]
  36fbca:	3601      	adds	r6, #1
  36fbcc:	42b3      	cmp	r3, r6
  36fbce:	dcee      	bgt.n	36fbae <_ZN12SoundManager6unInitEv+0x26>
  36fbd0:	1c20      	adds	r0, r4, #0
  36fbd2:	f7fe fe8b 	bl	36e8ec <_ZN12SoundManager19_cleanupLowFpsMusicEv>
  36fbd6:	238c      	movs	r3, #140
  36fbd8:	009b      	lsls	r3, r3, #2
  36fbda:	58e2      	ldr	r2, [r4, r3]
  36fbdc:	2102      	movs	r1, #2
  36fbde:	438a      	bics	r2, r1
  36fbe0:	50e2      	str	r2, [r4, r3]
  36fbe2:	e7d8      	b.n	36fb96 <_ZN12SoundManager6unInitEv+0xe>
