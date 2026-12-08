# -*- coding: utf-8 -*-
# vim: ft=sls
#
# This file does nothing: this iteration of the chrome browser formula
# contents does not attempt to place any application-configuration files onto
# the installation-target host
#
################################################################################
{#- Get the `tplroot` from `tpldir` #}
{%- set tplroot = tpldir.split('/')[0] %}
{%- set sls_package_install = tplroot ~ '.package.install' %}

include:
  - {{ sls_package_install }}
{%- if grains.kernel == "Linux" %}
  - .lin_file
{%- elif grains.kernel == "Windows" %}
  - .win_file
{%- endif %}

