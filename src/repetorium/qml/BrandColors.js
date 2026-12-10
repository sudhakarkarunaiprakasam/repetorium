.pragma library

var logoTeal = "#007b75"
var logoMint = "#69bdb7"
var logoPale = "#d1ece8"
var logoIvory = "#fbfcf7"
var logoAmber = "#ffab0b"

var themeOptions = [
    {
        value: "sea-glass", label: "SeaGlass", dark: false,
        canvas: "#e9f4f1", surface: "#fbfdfc", sidebar: "#e1efeb", control: "#e9f4f1", input: "#ffffff",
        feature: "#e4f0ed", divider: "#d1e3de", outline: "#6c8a83", accent: "#27645d"
    },
    {
        value: "ivory", label: "Ivory", dark: false,
        canvas: "#f8f3e9", surface: "#fffdf7", sidebar: "#f1eadb", control: "#f6f0e4", input: "#fffdf8",
        feature: "#f2ecdf", divider: "#e7deca", outline: "#897b62", accent: "#555c31",
        textureOpacity: 0.025
    },
    {
        value: "terminal", label: "Terminal", dark: true,
        canvas: "#101a16", surface: "#192820", sidebar: "#15231c", control: "#24382d", input: "#13211a",
        feature: "#203128", divider: "#33483b", outline: "#758d7d", accent: "#9fcf62"
    },
    {
        value: "aurora", label: "Aurora", dark: true,
        canvas: "#101b20", surface: "#18272c", sidebar: "#142227", control: "#21353a", input: "#122126",
        feature: "#1d3035", divider: "#31454a", outline: "#70868a", accent: "#75b8e4"
    },
    { value: "paper", label: "Paper", dark: false }
]

var defaultTheme = "sea-glass"

var lightBase = {
    canvas: "#f4f6f8",
    surface: "#ffffff",
    white: "#ffffff",
    sidebar: "#f7f9fa",
    foreground: "#1e2933",
    mutedForeground: "#5e6a75",
    primary: "#386b8d",
    onPrimary: "#ffffff",
    accent: "#386b8d",
    controlSurface: "#f7f9fa",
    inputSurface: "#ffffff",
    tooltipSurface: "#1e2933",
    tooltipText: "#ffffff",
    feature: "#f7f9fa",
    featureForeground: "#1e2933",
    featureMutedForeground: "#5e6a75",
    teal: "#386b8d",
    green: "#116329",
    blue: "#0969da",
    coral: "#a4462f",
    plum: "#6639a6",
    gold: "#875900",
    warningText: "#825900",
    dangerText: "#a4462f",
    successText: "#116329",
    successSurface: "#286c4a",
    dangerSurface: "#a4462f",
    onStatus: "#ffffff",
    codeSurface: "#f7f9fa",
    rowSurface: "#f7f9fa",
    rowDivider: "#e4e8ec",
    outline: "#7f8a94",
    connection: "#386b8d",
    mapLegend: {
        background: "#ffffff", border: "#7f8a94",
        foreground: "#1e2933", indicatorBorder: "#7f8a94"
    },
    textureOpacity: 0
}

var darkBase = {
    canvas: "#151a1e",
    surface: "#1e252b",
    white: "#e7ecef",
    sidebar: "#1e252b",
    foreground: "#e7ecef",
    mutedForeground: "#b9c3c9",
    primary: "#77a9c2",
    onPrimary: "#0d1117",
    accent: "#77a9c2",
    controlSurface: "#252d33",
    inputSurface: "#151a1e",
    tooltipSurface: "#e7ecef",
    tooltipText: "#1e252b",
    feature: "#252d33",
    featureForeground: "#e7ecef",
    featureMutedForeground: "#b9c3c9",
    teal: "#77a9c2",
    green: "#58a478",
    blue: "#8fd1df",
    coral: "#e0796a",
    plum: "#c1afe0",
    gold: "#d6ae6e",
    warningText: "#e8be70",
    dangerText: "#e0796a",
    successText: "#83d6a1",
    successSurface: "#286c50",
    dangerSurface: "#8d3435",
    onStatus: "#ffffff",
    codeSurface: "#151a1e",
    rowSurface: "#252d33",
    rowDivider: "#343e45",
    outline: "#6f7d86",
    connection: "#77a9c2",
    mapLegend: {
        background: "#1e252b", border: "#6f7d86",
        foreground: "#e7ecef", indicatorBorder: "#b9c3c9"
    },
    textureOpacity: 0
}

var paper = {
    canvas: "#f6f1e7",
    surface: "#fffaf0",
    white: "#fffaf0",
    sidebar: "#f0e8d8",
    foreground: "#342c23",
    mutedForeground: "#695b49",
    primary: "#76532f",
    onPrimary: "#fffaf0",
    accent: "#76532f",
    controlSurface: "#f3ead9",
    inputSurface: "#fffaf0",
    tooltipSurface: "#342c23",
    tooltipText: "#fffaf0",
    feature: "#efe4d1",
    featureForeground: "#342c23",
    featureMutedForeground: "#695b49",
    teal: "#76532f",
    green: "#315b3b",
    blue: "#315d78",
    coral: "#944437",
    plum: "#684b76",
    gold: "#73510c",
    warningText: "#73510c",
    dangerText: "#944437",
    successText: "#315b3b",
    successSurface: "#315b3b",
    dangerSurface: "#944437",
    onStatus: "#ffffff",
    codeSurface: "#f3ead9",
    rowSurface: "#f3ead9",
    rowDivider: "#e5d8c1",
    outline: "#806a4d",
    connection: "#76532f",
    mapLegend: {
        background: "#fffaf0", border: "#806a4d",
        foreground: "#342c23", indicatorBorder: "#806a4d"
    },
    textureOpacity: 0.045
}

function isDarkTheme(theme) {
    theme = normalizeTheme(theme)
    for (var index = 0; index < themeOptions.length; index++) {
        if (themeOptions[index].value === theme) return themeOptions[index].dark
    }
    return false
}

function normalizeTheme(theme) {
    for (var index = 0; index < themeOptions.length; index++) {
        if (themeOptions[index].value === theme) return theme
    }
    return defaultTheme
}

function paletteFromOption(option) {
    const base = option.dark ? darkBase : lightBase
    const palette = {}
    for (const key in base) {
        if (key !== "mapLegend") palette[key] = base[key]
    }
    palette.canvas = option.canvas
    palette.surface = option.surface
    palette.sidebar = option.sidebar
    palette.controlSurface = option.control
    palette.inputSurface = option.input
    palette.feature = option.feature
    palette.rowSurface = option.control
    palette.codeSurface = option.input
    palette.rowDivider = option.divider
    palette.outline = option.outline
    palette.primary = option.accent
    palette.accent = option.accent
    palette.teal = option.accent
    palette.connection = option.accent
    if (typeof option.textureOpacity === "number") {
        palette.textureOpacity = option.textureOpacity
    }
    palette.mapLegend = {
        background: option.surface,
        border: option.outline,
        foreground: palette.foreground,
        indicatorBorder: option.outline
    }
    return palette
}

function forTheme(theme) {
    theme = normalizeTheme(theme)
    if (theme === "paper") return paper
    for (var index = 0; index < themeOptions.length; index++) {
        const option = themeOptions[index]
        if (option.value === theme && option.canvas) return paletteFromOption(option)
    }
    return paletteFromOption(themeOptions[0])
}

function chartColors(theme) {
    const palette = forTheme(theme)
    return [palette.teal, palette.green, palette.blue, palette.gold, palette.coral, palette.plum]
}

var mapStatusRoles = {
    "sea-glass": {
        mastered: "successText", due: "gold", learning: "accent", available: "plum"
    },
    ivory: {
        mastered: "successText", due: "gold", learning: "coral", available: "blue"
    },
    paper: {
        mastered: "successText", due: "gold", learning: "coral", available: "blue"
    },
    aurora: {
        mastered: "successText", due: "gold", learning: "accent", available: "plum"
    },
    terminal: {
        mastered: "successText", due: "gold", learning: "accent", available: "blue"
    }
}

function mapStatusColors(theme) {
    theme = normalizeTheme(theme)
    const palette = forTheme(theme)
    const roles = mapStatusRoles[theme]
    return {
        mastered: palette[roles.mastered],
        due: palette[roles.due],
        learning: palette[roles.learning],
        available: palette[roles.available],
        locked: "transparent"
    }
}
