# Cto app context hook

**Session ID:** ses_e1079d415ffeSbPjzZd5K2TNHu
**Created:** 11/18/2026, 5:38:30 PM
**Updated:** 11/18/2026, 5:40:07 PM

---

## User

What hook do I use to read the cto app context?

---

## Assistant

_Thinking:_

The user is asking about a hook used to read "cto app context" in this codebase. Let me explore the codebase to find relevant context about CTO app context and hooks.

**Tool: grep**

**Input:**

```json
{
  "pattern": "cto.*(context|Context)",
  "caseSensitive": false
}
```

Found 85 matches
/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoAppHeader.jsx:
Line 23: import { useCtoAppContext } from "./CtoAppContext"

Line 46: // read cto app info from context

Line 47: const { ctoapp } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/useCtoBreakpointValue.js:
Line 3: import { useCtoAppContext } from "./CtoAppContext"

Line 4: import { useCtoBreakpoints } from "./CtoBreakpointContext"

Line 12: } = useCtoAppContext()

Line 20: "container width not defined, forgot to wrap in CtoAppContext?"

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar.jsx:
Line 2: \* Hook to interact with the sidebar in `CtoAppContext`.

Line 5: import { useCtoAppContext } from "../CtoAppContext"

Line 8: const { sidebarContext } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/sidebar-pinning/CtoAppSidebarItem.jsx:
Line 6: import CtoAppContext, { useCtoAppContext } from "../CtoAppContext"

Line 9: // read cto app context

Line 10: const oldContextValue = useCtoAppContext()

Line 12: // alter cto app context

Line 17: <CtoAppContext.Provider value={newContextValue}>

Line 19: </CtoAppContext.Provider>

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoBreakpointContext.jsx:
Line 13: const CtoBreakpointContext = createContext(null)

Line 14: CtoBreakpointContext.displayName = "CtoBreakpointContext"

Line 16: const useCtoBreakpoints = () => useContext(CtoBreakpointContext)

Line 42: <CtoBreakpointContext.Provider value={breakpoints}>

Line 45: </CtoBreakpointContext.Provider>

Line 49: export { CtoBreakpointContext, CtoBreakpointsProvider, useCtoBreakpoints }

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoAppLayout.jsx:
Line 20: import CtoAppContext from "./CtoAppContext"

Line 23: import CtoBreakpointsProvider from "./CtoBreakpointContext"

Line 72: /\*_ note: we're using the CtoAppContext and the useCtoBreakpointValue hook to be responsive on sidebar resize _/

Line 135: <CtoAppContext.Provider

Line 213: </CtoAppContext.Provider>

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoAppContext.js:
Line 5: const CtoAppContext = createContext(null)

Line 6: CtoAppContext.displayName = "CtoAppContext"

Line 8: const useCtoAppContext = () => useContext(CtoAppContext)

Line 10: export { CtoAppContext, useCtoAppContext }

Line 11: export default CtoAppContext

/home/heepm/Projects/cto/cryptool.org/common/hooks/wasm/useWasmWebTerm.js:
Line 87: //} = useCtoAppContext()

Line 91: // todo: make ctoappcontext available here ^^

/home/heepm/Projects/cto/cryptool.org/common/features/python-editor/PythonEditorForCtoApps.jsx:
Line 3: \* This only works inside of the CTO app context.

/home/heepm/Projects/cto/cryptool.org/common/features/cto-gui-template/SendToCtoAppDialog.jsx:
Line 37: import { useSendToCtoAppContext } from "./SendToCtoAppContext"

Line 97: const props = useSendToCtoAppContext()

Line 121: const rawProps = useSendToCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/docs/development/cto-app-creation/read-data-from-props-and-contexts.md:
Line 13: CTO app entry components can access the `ctoapp` object, the `lang`uage, and the `pageUrlInfo` object (whats in the the [`PageContext`](#PageContext)) through props:

Line 69: ### [`CtoAppContext`](../../../common/layouts/CtoAppLayout/CtoAppContext.js)

Line 71: The CTO app context provides data about the CTO app, like its config from [`ctoapps.json`](../../../common/data/ctoapps.json), and data about the CTO layout like sidebar info and split screen sizes.

Line 73: > You can access the following data: `{ ctoapp, sidebarContext, containerWidth, sidebarBoxWidth, splitSizes, openReadme }`

Line 81: It contains a hook `useCtoContext` for easy use:

Line 84: import { useCtoContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 87: const { ctoapp } = useCtoContext()

Line 99: > _Define a context file like [`OpenSSLContext.js`](../../../ctoapps/openssl/contexts/OpenSSLContext.js) and provide data to it via a Provider like in [`OpenSSLComponent.jsx`](../../../ctoapps/openssl/OpenSSLComponent.jsx#L235). Use your context's hook to access its data in sub-level components. We also recommend to read about [React contexts](https://reactjs.org/docs/context.html) before_

/home/heepm/Projects/cto/cryptool.org/common/features/cto-gui-template/SendToCtoAppContext.js:
Line 5: const SendToCtoAppContext = createContext(null)

Line 6: SendToCtoAppContext.displayName = "SendToCtoAppContext"

Line 8: const useSendToCtoAppContext = () => useContext(SendToCtoAppContext)

Line 10: export { SendToCtoAppContext, useSendToCtoAppContext }

Line 11: export default SendToCtoAppContext

/home/heepm/Projects/cto/cryptool.org/common/features/cto-gui-template/InputArrowOutput.jsx:
Line 12: import SendToCtoAppContext from "./SendToCtoAppContext"

Line 98: <SendToCtoAppContext.Provider value={sendToCtoAppValues || {}}>

Line 142: </SendToCtoAppContext.Provider>

/home/heepm/Projects/cto/cryptool.org/common/components/Link.jsx:
Line 12: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 79: const { openReadme } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/docs/development/cto-app-creation/transfer-values-to-other-cto-apps.md:
Line 5: There's [`SendToCtoAppDialog`](../../../common/features/cto-gui-template/SendToCtoAppDialog.jsx), which renders a "Transfer" button. When you click on it, a dialog opens. You can define which values are available in this dialog using [`SendToCtoAppContext`](../../../common/features/cto-gui-template/SendToCtoAppContext.js).

Line 35: If you don't use the CTO GUI template, you can use `SendToCtoAppContext` manually, to pass values to the Dialog.

Line 38: import SendToCtoAppContext from "common/features/cto-gui-template/SendToCtoAppContext"

Line 46: <SendToCtoAppContext.Provider value={sendToCtoAppValues}>

Line 48: </SendToCtoAppContext.Provider>

/home/heepm/Projects/cto/cryptool.org/common/components/InputOutputField.jsx:
Line 47: SendToCtoAppContext,

Line 48: useSendToCtoAppContext,

Line 49: } from "common/features/cto-gui-template/SendToCtoAppContext"

Line 169: // extend SendToCtoAppContext with textValue

Line 170: let sendToCtoAppValues = useSendToCtoAppContext()

Line 332: <SendToCtoAppContext.Provider value={sendToCtoAppValues}>

Line 344: </SendToCtoAppContext.Provider>

/home/heepm/Projects/cto/cryptool.org/docs/development/cto-app-creation/pin-into-cto-sidebar.md:
Line 5: It works by managing an array of pinned items (called `sidebarItems`) inside of the [`CtoAppContext`](../../../common/layouts/CtoAppLayout/CtoAppContext.js). Each item has an `id` and a `ref`. The `id` is just for identification. The `ref` will be used to [Portal](https://chakra-ui.com/docs/common/components/portal) the actual contents into the sidebar (outside of the CTO app component).

/home/heepm/Projects/cto/cryptool.org/docs/development/cto-app-creation/README.md:
Line 44: Access your CTO app config and page URL info via `props` or context.

/home/heepm/Projects/cto/cryptool.org/ctoapps/openssl/useOpenSSLTerm.jsx:
Line 15: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 100: } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/ctoapps/vigenere/VigenereComponent.jsx:
Line 30: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 109: const { setCtoApp } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/RSA2dPlot.jsx:
Line 5: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 268: const { containerWidth } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/ctoapps/homophonic-substitution-analyzer/components/SymbolGrid.jsx:
Line 26: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 84: } = useCtoAppContext()

Line 135: // provided by `useCtoAppContext`. Once the sidbar is hidden, this `appContainerWidth`

/home/heepm/Projects/cto/cryptool.org/ctoapps/homophonic-substitution-analyzer/components/dialogs/SolutionOutput.jsx:
Line 9: SendToCtoAppContext,

Line 10: useSendToCtoAppContext,

Line 11: } from "common/features/cto-gui-template/SendToCtoAppContext"

Line 51: let sendToCtoAppValues = useSendToCtoAppContext()

Line 60: <SendToCtoAppContext.Provider value={sendToCtoAppValues}>

Line 62: </SendToCtoAppContext.Provider>

**Tool: grep**

**Input:**

```json
{
  "pattern": "useCtoContext",
  "caseSensitive": false
}
```

Found 3 matches
/home/heepm/Projects/cto/cryptool.org/docs/development/cto-app-creation/read-data-from-props-and-contexts.md:
Line 81: It contains a hook `useCtoContext` for easy use:

Line 84: import { useCtoContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 87: const { ctoapp } = useCtoContext()

**Tool: grep**

**Input:**

```json
{
  "pattern": "cto.*hook|useCto",
  "caseSensitive": false
}
```

Found 100 matches
/home/heepm/Projects/cto/cryptool.org/eslint.config.mjs:
Line 44: useCtoAppSidebar: {

Line 76: // ctoapp hooks

/home/heepm/Projects/cto/cryptool.org/ctoapps/openssl/OpenSSLComponent.jsx:
Line 18: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 19: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 180: } = useCtoAppSidebar()

Line 297: const tabTriggerWidth = useCtoBreakpointValue({ base: "100%", sm: "" })

/home/heepm/Projects/cto/cryptool.org/ctoapps/openssl/useOpenSSLTerm.jsx:
Line 15: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 100: } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/pages/[lang]/cto/index.jsx:
Line 327: // TODO: useCtoSearch zu einer Hook machen, die <CtoSearch /> einbindet und zurück gibt

/home/heepm/Projects/cto/cryptool.org/ctoapps/openssl/components/RadioCardSelect.jsx:
Line 11: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 29: const gridCols = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/ctoapps/openssl/components/ColumnLayout.jsx:
Line 5: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 9: const columns = useCtoBreakpointValue({ base: 1, lg: 2 })

/home/heepm/Projects/cto/cryptool.org/ctoapps/ncid/NCIDComponent.jsx:
Line 14: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 149: const indicatorCircle = useCtoBreakpointValue({ base: false, sm: true })

/home/heepm/Projects/cto/cryptool.org/ctoapps/cert-verifier/ValidityComponent.jsx:
Line 24: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 25: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 182: const labelDirection = useCtoBreakpointValue({ base: "column", sm: "row" })

Line 183: const radioDirection = useCtoBreakpointValue({ base: "column", md: "row" })

Line 359: useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/ctoapps/ncid/components/ArchitectureSelect.jsx:
Line 7: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 54: placement: useCtoBreakpointValue({ base: "top", md: "right-end" }),

Line 58: const shortLabel = useCtoBreakpointValue({ base: true, sm: false })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/mode2d/tutorialSteps/16ZeroDivisorStep.jsx:
Line 13: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 102: const columns = useCtoBreakpointValue({ base: 1, lg: 2 })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/mode2d/tutorialSteps/08SquaresInsteadPointsStep.jsx:
Line 10: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 22: const mobile = useCtoBreakpointValue({ base: true, sm: false })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/mode2d/tutorialSteps/CoordinatePlotAnimation.jsx:
Line 14: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 117: const mobile = useCtoBreakpointValue({ base: true, sm: false })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/mode2d/tutorialSteps/01PartOne.jsx:
Line 10: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 22: const mobile = useCtoBreakpointValue({ base: true, sm: false })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/hooks/useTabSyncedSidebarItem.js:
Line 3: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 19: const { addToSidebar, isInSidebar, removeFromSidebar } = useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/LineAssignmentPlot.jsx:
Line 5: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 190: const rotatePlot = useCtoBreakpointValue({ base: true, md: false })

Line 193: const plotHeight = useCtoBreakpointValue({ base: 640, md: 400 })

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/VisualKeyGeneration.jsx:
Line 43: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 45: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 60: const mobileNumberInput = useCtoBreakpointValue({ base: true, md: false })

Line 173: const gridLayout = useCtoBreakpointValue({ base: "1fr", lg: "1fr 1fr 1fr" })

Line 177: const randomButtonFontSize = useCtoBreakpointValue({ base: "0.9em" })

Line 178: const randomButtonSize = useCtoBreakpointValue({

Line 184: const { sidebarCanBeVisible, sidebarItems, addToSidebar } = useCtoAppSidebar()

Line 186: const responsiveFieldsWidth = useCtoBreakpointValue({

Line 192: const responsiveFlexDirection = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/RSAParameters.jsx:
Line 31: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 540: const { sidebarCanBeVisible, portalToSidebar } = useCtoAppSidebar()

Line 591: const { sidebarCanBeVisible, isInSidebar, setCurrent } = useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/RSA2dPlot.jsx:
Line 5: import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext"

Line 268: const { containerWidth } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/ctoapps/rsa-visual/components/PinnableStats.jsx:
Line 6: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 45: useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/ctoapps/cryptobrief/CryptoBriefComponent.jsx:
Line 42: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 258: const titleDisplay = useCtoBreakpointValue({ base: "none", sm: "block" })

Line 259: const titleProperties = useCtoBreakpointValue({

Line 263: const titleWidth = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/ctoapps/cert-verifier/CertChooseComponent.jsx:
Line 8: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 59: const templateColumns = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/ctoapps/cryptobrief/LogConsole.jsx:
Line 8: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 35: useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/ctoapps/bitshift/components/SliderComponent.jsx:
Line 14: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 57: const variant = useCtoBreakpointValue({ base: "row", md: "column" })

/home/heepm/Projects/cto/cryptool.org/ctoapps/enigma/components/RotorComponent.jsx:
Line 23: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 148: const gridColumns = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/ctoapps/bitshift/components/KeyInputs.jsx:
Line 21: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 85: const variant = useCtoBreakpointValue({ base: "column", md: "row" })

/home/heepm/Projects/cto/cryptool.org/ctoapps/enigma/components/ReflectorComponent.jsx:
Line 14: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 113: const flexDirection = useCtoBreakpointValue({ base: "column", md: "row" })

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoAppMainBox.jsx:
Line 3: import useCtoBreakpointValue from "./useCtoBreakpointValue"

Line 6: const padding = useCtoBreakpointValue({

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoAppHeader.jsx:
Line 22: import useCtoAppSidebar from "./sidebar-pinning/useCtoAppSidebar"

Line 23: import { useCtoAppContext } from "./CtoAppContext"

Line 25: import useCtoBreakpointValue from "./useCtoBreakpointValue"

Line 37: const flexDirection = useCtoBreakpointValue({ base: "column", md: "row" })

Line 38: const flexAlignItems = useCtoBreakpointValue({ base: "start", md: "center" })

Line 41: const paddingX = useCtoBreakpointValue({ base: 4, lg: 6 })

Line 47: const { ctoapp } = useCtoAppContext()

Line 56: } = useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/useCtoBreakpointValue.js:
Line 3: import { useCtoAppContext } from "./CtoAppContext"

Line 4: import { useCtoBreakpoints } from "./CtoBreakpointContext"

Line 6: export default function useCtoBreakpointValue(breakpointsObject) {

Line 12: } = useCtoAppContext()

Line 15: const breakpoints = useCtoBreakpoints()

/home/heepm/Projects/cto/cryptool.org/ctoapps/he-poll/HePollComponent.jsx:
Line 9: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 54: const buttonSize = useCtoBreakpointValue({ base: "sm", lg: "md" })

/home/heepm/Projects/cto/cryptool.org/ctoapps/he-poll/IntroDialog.jsx:
Line 12: import useCtoAppSidebar from "common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar"

Line 33: useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/sidebar-pinning/CtoAppSidebar.jsx:
Line 16: import useCtoAppSidebar from "./useCtoAppSidebar"

Line 29: useCtoAppSidebar()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/sidebar-pinning/useCtoAppSidebar.jsx:
Line 5: import { useCtoAppContext } from "../CtoAppContext"

Line 7: export default function useCtoAppSidebar() {

Line 8: const { sidebarContext } = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/sidebar-pinning/CtoAppSidebarItem.jsx:
Line 6: import CtoAppContext, { useCtoAppContext } from "../CtoAppContext"

Line 10: const oldContextValue = useCtoAppContext()

/home/heepm/Projects/cto/cryptool.org/ctoapps/he-poll/PollingTable.jsx:
Line 10: import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

Line 52: const isPcpVisible = useCtoBreakpointValue({ base: false, sm: true })

Line 65: const tableSize = useCtoBreakpointValue({ base: "sm", md: "md", lg: "lg" })

/home/heepm/Projects/cto/cryptool.org/common/layouts/CtoAppLayout/CtoBreakpointContext.jsx:
Line 1: /\*_ context for passing cached breakpoint values in pixels to useCtoBreakpointValue hook _/

Line 16: const useCtoBreakpoints = () => useContext(CtoBreakpointContext)

Line 49: export { CtoBreakpointContext, CtoBreakpointsProvider, useCtoBreakpoints }

(Results are truncated: showing first 100 results. Consider using a more specific path or pattern.)

---

## Assistant

_Thinking:_

Based on the search results, I can see the relevant hooks for reading CTO app context. Let me look at the actual CtoAppContext file and the docs to give a precise answer.

The main hook you want is **`useCtoAppContext`**, exported from:

```
common/layouts/CtoAppLayout/CtoAppContext.js
```

It provides access to:

| Value             | Description                            |
| ----------------- | -------------------------------------- |
| `ctoapp`          | The CTO app config from `ctoapps.json` |
| `sidebarContext`  | Sidebar state/pinning info             |
| `containerWidth`  | Container width in pixels              |
| `sidebarBoxWidth` | Sidebar box width                      |
| `splitSizes`      | Split screen sizes                     |
| `openReadme`      | Function to open the README            |

Example usage:

```jsx
import { useCtoAppContext } from "common/layouts/CtoAppLayout/CtoAppContext";

function MyComponent() {
  const { ctoapp, sidebarContext, containerWidth } = useCtoAppContext();
  // ...
}
```

There's also a convenience alias mentioned in the docs: **`useCtoContext`** (same file, just a named export for easy access to `ctoapp`).
