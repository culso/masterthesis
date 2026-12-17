# Crypto Box: Key from Arrows — Implementation Plan

## Concept

The visualization step and the key are **one shared state**. The key always equals the moves the visualization has traversed. Pressing an arrow appends a move; "Step Back" truncates the key.

## Key interactions

| Vis state | Action | Key change | Vis result |
|-----------|--------|-----------|------------|
| [A,B,C], step 2 | Arrow | [A,B,D] | step 3 |
| [A,B,C], step 1 | Arrow | [A,D] | step 2 |
| [], step 0 | Arrow | [X] | step 1 |
| [X], step 1 | "Step Back" | [X] | step 0 |
| Any | "Reset" | [] | step 0 |

## Files

### 1. `ctoapps/cryptobox/GridVisualization.jsx` — major rewrite

Replace the entire file with this content:

```jsx
/**
 * Interactive 10x10 grid visualization for the Crypto Box cipher.
 *
 * The key and visualization step are a single shared state:
 * the key = the moves the visualization has traversed.
 * Pressing an arrow appends a move; stepping back truncates the key.
 */

import { useCallback, useMemo, useState } from "react"
import { Box, Button, Flex, Text } from "@chakra-ui/react"

import {
  FaArrowDown,
  FaArrowLeft,
  FaArrowRight,
  FaArrowUp,
} from "react-icons/fa6"

import CustomCard from "common/components/CustomCard"
import useCtoBreakpointValue from "common/layouts/CtoAppLayout/useCtoBreakpointValue"

import useLanguage from "common/hooks/useLanguage"

const GRID_SIZE = 10

const translations = {
  en: {
    heading: "Grid visualization",
    hint: "Shift rows and columns manually, or follow the key moves step by step.",
    start: "Start by pressing an arrow to build your key.",
    applyNext: "Apply Next",
    stepBack: "Step Back",
    reset: "Reset",
    step: (current, total) =>
      current < total ? `Step ${current} of ${total}: move` : null,
    shiftRowLeft: (row) => `Shift row ${row} left`,
    shiftRowRight: (row) => `Shift row ${row} right`,
    shiftColUp: (col) => `Shift column ${col} up`,
    shiftColDown: (col) => `Shift column ${col} down`,
  },
  de: {
    heading: "Raster-Visualisierung",
    hint: "Verschieben Sie Zeilen und Spalten manuell oder folgen Sie den Schlüsselschritten.",
    start: "Drücken Sie einen Pfeil, um Ihren Schlüssel zu erstellen.",
    applyNext: "Nächster Schritt",
    stepBack: "Schritt zurück",
    reset: "Zurücksetzen",
    step: (current, total) =>
      current < total ? `Schritt ${current} von ${total}: Bewegung` : null,
    shiftRowLeft: (row) => `Zeile ${row} links verschieben`,
    shiftRowRight: (row) => `Zeile ${row} rechts verschieben`,
    shiftColUp: (col) => `Spalte ${col} nach oben verschieben`,
    shiftColDown: (col) => `Spalte ${col} nach unten verschieben`,
  },
}

/** Parse a move string into its components */
function parseMove(move) {
  const direction = move[move.length - 1].toUpperCase()
  const identifier = move.slice(0, -1)
  const isRow = /^\d+$/.test(identifier)

  if (isRow) {
    return { type: "row", index: parseInt(identifier, 10), direction }
  } else if (/^[A-J]$/i.test(identifier)) {
    return {
      type: "col",
      index: identifier.toUpperCase().charCodeAt(0) - 65,
      direction,
    }
  }
  return null
}

/** Apply a move to a grid copy */
function applyMoveToGrid(grid, move) {
  const g = grid.map((row) => [...row])
  const parsed = parseMove(move)
  if (!parsed) return g

  if (parsed.type === "row") {
    if (parsed.direction === "R") {
      const last = g[parsed.index].pop()
      g[parsed.index].unshift(last)
    } else {
      const first = g[parsed.index].shift()
      g[parsed.index].push(first)
    }
  } else if (parsed.type === "col") {
    if (parsed.direction === "D") {
      const last = g[GRID_SIZE - 1][parsed.index]
      for (let i = GRID_SIZE - 1; i > 0; i--) {
        g[i][parsed.index] = g[i - 1][parsed.index]
      }
      g[0][parsed.index] = last
    } else {
      const first = g[0][parsed.index]
      for (let i = 0; i < GRID_SIZE - 1; i++) {
        g[i][parsed.index] = g[i + 1][parsed.index]
      }
      g[GRID_SIZE - 1][parsed.index] = first
    }
  }
  return g
}

/** Shift button for a single direction */
function ShiftButton({ icon, ariaLabel, onClick, disabled, size }) {
  return (
    <Button
      size="xs"
      variant="ghost"
      onClick={onClick}
      disabled={disabled}
      width={size}
      height={size}
      minWidth={size}
      color="fg.muted"
      bg="bg.panel"
      aria-label={ariaLabel}
      _hover={{ color: "fg" }}
      _disabled={{ opacity: 0.3, cursor: "not-allowed" }}
    >
      {icon}
    </Button>
  )
}

/** Display current grid state with shift buttons on four sides */
function GridDisplay({ grid, highlightedType, highlightedIndex, onShiftRow, onShiftCol, t }) {
  const cellSize = useCtoBreakpointValue({
    base: "1.5rem",
    md: "1.75rem",
    lg: "2.5rem",
  })
  const sideWidth = useCtoBreakpointValue({
    base: "1.5rem",
    md: "1.75rem",
    lg: "2.5rem",
  })
  const leftColumnWidth = useCtoBreakpointValue({
    base: "2.5rem",
    md: "3rem",
    lg: "3.75rem",
  })
  const isMobile = useCtoBreakpointValue({ base: true, md: false })
  const colLabels = Array.from({ length: GRID_SIZE }, (_, i) =>
    String.fromCharCode(65 + i)
  )

  return (
    <Box display="flex" flexDirection="column" alignItems="center">
      {/* Top: arrows + labels aligned with columns */}
      <Flex gap="1px" justifyContent="center" flexShrink={0}>
        {colLabels.map((label, idx) => (
          <Box
            key={`col-top-${label}`}
            width={cellSize}
            display="flex"
            flexDirection="column"
            alignItems="center"
            justifyContent="center"
            gap="1px"
          >
            <ShiftButton
              icon={<FaArrowUp />}
              ariaLabel={t.shiftColUp(label)}
              onClick={() => onShiftCol(idx, "U")}
              size={cellSize}
            />
            {!isMobile && (
              <Box fontSize="0.875rem" fontWeight="bold" color="fg.muted">
                {label}
              </Box>
            )}
          </Box>
        ))}
      </Flex>

      {/* Middle: left labels + square grid area + right buttons */}
      <Flex alignItems="center" width="100%">
        {/* Left column: row labels + buttons */}
        <Flex
          flexDirection="column"
          width={leftColumnWidth}
          flexShrink={0}
          gap="1px"
          justifyContent="center"
        >
          {grid.map((row, rowIndex) => (
            <Box
              key={`left-${rowIndex}`}
              flex={1}
              display="flex"
              flexDirection="row"
              alignItems="center"
              justifyContent="center"
              gap="1px"
            >
              <ShiftButton
                icon={<FaArrowLeft />}
                ariaLabel={t.shiftRowLeft(rowIndex)}
                onClick={() => onShiftRow(rowIndex, "L")}
                size={sideWidth}
              />
              {!isMobile && (
                <Box fontSize="0.875rem" fontWeight="bold" color="fg.muted">
                  {rowIndex}
                </Box>
              )}
            </Box>
          ))}
        </Flex>

        {/* Square grid area */}
        <Box
          flex={1}
          aspectRatio="1/1"
          display="flex"
          flexDirection="column"
          flexShrink={0}
        >
          {grid.map((row, rowIndex) => (
            <Flex
              key={rowIndex}
              flex={1}
              alignItems="center"
              gap="1px"
              minWidth={0}
            >
              {row.map((char, colIndex) => {
                const isIntersection =
                  highlightedIndex !== null &&
                  ((highlightedType === "row" &&
                    highlightedIndex === rowIndex) ||
                    (highlightedType === "col" &&
                      highlightedIndex === colIndex))

                return (
                  <Box
                    key={colIndex}
                    flex={1}
                    aspectRatio="1/1"
                    display="flex"
                    alignItems="center"
                    justifyContent="center"
                    fontSize="0.75rem"
                    fontWeight="bold"
                    border="1px solid"
                    borderColor={isIntersection ? "blue.500" : "border.default"}
                    bg={isIntersection ? "blue.50" : "bg.panel"}
                    color={isIntersection ? "blue.600" : "fg"}
                    borderRadius="sm"
                    minWidth={0}
                  >
                    {char || "\u00B7"}
                  </Box>
                )
              })}
              {/* Right button */}
              <Box width={sideWidth} flexShrink={0}>
                <ShiftButton
                  icon={<FaArrowRight />}
                  ariaLabel={t.shiftRowRight(rowIndex)}
                  onClick={() => onShiftRow(rowIndex, "R")}
                  size={sideWidth}
                />
              </Box>
            </Flex>
          ))}
        </Box>
      </Flex>

      {/* Bottom: labels + arrows aligned with columns */}
      <Flex gap="1px" justifyContent="center" flexShrink={0}>
        {colLabels.map((label, idx) => (
          <Box
            key={`col-bottom-${label}`}
            width={cellSize}
            display="flex"
            flexDirection="column"
            alignItems="center"
            justifyContent="center"
            gap="1px"
          >
            {!isMobile && (
              <Box fontSize="0.875rem" fontWeight="bold" color="fg.muted">
                {label}
              </Box>
            )}
            <ShiftButton
              icon={<FaArrowDown />}
              ariaLabel={t.shiftColDown(label)}
              onClick={() => onShiftCol(idx, "D")}
              size={cellSize}
            />
          </Box>
        ))}
      </Flex>
    </Box>
  )
}

/**
 * Show where the visualization is in the key.
 * - Empty key: instruction text.
 * - Stepped back (step < key.length): show prefix + divergent arrow.
 * - At end (step === key.length): show next move or "Apply Next".
 */
function StepOverview({ key, step, t }) {
  if (key.length === 0) {
    return (
      <Text fontSize="sm" color="fg.muted" textAlign="center">
        {t.start}
      </Text>
    )
  }

  const stepText = t.step(step, key.length)

  return (
    <Box textAlign="center">
      {/* Full key with current-position marker */}
      <Flex justifyContent="center" gap={1} flexWrap="wrap" mb={1}>
        {key.map((move, i) => (
          <Box
            key={i}
            px={1.5}
            py={0.5}
            fontSize="sm"
            fontWeight="bold"
            borderRadius="sm"
            border="1px solid"
            borderColor={
              i === step ? "blue.500" : "border.default"
            }
            bg={
              i < step ? "blue.50" : i === step ? "blue.50" : "transparent"
            }
            color={
              i < step ? "blue.600" : i === step ? "blue.600" : "fg"
            }
          >
            {i < step ? (
              move
            ) : i === step ? (
              <Flex alignItems="center" gap={0.5}>
                {move}
                <Box as="span" fontSize="lg">
                  ←
                </Box>
              </Flex>
            ) : (
              move
            )}
          </Box>
        ))}
      </Flex>
      {/* Step text or "Apply Next" hint */}
      <Text fontSize="sm" color="fg.muted">
        {stepText ? `${stepText} \`${key[step]}\`` : `${t.applyNext} (\`${key[step - 1]}\`)`}
      </Text>
    </Box>
  )
}

/**
 * Crypto Box grid visualization.
 *
 * The key and visualization step are a single shared state:
 * - `currentKey` is the list of moves from the initial grid to the current grid state.
 * - `step` is the index within `currentKey` that the visualization has traversed.
 * - Grid state = initialGrid + first `step` moves from `currentKey`.
 * - The parent's `keyValue` is the seed; when it changes the visualization resets.
 *
 * @param {{ keyValue: string[], plaintext: string[] }} props
 */
export default function GridVisualization({ keyValue, plaintext }) {
  const lang = useLanguage()
  const t = translations[lang]

  const gridMaxWidth = useCtoBreakpointValue({
    base: "20rem",
    md: "23rem",
    lg: "33rem",
  })

  // --- State ---

  // Current key: starts from parent keyValue, can diverge via arrow presses.
  const [currentKey, setCurrentKey] = useState(() => keyValue || [])

  // Track parent key to detect changes and reset.
  const parentKeyRef = useMemo(() => keyValue, [keyValue])

  // Visualization step (0 = initial grid, key.length = all moves applied).
  const [step, setStep] = useState(0)

  // --- Sync with parent key ---

  if (JSON.stringify(parentKeyRef) !== JSON.stringify(currentKey)) {
    setCurrentKey(parentKeyRef)
    setStep((prev) => Math.min(prev, parentKeyRef.length))
  }

  // --- Derived state ---

  // Initial grid from plaintext (always the same source of truth).
  const initialGrid = useMemo(() => {
    const chars = plaintext || []
    return Array.from({ length: GRID_SIZE }, (_, rowIdx) =>
      Array.from({ length: GRID_SIZE }, (_, colIdx) => {
        const i = rowIdx * GRID_SIZE + colIdx
        return chars[i] || "X"
      })
    )
  }, [plaintext])

  // Grid state = initialGrid with first `step` moves from currentKey applied.
  const gridState = useMemo(() => {
    let g = initialGrid.map((row) => [...row])
    for (let i = 0; i < step; i++) {
      g = applyMoveToGrid(g, currentKey[i])
    }
    return g
  }, [initialGrid, currentKey, step])

  // Highlighted row/column for the next move (the move at index `step`).
  const highlightedType =
    step > 0 && step <= currentKey.length
      ? (parseMove(currentKey[step - 1])?.type ?? null)
      : null
  const highlightedIndex =
    step > 0 && step <= currentKey.length
      ? (parseMove(currentKey[step - 1])?.index ?? null)
      : null

  // --- Handlers ---

  /** User presses an arrow: truncate key at step, append new move, reset step to 0 */
  const handleShiftRow = useCallback((rowIndex, direction) => {
    const move = direction === "L" ? `${rowIndex}L` : `${rowIndex}R`
    setCurrentKey((prev) => {
      const truncated = prev.slice(0, step)
      return [...truncated, move]
    })
    setStep(0)
  }, [step])

  const handleShiftCol = useCallback((colIndex, direction) => {
    const colLabel = String.fromCharCode(65 + colIndex)
    const move = direction === "U" ? `${colLabel}U` : `${colLabel}D`
    setCurrentKey((prev) => {
      const truncated = prev.slice(0, step)
      return [...truncated, move]
    })
    setStep(0)
  }, [step])

  /** Replay one move forward */
  const handleApplyNext = useCallback(() => {
    if (step < currentKey.length) {
      setStep((prev) => prev + 1)
    }
  }, [step, currentKey.length])

  /** Replay one move backward */
  const handleStepBack = useCallback(() => {
    if (step > 0) {
      setStep((prev) => prev - 1)
    }
  }, [step])

  /** Reset: clear key and step */
  const handleReset = useCallback(() => {
    setCurrentKey([])
    setStep(0)
  }, [])

  // --- Render ---

  return (
    <CustomCard
      title={t.heading}
      footerElems={
        <Text fontSize="sm" color="fg.muted">
          {t.hint}
        </Text>
      }
    >
      <Flex
        direction="column"
        gap={3}
        width="100%"
        maxWidth={gridMaxWidth}
        mx="auto"
      >
        {/* Step overview */}
        <StepOverview key={currentKey.join("|") + step} key={currentKey.join("|")} step={step} t={t} />

        {/* Grid */}
        <GridDisplay
          grid={gridState}
          highlightedType={highlightedType}
          highlightedIndex={highlightedIndex}
          onShiftRow={handleShiftRow}
          onShiftCol={handleShiftCol}
          t={t}
        />

        {/* Controls */}
        <Flex gap={2} justifyContent="center" flexWrap="wrap">
          <Button
            size="sm"
            variant="outline"
            onClick={handleStepBack}
            disabled={step <= 0}
          >
            {t.stepBack}
          </Button>
          <Button
            size="sm"
            variant="outline"
            onClick={handleApplyNext}
            disabled={step >= currentKey.length}
          >
            {t.applyNext}
          </Button>
          <Button size="sm" variant="outline" onClick={handleReset}>
            {t.reset}
          </Button>
        </Flex>
      </Flex>
    </CustomCard>
  )
}

```

### 2. `ctoapps/cryptobox/CryptoBoxComponent.jsx` — minor change

In the `<GridVisualization>` JSX prop, pass the key as an array:

**Before:**
```jsx
<GridVisualization keyValue={key} plaintext={Array.from(value)} />
```

**After:**
```jsx
<GridVisualization
  keyValue={Array.isArray(key) ? key : (key || "").trim().split(/\s+/).filter(Boolean)}
  plaintext={Array.from(value)}
/>
```

This ensures `GridVisualization` receives `keyValue` as an array of move strings (e.g. `["3R", "AU", "0L"]`).

### 3. `useCryptoBoxKey.jsx` — minor change

The default key should start **empty** (user builds it via arrows). Change:

**Before (line ~118):**
```jsx
const initialKey = generateRandomKey(defaultLength)
```

**After:**
```jsx
const initialKey = ""
```

This way the app starts with no key and the Key card shows an empty field. The user builds the key through the visualization arrows.

## Testing checklist

1. **Empty start**: App loads with empty key, grid shows plaintext. Arrows build key.
2. **Arrow appends**: Pressing an arrow at step N appends and resets step to 0. Grid replays from start.
3. **Arrow truncates**: Stepped back → press arrow → key truncated at step + new move.
4. **Reset**: Key clears completely. Grid shows plaintext.
5. **Step Back**: Visually steps back; key unchanged (only visualization position changes).
6. **Key sync**: Changing key in input field → visualization resets to initial state.
7. **Dark mode**: Step overview markers visible in dark mode (blue.50/blue.600/blue.500 borders).
8. **Mobile**: Column labels hidden on mobile; step overview wraps correctly.
