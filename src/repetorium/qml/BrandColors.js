.pragma library

var logoTeal = "#007b75"
var logoMint = "#69bdb7"
var logoPale = "#d1ece8"
var logoIvory = "#fbfcf7"
var logoAmber = "#ffab0b"

var themeOptions = [
    { value: "light", label: "Light", dark: false },
    { value: "dark", label: "Dark", dark: true },
    { value: "paper", label: "Paper", dark: false },
    { value: "moss", label: "Moss", dark: true },
    {
        value: "arctic", label: "Arctic", dark: false,
        canvas: "#eef5f8", surface: "#ffffff", sidebar: "#e8f1f5", control: "#eef5f7", input: "#ffffff",
        feature: "#edf4f6", divider: "#dce8ed", outline: "#718a95", accent: "#285f73"
    },
    {
        value: "lavender", label: "Lavender", dark: false,
        canvas: "#f3f0f8", surface: "#fdfbff", sidebar: "#ece7f4", control: "#f2eef8", input: "#ffffff",
        feature: "#eeeaf5", divider: "#ddd4e9", outline: "#827396", accent: "#8b4b73"
    },
    {
        value: "sage", label: "Sage", dark: false,
        canvas: "#eff5ef", surface: "#fbfdf9", sidebar: "#e7efe6", control: "#eff5ed", input: "#ffffff",
        feature: "#ebf2e9", divider: "#d8e4d7", outline: "#738876", accent: "#3f6e5e"
    },
    {
        value: "sunrise", label: "Sunrise", dark: false,
        canvas: "#fff3e9", surface: "#fffcf8", sidebar: "#f9e8d9", control: "#fff1e5", input: "#fffdf9",
        feature: "#f7e9dd", divider: "#ead7c5", outline: "#916f54", accent: "#a43a2f"
    },
    {
        value: "sea-glass", label: "Sea Glass", dark: false,
        canvas: "#e9f4f1", surface: "#fbfdfc", sidebar: "#e1efeb", control: "#e9f4f1", input: "#ffffff",
        feature: "#e4f0ed", divider: "#d1e3de", outline: "#6c8a83", accent: "#27645d"
    },
    {
        value: "rose", label: "Rose", dark: false,
        canvas: "#fbf0f2", surface: "#fffafb", sidebar: "#f3e5e9", control: "#f8eef0", input: "#ffffff",
        feature: "#f5e8ec", divider: "#ead6dc", outline: "#90737c", accent: "#8b3e5b"
    },
    {
        value: "sandstone", label: "Sandstone", dark: false,
        canvas: "#f4efe4", surface: "#fffaf0", sidebar: "#ede4d2", control: "#f4ebdc", input: "#fffaf4",
        feature: "#f5eee2", divider: "#e1d4bc", outline: "#8b795b", accent: "#5f5a28",
        textureOpacity: 0.018
    },
    {
        value: "ivory", label: "Ivory", dark: false,
        canvas: "#f8f3e9", surface: "#fffdf7", sidebar: "#f1eadb", control: "#f6f0e4", input: "#fffdf8",
        feature: "#f2ecdf", divider: "#e7deca", outline: "#897b62", accent: "#555c31",
        textureOpacity: 0.025
    },
    {
        value: "sepia", label: "Sepia", dark: false,
        canvas: "#f2e8d7", surface: "#fcf5e9", sidebar: "#e9ddc9", control: "#f4ecdf", input: "#fcf6eb",
        feature: "#f2e9db", divider: "#dfd0b8", outline: "#867456", accent: "#65552c",
        textureOpacity: 0.03
    },
    {
        value: "cloud", label: "Cloud", dark: false,
        canvas: "#eef1f4", surface: "#fafbfd", sidebar: "#e5eaef", control: "#edf0f4", input: "#ffffff",
        feature: "#e8edf1", divider: "#d9e0e6", outline: "#77828c", accent: "#4b5c6e"
    },
    {
        value: "aurora", label: "Aurora", dark: true,
        canvas: "#101b20", surface: "#18272c", sidebar: "#142227", control: "#21353a", input: "#122126",
        feature: "#1d3035", divider: "#31454a", outline: "#70868a", accent: "#75b8e4"
    },
    {
        value: "midnight", label: "Midnight", dark: true,
        canvas: "#121a2b", surface: "#1c263b", sidebar: "#172137", control: "#26324a", input: "#151f33",
        feature: "#222f46", divider: "#36425b", outline: "#71809a", accent: "#93b7ff"
    },
    {
        value: "amethyst", label: "Amethyst", dark: true,
        canvas: "#1b1624", surface: "#292133", sidebar: "#241d2e", control: "#352c40", input: "#211a2b",
        feature: "#30283b", divider: "#44394e", outline: "#8b7b99", accent: "#c9a1f4"
    },
    {
        value: "ember", label: "Ember", dark: true,
        canvas: "#211715", surface: "#30211f", sidebar: "#291c1a", control: "#3c2b28", input: "#271a18",
        feature: "#382725", divider: "#4a3530", outline: "#92776e", accent: "#ff86a5"
    },
    {
        value: "ocean", label: "Ocean", dark: true,
        canvas: "#101c25", surface: "#192b35", sidebar: "#152630", control: "#223945", input: "#13232c",
        feature: "#1e333d", divider: "#304750", outline: "#70878d", accent: "#82c9de"
    },
    {
        value: "rosewood", label: "Rosewood", dark: true,
        canvas: "#21171d", surface: "#30232b", sidebar: "#291d25", control: "#3b2b35", input: "#271b23",
        feature: "#372832", divider: "#4a3742", outline: "#927783", accent: "#e8a4c0"
    },
    {
        value: "terminal", label: "Terminal", dark: true,
        canvas: "#101a16", surface: "#192820", sidebar: "#15231c", control: "#24382d", input: "#13211a",
        feature: "#203128", divider: "#33483b", outline: "#758d7d", accent: "#9fcf62"
    },
    {
        value: "graphite", label: "Graphite", dark: true,
        canvas: "#17191c", surface: "#22262a", sidebar: "#1d2024", control: "#2b3035", input: "#1a1d21",
        feature: "#292d32", divider: "#3a4045", outline: "#7d858b", accent: "#d6e0e8"
    },
    {
        value: "indigo", label: "Indigo", dark: true,
        canvas: "#171729", surface: "#23233d", sidebar: "#1d1d35", control: "#2d2d49", input: "#19192f",
        feature: "#292943", divider: "#3b3b58", outline: "#7e7fa0", accent: "#8b9bff"
    },
    {
        value: "cinder", label: "Cinder", dark: true,
        canvas: "#21191a", surface: "#302526", sidebar: "#291f20", control: "#3b2e2f", input: "#271d1e",
        feature: "#372a2b", divider: "#4a393a", outline: "#927b7c", accent: "#ff9a8f"
    }
]

var light = {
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

var dark = {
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

var moss = {
    canvas: "#121d19",
    surface: "#1a2a23",
    white: "#edf4ec",
    sidebar: "#17251f",
    foreground: "#edf4ec",
    mutedForeground: "#b8c8bc",
    primary: "#8ebd9b",
    onPrimary: "#102017",
    accent: "#8ebd9b",
    controlSurface: "#24382d",
    inputSurface: "#15231d",
    tooltipSurface: "#edf4ec",
    tooltipText: "#1a2a23",
    feature: "#22352b",
    featureForeground: "#edf4ec",
    featureMutedForeground: "#b8c8bc",
    teal: "#8ebd9b",
    green: "#91d1a1",
    blue: "#99c9dd",
    coral: "#f09988",
    plum: "#d0b6df",
    gold: "#e5c27b",
    warningText: "#e8c179",
    dangerText: "#f09988",
    successText: "#91d1a1",
    successSurface: "#285b3e",
    dangerSurface: "#813f38",
    onStatus: "#ffffff",
    codeSurface: "#15231d",
    rowSurface: "#22352b",
    rowDivider: "#3d5748",
    outline: "#789282",
    connection: "#8ebd9b",
    mapLegend: {
        background: "#1a2a23", border: "#789282",
        foreground: "#edf4ec", indicatorBorder: "#b8c8bc"
    },
    textureOpacity: 0.018
}

function isDarkTheme(theme) {
    for (var index = 0; index < themeOptions.length; index++) {
        if (themeOptions[index].value === theme) return themeOptions[index].dark
    }
    return false
}

function paletteFromOption(option) {
    const base = option.dark ? dark : light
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
    if (theme === "dark") return dark
    if (theme === "paper") return paper
    if (theme === "moss") return moss
    for (var index = 0; index < themeOptions.length; index++) {
        const option = themeOptions[index]
        if (option.value === theme && option.canvas) return paletteFromOption(option)
    }
    return light
}

function chartColors(theme) {
    const palette = forTheme(theme)
    return [palette.teal, palette.green, palette.blue, palette.gold, palette.coral, palette.plum]
}

var mapStatusRoles = {
    light: {
        mastered: "successText", due: "gold", learning: "accent", available: "plum"
    },
    dark: {
        mastered: "successText", due: "gold", learning: "accent", available: "plum"
    },
    paper: {
        mastered: "successText", due: "gold", learning: "coral", available: "blue"
    },
    moss: {
        mastered: "successText", due: "warningText", learning: "blue", available: "plum"
    },
    amethyst: {
        mastered: "successText", due: "gold", learning: "accent", available: "blue"
    },
    aurora: {
        mastered: "successText", due: "gold", learning: "accent", available: "plum"
    },
    graphite: {
        mastered: "successText", due: "gold", learning: "accent", available: "blue"
    },
    rosewood: {
        mastered: "successText", due: "gold", learning: "accent", available: "blue"
    }
}

function mapStatusColors(theme) {
    const palette = forTheme(theme)
    const roles = mapStatusRoles[theme] || (isDarkTheme(theme) ? mapStatusRoles.dark : mapStatusRoles.light)
    return {
        mastered: palette[roles.mastered],
        due: palette[roles.due],
        learning: palette[roles.learning],
        available: palette[roles.available],
        locked: "transparent"
    }
}
