/* _ZN6Script10playScriptEi
 * Script::playScript(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61495
 * Address: 0x002e7d11  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61495
 * Status: analysis listing
 */

002e7d10 <_ZN6Script10playScriptEi>:
  2e7d10:	b570      	push	{r4, r5, r6, lr}
  2e7d12:	1c05      	adds	r5, r0, #0
  2e7d14:	1c0c      	adds	r4, r1, #0
  2e7d16:	f021 f837 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e7d1a:	68ea      	ldr	r2, [r5, #12]
  2e7d1c:	1c21      	adds	r1, r4, #0
  2e7d1e:	f01f f801 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e7d22:	2401      	movs	r4, #1
  2e7d24:	1c06      	adds	r6, r0, #0
  2e7d26:	1c29      	adds	r1, r5, #0
  2e7d28:	4264      	negs	r4, r4
  2e7d2a:	f7ff ff61 	bl	2e7bf0 <_ZN6Script9setParentEPS_>
  2e7d2e:	1c30      	adds	r0, r6, #0
  2e7d30:	1c22      	adds	r2, r4, #0
  2e7d32:	2102      	movs	r1, #2
  2e7d34:	f7ff fee4 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7d38:	1c28      	adds	r0, r5, #0
  2e7d3a:	2103      	movs	r1, #3
  2e7d3c:	1c22      	adds	r2, r4, #0
  2e7d3e:	f7ff fedf 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7d42:	bd70      	pop	{r4, r5, r6, pc}
