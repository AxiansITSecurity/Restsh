F5 OS Management
=================

Introduction
------------

This tutorial provides some examples for F5 OS scripting and automation.

F5 OS management is performed through the ``f5os`` Restsh module. The examples below assume that Restsh is configured with the target appliance address and valid authentication credentials.

Configure VLANS in batch
-------------------------

Each VLAN entry in the batch input contains a numeric VLAN ID followed by a display name. The loop invokes ``f5os.vlan.create`` once for every line.

.. code-block::

   while read -r ID NAME; do f5os.vlan.create "$ID" "$NAME"
   done << EOL
   345 vlan-345
   346 vlan-346
   EOL

Discuss
-------

- `GitHub discussion <https://github.com/AxiansITSecurity/Restsh/discussions/31>`__
- `F5 DevCentral <https://community.f5.com/kb/communityarticles/restsh-is-now-available-under-an-open-source-license/345860>`__
