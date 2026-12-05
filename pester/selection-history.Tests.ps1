#===========================================================================
# Tests - Ctrl+Z / Ctrl+Y Selection Undo & Redo
#===========================================================================

BeforeAll {
    $script:repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
    . (Join-Path $script:repoRoot "functions\private\Invoke-WinUtilSelectionHistory.ps1")
    . (Join-Path $script:repoRoot "functions\private\Update-WinUtilSelections.ps1")
    . (Join-Path $script:repoRoot "functions\public\Invoke-WPFSelectedCheckboxesUpdate.ps1")

    function Test-WinUtilUIAlive { return $true }
    function Add-SelectedAppsMenuItem { param($name, $key) }
}

Describe "WinUtil Selection Undo & Redo" {
    BeforeEach {
        $global:sync = [Hashtable]::Synchronized(@{
            selectedApps              = [System.Collections.Generic.List[string]]::new()
            selectedTweaks            = [System.Collections.Generic.List[string]]::new()
            selectedToggles           = [System.Collections.Generic.List[string]]::new()
            selectedFeatures          = [System.Collections.Generic.List[string]]::new()
            selectedAppx              = [System.Collections.Generic.List[string]]::new()
            selectedMax               = [System.Collections.Generic.List[string]]::new()
            SelectionUndoStack        = [System.Collections.Generic.List[object]]::new()
            SelectionRedoStack        = [System.Collections.Generic.List[object]]::new()
            SelectionHistoryRestoring = $false
            WPFselectedAppsButton     = [pscustomobject]@{ Content = "Selected Apps: 0" }
            selectedAppsstackPanel    = [pscustomobject]@{ Children = [System.Collections.ArrayList]::new() }
            configs                   = @{
                applicationsHashtable = @{
                    WPFInstallGit = [pscustomobject]@{ Content = "Git" }
                }
                tweaks                = [pscustomobject]@{
                    WPFTweaksDisableFax = [pscustomobject]@{ Content = "Fax Service - Disable" }
                }
                feature               = [pscustomobject]@{}
                appxHashtable         = @{}
                max                   = [pscustomobject]@{}
            }
        })
    }

    It "undoes and redoes checkbox selections cleanly" {
        Invoke-WPFSelectedCheckboxesUpdate -type "Add" -checkboxName "WPFInstallGit"
        Invoke-WPFSelectedCheckboxesUpdate -type "Add" -checkboxName "WPFTweaksDisableFax"

        $sync.selectedApps | Should -Contain "WPFInstallGit"
        $sync.selectedTweaks | Should -Contain "WPFTweaksDisableFax"

        Invoke-WinUtilSelectionHistory -Action Undo
        $sync.selectedApps | Should -Contain "WPFInstallGit"
        @($sync.selectedTweaks).Count | Should -Be 0

        Invoke-WinUtilSelectionHistory -Action Redo
        $sync.selectedTweaks | Should -Contain "WPFTweaksDisableFax"
    }
}
