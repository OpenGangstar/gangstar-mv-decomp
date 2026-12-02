/* _ZN6Script10addCommandEP14IScriptCommand
 * Script::addCommand(IScriptCommand*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55091
 * Address: 0x002e7a6d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55091
 * Status: analysis listing
 */

002e7a6c <_ZN6Script10addCommandEP14IScriptCommand>:
  2e7a6c:	b510      	push	{r4, lr}
  2e7a6e:	6843      	ldr	r3, [r0, #4]
  2e7a70:	6802      	ldr	r2, [r0, #0]
  2e7a72:	4293      	cmp	r3, r2
  2e7a74:	da04      	bge.n	2e7a80 <_ZN6Script10addCommandEP14IScriptCommand+0x14>
  2e7a76:	6902      	ldr	r2, [r0, #16]
  2e7a78:	009c      	lsls	r4, r3, #2
  2e7a7a:	3301      	adds	r3, #1
  2e7a7c:	50a1      	str	r1, [r4, r2]
  2e7a7e:	6043      	str	r3, [r0, #4]
  2e7a80:	bd10      	pop	{r4, pc}
