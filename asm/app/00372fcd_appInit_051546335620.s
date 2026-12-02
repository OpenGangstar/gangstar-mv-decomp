/* appInit
 * appInit
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51217
 * Address: 0x00372fcd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51217
 * Status: analysis listing
 */

00372fcc <appInit>:
  372fcc:	b510      	push	{r4, lr}
  372fce:	f7ff ffd5 	bl	372f7c <InitGL>
  372fd2:	f1a2 fbdb 	bl	51578c <_Z11Androidmainv>
  372fd6:	bd10      	pop	{r4, pc}
