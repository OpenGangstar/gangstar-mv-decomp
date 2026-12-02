/* _ZN22RadioStationController18selectRandomJingleEi
 * RadioStationController::selectRandomJingle(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67352
 * Address: 0x0036da91  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:RadioStationController
 * Source file candidate: RadioStationController.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67352
 * Status: analysis listing
 */

0036da90 <_ZN22RadioStationController18selectRandomJingleEi>:
  36da90:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36da92:	6943      	ldr	r3, [r0, #20]
  36da94:	008c      	lsls	r4, r1, #2
  36da96:	1c05      	adds	r5, r0, #0
  36da98:	5918      	ldr	r0, [r3, r4]
  36da9a:	68c3      	ldr	r3, [r0, #12]
  36da9c:	2b00      	cmp	r3, #0
  36da9e:	d116      	bne.n	36dace <_ZN22RadioStationController18selectRandomJingleEi+0x3e>
  36daa0:	69ab      	ldr	r3, [r5, #24]
  36daa2:	591a      	ldr	r2, [r3, r4]
  36daa4:	6811      	ldr	r1, [r2, #0]
  36daa6:	2900      	cmp	r1, #0
  36daa8:	dd10      	ble.n	36dacc <_ZN22RadioStationController18selectRandomJingleEi+0x3c>
  36daaa:	2300      	movs	r3, #0
  36daac:	e001      	b.n	36dab2 <_ZN22RadioStationController18selectRandomJingleEi+0x22>
  36daae:	6969      	ldr	r1, [r5, #20]
  36dab0:	5908      	ldr	r0, [r1, r4]
  36dab2:	6852      	ldr	r2, [r2, #4]
  36dab4:	0099      	lsls	r1, r3, #2
  36dab6:	6880      	ldr	r0, [r0, #8]
  36dab8:	5852      	ldr	r2, [r2, r1]
  36daba:	3301      	adds	r3, #1
  36dabc:	5042      	str	r2, [r0, r1]
  36dabe:	69aa      	ldr	r2, [r5, #24]
  36dac0:	5912      	ldr	r2, [r2, r4]
  36dac2:	6811      	ldr	r1, [r2, #0]
  36dac4:	428b      	cmp	r3, r1
  36dac6:	dbf2      	blt.n	36daae <_ZN22RadioStationController18selectRandomJingleEi+0x1e>
  36dac8:	696b      	ldr	r3, [r5, #20]
  36daca:	5918      	ldr	r0, [r3, r4]
  36dacc:	60c1      	str	r1, [r0, #12]
  36dace:	f135 fa35 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  36dad2:	696b      	ldr	r3, [r5, #20]
  36dad4:	591e      	ldr	r6, [r3, r4]
  36dad6:	68f7      	ldr	r7, [r6, #12]
  36dad8:	1c39      	adds	r1, r7, #0
  36dada:	f711 e92a 	blx	27ed30 <_stack+0x1fed30>
  36dade:	68b3      	ldr	r3, [r6, #8]
  36dae0:	008a      	lsls	r2, r1, #2
  36dae2:	3f01      	subs	r7, #1
  36dae4:	5898      	ldr	r0, [r3, r2]
  36dae6:	60f7      	str	r7, [r6, #12]
  36dae8:	696b      	ldr	r3, [r5, #20]
  36daea:	591b      	ldr	r3, [r3, r4]
  36daec:	68de      	ldr	r6, [r3, #12]
  36daee:	42b1      	cmp	r1, r6
  36daf0:	da0c      	bge.n	36db0c <_ZN22RadioStationController18selectRandomJingleEi+0x7c>
  36daf2:	1c4e      	adds	r6, r1, #1
  36daf4:	00b6      	lsls	r6, r6, #2
  36daf6:	689b      	ldr	r3, [r3, #8]
  36daf8:	3101      	adds	r1, #1
  36dafa:	599f      	ldr	r7, [r3, r6]
  36dafc:	3604      	adds	r6, #4
  36dafe:	509f      	str	r7, [r3, r2]
  36db00:	696b      	ldr	r3, [r5, #20]
  36db02:	3204      	adds	r2, #4
  36db04:	591b      	ldr	r3, [r3, r4]
  36db06:	68df      	ldr	r7, [r3, #12]
  36db08:	428f      	cmp	r7, r1
  36db0a:	dcf4      	bgt.n	36daf6 <_ZN22RadioStationController18selectRandomJingleEi+0x66>
  36db0c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
