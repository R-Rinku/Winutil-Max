function Set-WinUtilActivePresetButton {
    <#
    .SYNOPSIS
        Highlights the currently active Tweaks preset button in the UI.
    #>
    param(
        [string]$PresetName
    )

    if (-not (Test-WinUtilUIAlive)) { return }

    $presetMap = @{
        "Standard" = "WPFstandard"
        "Minimal"  = "WPFminimal"
        "Advanced" = "WPFAdvanced"
    }

    foreach ($btnName in $presetMap.Values) {
        $btn = $sync[$btnName]
        if ($null -ne $btn) {
            $btn.ClearValue([System.Windows.Controls.Control]::BackgroundProperty)
            $btn.ClearValue([System.Windows.Controls.Control]::BorderBrushProperty)
            $btn.ClearValue([System.Windows.Controls.Control]::FontWeightProperty)
        }
    }

    if ($PresetName -and $presetMap.ContainsKey($PresetName)) {
        $activeBtn = $sync[$presetMap[$PresetName]]
        if ($null -ne $activeBtn) {
            $selectedBg = $sync.Form.TryFindResource("ButtonBackgroundSelectedColor")
            if ($null -ne $selectedBg) {
                $activeBtn.Background = $selectedBg
            }
            $activeBtn.BorderBrush = [System.Windows.Media.BrushConverter]::new().ConvertFromString("#FF4D5E")
            $activeBtn.FontWeight = [System.Windows.FontWeights]::Bold
        }
    }
}

function Invoke-WPFPresets {
    <#

    .SYNOPSIS
        Sets the checkboxes in winutil to the given preset

    .PARAMETER preset
        The preset to set the checkboxes to

    .PARAMETER imported
        If the preset is imported from a file, defaults to false

    .PARAMETER checkboxfilterpattern
        The Pattern to use when filtering through CheckBoxes, defaults to "**"

    #>

    param (
        [Parameter(position=0)]
        [Array]$preset = $null,

        [Parameter(position=1)]
        [bool]$imported = $false,

        [Parameter(position=2)]
        [string]$checkboxfilterpattern = "**"
    )

    if ($imported -eq $true) {
        $CheckBoxesToCheck = $preset
    } else {
        $CheckBoxesToCheck = $sync.configs.preset.$preset
    }

    # clear out the filtered pattern so applying a preset replaces the current
    # state rather than merging with it
    switch ($checkboxfilterpattern) {
        "WPFTweak*" {
            $sync.selectedTweaks = [System.Collections.Generic.List[string]]::new()
            $activeName = if (-not $imported -and $preset.Count -eq 1) { [string]$preset[0] } else { "" }
            Set-WinUtilActivePresetButton -PresetName $activeName
        }
        "WPFInstall*" { $sync.selectedApps = [System.Collections.Generic.List[string]]::new() }
        "WPFAppx*" { $sync.selectedAppx = [System.Collections.Generic.List[string]]::new() }
        "WPFFeature*" { $sync.selectedFeatures = [System.Collections.Generic.List[string]]::new() }
        "WPFToggle*" { $sync.selectedToggles = [System.Collections.Generic.List[string]]::new() }
        default {}
    }

    if ($preset) {
        Update-WinUtilSelections -flatJson $CheckBoxesToCheck
    }

    Reset-WPFCheckBoxes -doToggles $false -checkboxfilterpattern $checkboxfilterpattern
}
