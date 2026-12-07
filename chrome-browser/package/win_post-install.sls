# -*- coding: utf-8 -*-
# vim: ft=sls
{%- set hklm_path = 'SOFTWARE\Microsoft\Active Setup\Installed Components' %}
{%- set salt_reg_root = 'HKEY_LOCAL_MACHINE\\' ~ hklm_path %}
{%- set ps_reg_root = 'HKLM:\\' ~ hklm_path %}

Re-enable IE ESC for Administrators:
  reg.present:
    - name: '{{ salt_reg_root }}\{A509B1A7-37EF-4b3f-8CFC-4F3A74704073}'
    - vname: IsInstalled
    - vtype: REG_DWORD
    - vdata: 1
    - require:
      - cmd: 'Install Google Chrome EXE'
      - cmd: 'Revert IE ESC to Original States'

Re-enable IE ESC for Users:
  reg.present:
    - name: '{{ salt_reg_root }}\{A509B1A8-37EF-4b3f-8CFC-4F3A74704073}'
    - vname: IsInstalled
    - vtype: REG_DWORD
    - vdata: 1
    - require:
      - cmd: 'Install Google Chrome EXE'
      - cmd: 'Revert IE ESC to Original States'

Revert IE ESC to Original States:
  cmd.run:
    - name: |
        $path = "C:/Windows/Temp/ie_esc_original_state.txt"
        if (Test-Path $path) {
            $s = (Get-Content $path).Split(',')
            if ($s[0] -eq "1") { Set-ItemProperty '{{ ps_reg_root }}\{A509B1A7-37EF-4b3f-8CFC-4F3A74704073}' IsInstalled 1 }
            if ($s[1] -eq "1") { Set-ItemProperty '{{ ps_reg_root }}\{A509B1A8-37EF-4b3f-8CFC-4F3A74704073}' IsInstalled 1 }
            Remove-Item $path -Force
        }
    - shell: powershell
