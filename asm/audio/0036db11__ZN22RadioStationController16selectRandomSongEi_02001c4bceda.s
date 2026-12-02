/* _ZN22RadioStationController16selectRandomSongEi
 * RadioStationController::selectRandomSong(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57911
 * Address: 0x0036db11  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57911
 * Status: analysis listing
 */

0036db10 <_ZN22RadioStationController16selectRandomSongEi>:
  36db10:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36db12:	6943      	ldr	r3, [r0, #20]
  36db14:	008c      	lsls	r4, r1, #2
  36db16:	1c05      	adds	r5, r0, #0
  36db18:	5918      	ldr	r0, [r3, r4]
  36db1a:	6843      	ldr	r3, [r0, #4]
  36db1c:	2b00      	cmp	r3, #0
  36db1e:	d116      	bne.n	36db4e <_ZN22RadioStationController16selectRandomSongEi+0x3e>
  36db20:	69ab      	ldr	r3, [r5, #24]
  36db22:	591a      	ldr	r2, [r3, r4]
  36db24:	6891      	ldr	r1, [r2, #8]
  36db26:	2900      	cmp	r1, #0
  36db28:	dd10      	ble.n	36db4c <_ZN22RadioStationController16selectRandomSongEi+0x3c>
  36db2a:	2300      	movs	r3, #0
  36db2c:	e001      	b.n	36db32 <_ZN22RadioStationController16selectRandomSongEi+0x22>
  36db2e:	6969      	ldr	r1, [r5, #20]
  36db30:	5908      	ldr	r0, [r1, r4]
  36db32:	68d2      	ldr	r2, [r2, #12]
  36db34:	0099      	lsls	r1, r3, #2
  36db36:	6800      	ldr	r0, [r0, #0]
  36db38:	5852      	ldr	r2, [r2, r1]
  36db3a:	3301      	adds	r3, #1
  36db3c:	5042      	str	r2, [r0, r1]
  36db3e:	69aa      	ldr	r2, [r5, #24]
  36db40:	5912      	ldr	r2, [r2, r4]
  36db42:	6891      	ldr	r1, [r2, #8]
  36db44:	428b      	cmp	r3, r1
  36db46:	dbf2      	blt.n	36db2e <_ZN22RadioStationController16selectRandomSongEi+0x1e>
  36db48:	696b      	ldr	r3, [r5, #20]
  36db4a:	5918      	ldr	r0, [r3, r4]
  36db4c:	6041      	str	r1, [r0, #4]
  36db4e:	f135 f9f5 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  36db52:	696b      	ldr	r3, [r5, #20]
  36db54:	591e      	ldr	r6, [r3, r4]
  36db56:	6877      	ldr	r7, [r6, #4]
  36db58:	1c39      	adds	r1, r7, #0
  36db5a:	f711 e8ea 	blx	27ed30 <_stack+0x1fed30>
  36db5e:	6833      	ldr	r3, [r6, #0]
  36db60:	008a      	lsls	r2, r1, #2
  36db62:	3f01      	subs	r7, #1
  36db64:	5898      	ldr	r0, [r3, r2]
  36db66:	6077      	str	r7, [r6, #4]
  36db68:	696b      	ldr	r3, [r5, #20]
  36db6a:	591b      	ldr	r3, [r3, r4]
  36db6c:	685e      	ldr	r6, [r3, #4]
  36db6e:	42b1      	cmp	r1, r6
  36db70:	da0c      	bge.n	36db8c <_ZN22RadioStationController16selectRandomSongEi+0x7c>
  36db72:	1c4e      	adds	r6, r1, #1
  36db74:	00b6      	lsls	r6, r6, #2
  36db76:	681b      	ldr	r3, [r3, #0]
  36db78:	3101      	adds	r1, #1
  36db7a:	599f      	ldr	r7, [r3, r6]
  36db7c:	3604      	adds	r6, #4
  36db7e:	509f      	str	r7, [r3, r2]
  36db80:	696b      	ldr	r3, [r5, #20]
  36db82:	3204      	adds	r2, #4
  36db84:	591b      	ldr	r3, [r3, r4]
  36db86:	685f      	ldr	r7, [r3, #4]
  36db88:	428f      	cmp	r7, r1
  36db8a:	dcf4      	bgt.n	36db76 <_ZN22RadioStationController16selectRandomSongEi+0x66>
  36db8c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
