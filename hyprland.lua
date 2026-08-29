-- Omarchy Beach — Hyprland Theme-Layer.
-- Wird als omarchy.current.theme.hyprland geladen: nach Omarchys Defaults,
-- VOR ~/.config/hypr/*.lua (User-Overrides bleiben möglich).

local active_border_color = "#5b86a2"
local inactive_border_color = "rgba(595959aa)"

hl.config({
  general = {
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },
})

-- ── Frosted Glass (Pur-Frost) ───────────────────────────────────────────────
-- hyprglass-Plugin (hyprpm, https://github.com/hyprnux/hyprglass) rendert
-- echtes Glas auf Layer-Flächen (Bar/Panels/Menü/Notifications/OSD).
-- Guard: Theme funktioniert ohne Plugin wie zuvor (nur QML-Transparenz).
--
-- Zwingend: decoration.blur.new_optimizations = false. Hyprlands Blur-Cache
-- wird sonst vor dem Plugin-Pass gegriffen und verschluckt den Effekt
-- (Symptom: "Glas nur beim Fenster-Draggen").
--
-- hl.config akzeptiert nur verschachtelte Tabellen — flache Punkt-/Kolon-Keys
-- werden still ignoriert (hyprglass' eigener hg.config-Helfer ist bei
-- Hyprland 0.56 daher unbrauchbar, hier direkt verschachtelt).
hl.config({
  decoration = {
    blur = {
      new_optimizations = false,
    },
  },
})

if hl.plugin and hl.plugin.hyprglass then
  local hg = hl.plugin.hyprglass

  hl.config({
    plugin = {
      hyprglass = {
        default_theme = "dark",
        default_preset = "beachglass", -- gilt auch für Fenster-Deko (Foot)
        layers = {
          enabled = 1, -- INT! (Layer-Glas ist upstream per Default AUS)
          -- Exakte Namespaces (kein Regex) — Verifikation: `hyprctl layers`.
          -- Bar: shell.json transparent=false → Fork zeichnet 0.6-Alpha-BG als Maske.
          -- Menü: Scrim(0.25)+Karte(0.55) brauchen mask 0.33 damit nur die Karte glast.
          namespaces = "omarchy-bar,omarchy-keyboard-panel,omarchy-menu,omarchy-notifications,omarchy-osd,omarchy-clipboard,omarchy-emojis",
          namespace_presets = "omarchy-bar:beachglass,omarchy-keyboard-panel:beachglass,omarchy-menu:beachglass,omarchy-notifications:beachglass,omarchy-osd:beachglass,omarchy-clipboard:beachglass,omarchy-emojis:beachglass",
          namespace_mask_thresholds = "omarchy-bar=0.1,omarchy-keyboard-panel=0.1,omarchy-menu=0.33,omarchy-notifications=0.1,omarchy-osd=0.1,omarchy-clipboard=0.1,omarchy-emojis=0.1",
        },
      },
    },
  })

  -- "Pur Frost": reines Milchglas ohne Kantenlinsen (refraction/chroma = 0),
  -- minimal Fresnel/Specular + Beach-Blau-Tint als Material-Anmutung.
  hg.preset("beachglass", {
    blur_strength = 2.5,
    blur_iterations = 3,
    refraction_strength = 0.0,
    lens_distortion = 0.0,
    chromatic_aberration = 0.0,
    fresnel_strength = 0.25,
    specular_strength = 0.3,
    glass_opacity = 1.0,
    edge_thickness = 0.03,
    tint_color = 0x01062126,
    adaptive_dim = 0.25,
  })
end
