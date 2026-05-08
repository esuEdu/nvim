local M = {}
local state = { scheme = nil, device = nil, device_id = nil }

-- ── Helpers ───────────────────────────────────────────────────────────────────

local function notify(msg, level)
  vim.notify(msg, level or vim.log.levels.INFO, { title = "  Xcode" })
end

local function run_in_term(cmd)
  require("toggleterm.terminal").Terminal:new({
    cmd           = cmd,
    direction     = "horizontal",
    close_on_exit = false,
    on_open = function(term)
      vim.cmd("startinsert!")
      vim.api.nvim_buf_set_keymap(term.bufnr, "t", "q", "<cmd>close<cr>", { noremap = true, silent = true })
    end,
  }):toggle()
end

-- Search cwd and parent dirs for .xcworkspace / .xcodeproj
local function get_project()
  local dir = vim.fn.getcwd()
  for _ = 1, 5 do
    -- xcworkspace is a directory — use find
    local ws = vim.fn.systemlist("find '" .. dir .. "' -maxdepth 1 -name '*.xcworkspace' 2>/dev/null")
    if #ws > 0 and ws[1] ~= "" then
      return "-workspace '" .. ws[1] .. "'", dir
    end
    local proj = vim.fn.systemlist("find '" .. dir .. "' -maxdepth 1 -name '*.xcodeproj' 2>/dev/null")
    if #proj > 0 and proj[1] ~= "" then
      return "-project '" .. proj[1] .. "'", dir
    end
    dir = vim.fn.fnamemodify(dir, ":h") -- go up one level
  end
  return nil, nil
end

local function prettify(cmd)
  if vim.fn.executable("xcbeautify") == 1 then
    return cmd .. " 2>&1 | xcbeautify"
  end
  return cmd .. " 2>&1"
end

local function require_setup()
  if not state.scheme then
    notify("Pick a scheme first → <leader>xs", vim.log.levels.WARN)
    return false
  end
  if not state.device then
    notify("Pick a simulator first → <leader>xd", vim.log.levels.WARN)
    return false
  end
  return true
end

-- ── Scheme picker ─────────────────────────────────────────────────────────────

M.select_scheme = function()
  local project, root = get_project()
  if not project then
    notify("No .xcworkspace or .xcodeproj found (searched up 5 levels from " .. vim.fn.getcwd() .. ")", vim.log.levels.ERROR)
    return
  end

  notify("Reading schemes from " .. root .. "…")

  local raw = vim.fn.systemlist("cd '" .. root .. "' && xcodebuild " .. project .. " -list 2>&1")

  -- Debug: show raw output if empty
  if #raw == 0 then
    notify("xcodebuild returned no output. Is Xcode installed?", vim.log.levels.ERROR)
    return
  end

  local schemes, capture = {}, false
  for _, line in ipairs(raw) do
    if line:match("Schemes:") then
      capture = true
    elseif capture then
      local s = vim.trim(line)
      if s == "" or s:match(":$") then
        break
      end
      if s ~= "" then
        table.insert(schemes, s)
      end
    end
  end

  if #schemes == 0 then
    -- Show raw output to help debug
    notify("No schemes found. Raw output:\n" .. table.concat(raw, "\n"), vim.log.levels.ERROR)
    return
  end

  vim.ui.select(schemes, { prompt = "Select scheme:" }, function(choice)
    if choice then
      state.scheme = choice
      notify("Scheme → " .. choice)
    end
  end)
end

-- ── Device picker ─────────────────────────────────────────────────────────────

M.select_device = function()
  local raw = vim.fn.systemlist("xcrun simctl list devices available 2>/dev/null")

  local devices = {}
  for _, line in ipairs(raw) do
    local name = line:match("^%s+(.-)%s+%(")
    local udid = line:match("%(([%x%-]+)%)")
    if name and udid and name ~= "" and (name:match("iPhone") or name:match("iPad") or name:match("Apple TV") or name:match("Mac")) then
      table.insert(devices, { label = name, udid = udid })
    end
  end

  if #devices == 0 then
    notify("No simulators found. Open Xcode → Settings → Platforms to install one.", vim.log.levels.ERROR)
    return
  end

  -- Deduplicate by name (keep first/latest)
  local seen, unique = {}, {}
  for _, d in ipairs(devices) do
    if not seen[d.label] then
      seen[d.label] = true
      table.insert(unique, d)
    end
  end

  local labels = vim.tbl_map(function(d) return d.label end, unique)

  vim.ui.select(labels, { prompt = "Select simulator:" }, function(choice)
    if choice then
      for _, d in ipairs(unique) do
        if d.label == choice then
          state.device    = choice
          state.device_id = d.udid
          notify("Simulator → " .. choice)
          break
        end
      end
    end
  end)
end

-- ── Build ─────────────────────────────────────────────────────────────────────

M.build = function()
  local project, root = get_project()
  if not project or not require_setup() then return end

  local cmd = "cd '" .. root .. "' && " .. prettify(string.format(
    "xcodebuild %s -scheme '%s' -destination 'platform=iOS Simulator,name=%s' -configuration Debug build",
    project, state.scheme, state.device
  ))
  run_in_term(cmd)
end

-- ── Build & Run ───────────────────────────────────────────────────────────────

M.build_and_run = function()
  local project, root = get_project()
  if not project or not require_setup() then return end

  local derived = "/tmp/nvim_xcode_build"
  local beautify = vim.fn.executable("xcbeautify") == 1 and " | xcbeautify" or ""

  local cmd = string.format([[
cd '%s'
echo "⟳ Building '%s' for %s…"
echo ""

xcodebuild %s \
  -scheme '%s' \
  -destination 'platform=iOS Simulator,name=%s' \
  -configuration Debug \
  -derivedDataPath '%s' \
  build%s

if [ $? -ne 0 ]; then
  echo ""
  echo "✘ Build failed"
  exit 1
fi

echo ""
echo "⟳ Locating .app…"
APP=$(find '%s/Build/Products' -name '*.app' -not -path '*/PlugIns/*' 2>/dev/null | head -1)

if [ -z "$APP" ]; then
  echo "✘ Could not find .app in %s/Build/Products"
  exit 1
fi

BUNDLE_ID=$(/usr/libexec/PlistBuddy -c "Print CFBundleIdentifier" "$APP/Info.plist" 2>/dev/null)
echo "→ App:    $APP"
echo "→ Bundle: $BUNDLE_ID"
echo ""

echo "⟳ Booting simulator '%s'…"
xcrun simctl boot '%s' 2>/dev/null; true
open -a Simulator
sleep 2

echo "⟳ Installing app…"
xcrun simctl install '%s' "$APP"

echo "⟳ Launching…"
xcrun simctl launch '%s' "$BUNDLE_ID"

echo ""
echo "✓ Launched on %s"
echo "  press q to close this panel"
]],
    root,
    state.scheme, state.device,
    project,
    state.scheme,
    state.device,
    derived,
    beautify,
    derived,
    derived,
    state.device,
    state.device_id or state.device,
    state.device_id or state.device,
    state.device_id or state.device,
    state.device
  )

  run_in_term(cmd)
end

-- ── Clean ─────────────────────────────────────────────────────────────────────

M.clean = function()
  local project, root = get_project()
  if not project or not require_setup() then return end

  local cmd = "cd '" .. root .. "' && " .. prettify(string.format(
    "xcodebuild %s -scheme '%s' -destination 'platform=iOS Simulator,name=%s' clean",
    project, state.scheme, state.device
  ))
  run_in_term(cmd)
end

-- ── Info ──────────────────────────────────────────────────────────────────────

M.info = function()
  local _, root = get_project()
  notify(string.format(
    "Scheme:  %s\nDevice:  %s\nUDID:    %s\nRoot:    %s",
    state.scheme    or "not set → <leader>xs",
    state.device    or "not set → <leader>xd",
    state.device_id or "—",
    root            or "not found"
  ))
end

return M
