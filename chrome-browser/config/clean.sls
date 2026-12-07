# -*- coding: utf-8 -*-
# vim: ft=sls

{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- from tplroot ~ "/map.jinja" import mapdata as chrome with context %}

include:
{%- if grains.kernel == "Linux" %}
  - .lin_clean
{%- elif grains.kernel == "Windows" %}
  - .win_clean
{%- endif %}
