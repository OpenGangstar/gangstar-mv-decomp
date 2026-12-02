/* _ZN7DayTime11stateChangeEv
 * DayTime::stateChange()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49643
 * Address: 0x0031fcd1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49643
 * Status: analysis listing
 */

0031fcd0 <_ZN7DayTime11stateChangeEv>:
  31fcd0:	b570      	push	{r4, r5, r6, lr}
  31fcd2:	1c05      	adds	r5, r0, #0
  31fcd4:	f76e ff04 	bl	28eae0 <_ZN9GS3DStuff9getSkyBoxEv>
  31fcd8:	1c04      	adds	r4, r0, #0
  31fcda:	f762 fb9f 	bl	28241c <_Z14GetVideoDriverv>
  31fcde:	6869      	ldr	r1, [r5, #4]
  31fce0:	1c20      	adds	r0, r4, #0
  31fce2:	3903      	subs	r1, #3
  31fce4:	424b      	negs	r3, r1
  31fce6:	4159      	adcs	r1, r3
  31fce8:	f7bf fd2c 	bl	2df744 <_ZN21CustomSkyBoxSceneNode13setNightStateEb>
  31fcec:	bd70      	pop	{r4, r5, r6, pc}
