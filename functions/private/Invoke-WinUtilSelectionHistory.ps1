function Get-WinUtilCurrentSelections {
    <#
    .SYNOPSIS
        Returns a sorted snapshot of all currently selected keys across WinUtil tabs.
    #>
    $all = [System.Collections.Generic.List[string]]::new()
    foreach ($listName in @('selectedApps', 'selectedTweaks', 'selectedToggles', 'selectedFeatures', 'selectedAppx', 'selectedMax')) {
        if ($sync[$listName]) {
            foreach ($item in $sync[$listName]) {
                if (-not [string]::IsNullOrWhiteSpace($item)) {
                    $all.Add($item)
                }
            }
        }
    }
    return @($all | Sort-Object -Unique)
}

function Save-WinUtilSelectionSnapshot {
    <#
    .SYNOPSIS
        Pushes the current selection state onto the undo stack before a user change.
    #>
    if (-not $sync -or $sync.SelectionHistoryRestoring) { return }
    if (-not (Get-Command Test-WinUtilUIAlive -ErrorAction SilentlyContinue) -or -not (Test-WinUtilUIAlive)) { return }

    if (-not $sync.ContainsKey('SelectionUndoStack') -or $null -eq $sync.SelectionUndoStack) {
        $sync.SelectionUndoStack = [System.Collections.Generic.List[object]]::new()
    }
    if (-not $sync.ContainsKey('SelectionRedoStack') -or $null -eq $sync.SelectionRedoStack) {
        $sync.SelectionRedoStack = [System.Collections.Generic.List[object]]::new()
    }

    $current = @(Get-WinUtilCurrentSelections)
    $currentKey = $current -join '|'

    if ($sync.SelectionUndoStack.Count -gt 0) {
        $lastKey = (@($sync.SelectionUndoStack[$sync.SelectionUndoStack.Count - 1]) -join '|')
        if ($lastKey -eq $currentKey) {
            return
        }
    }

    $sync.SelectionUndoStack.Add($current)
    while ($sync.SelectionUndoStack.Count -gt 50) {
        $sync.SelectionUndoStack.RemoveAt(0)
    }
    $sync.SelectionRedoStack.Clear()
}

function Invoke-WinUtilSelectionHistory {
    <#
    .SYNOPSIS
        Restores the previous (Undo) or next (Redo) checkbox selection snapshot.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [ValidateSet('Undo', 'Redo')]
        [string]$Action
    )

    if (-not $sync) { return }
    if (-not $sync.ContainsKey('SelectionUndoStack') -or $null -eq $sync.SelectionUndoStack) {
        $sync.SelectionUndoStack = [System.Collections.Generic.List[object]]::new()
    }
    if (-not $sync.ContainsKey('SelectionRedoStack') -or $null -eq $sync.SelectionRedoStack) {
        $sync.SelectionRedoStack = [System.Collections.Generic.List[object]]::new()
    }

    if ($Action -eq 'Undo') {
        $sourceStack = $sync.SelectionUndoStack
        $targetStack = $sync.SelectionRedoStack
    } else {
        $sourceStack = $sync.SelectionRedoStack
        $targetStack = $sync.SelectionUndoStack
    }
    if ($sourceStack.Count -eq 0) { return }

    $current = @(Get-WinUtilCurrentSelections)
    $snapshot = @($sourceStack[$sourceStack.Count - 1])
    $sourceStack.RemoveAt($sourceStack.Count - 1)
    [void]$targetStack.Add($current)

    $sync.SelectionHistoryRestoring = $true
    try {
        $listNames = @('selectedApps', 'selectedTweaks', 'selectedToggles', 'selectedFeatures', 'selectedAppx', 'selectedMax')
        foreach ($listName in $listNames) {
            if ($sync[$listName]) { $sync[$listName].Clear() }
            else { $sync[$listName] = [System.Collections.Generic.List[string]]::new() }
        }

        if ($snapshot.Count -gt 0) {
            Update-WinUtilSelections -flatJson $snapshot -Replace -SkipUnknown | Out-Null
        }

        $targetSet = [System.Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
        foreach ($k in $snapshot) { [void]$targetSet.Add($k) }

        # Sync rendered checkboxes across all tabs
        foreach ($key in @($sync.Keys)) {
            if ($key -match '^(WPFInstall|WPFTweaks|WPFToggle|WPFFeature|WPFAppx)') {
                $ctrl = $sync[$key]
                if ($ctrl -is [System.Windows.Controls.Primitives.ToggleButton]) {
                    $shouldCheck = $targetSet.Contains($key)
                    if ([bool]$ctrl.IsChecked -ne $shouldCheck) {
                        $ctrl.IsChecked = $shouldCheck
                    }
                }
            }
        }

        if ($sync.WPFselectedAppsButton -and $sync.selectedAppsstackPanel) {
            $sync.WPFselectedAppsButton.Content = "Selected Apps: $($sync.selectedApps.Count)"
            $sync.selectedAppsstackPanel.Children.Clear()
            $sync.selectedApps | Sort-Object | ForEach-Object {
                Add-SelectedAppsMenuItem -name $sync.configs.applicationsHashtable.$_.Content -key $_
            }
        }
    } finally {
        $sync.SelectionHistoryRestoring = $false
    }
}
