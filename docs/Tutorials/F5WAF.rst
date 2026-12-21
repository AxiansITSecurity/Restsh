F5 WAF
=======

Introduction
------------

This tutorial provides examples how to configure F5 WAF entities. Some more examples can be found :doc:`here </restsh/modules/f5/Examples>`.

Initial configuration of Restsh
-------------------------------

See :doc:`First Steps <../FirstSteps/index>` for the initial configuration of Restsh.

Connect
-------

Connect to the F5 with Restsh:

- ``restsh``
- Select your F5

Create a policy to experiment with
----------------------------------

1. List all templates

   .. code-block::

      f5.asm.template.list

2. Create the policy.

   .. code-block::

      f5.asm.policy.new POLICY_TEMPLATE_BLANK /Common/test-policy

Bulk adding of URLs
-------------------

To add a bulk of allowed URLs to WAF policy use ``f5.asm.entity.urls-allowed.add``. Create a file with one URL per line and create a simple Bash loop to read it per line and call the Restsh function.

.. code-block::

   while read -r URL
   do
      f5.asm.entity.urls-allowed.add -s VAR_URL_TYPE=explicit "/Common/test-policy" "$URL"
   done < /tmp/urls.txt

This uses the default template for allowed URLs, with the option ``-t`` a custom template can be defined.

Apply the policy
----------------

.. code-block::

   f5.asm.policy.apply "/Common/test-policy"


Discuss
-------

- `GitHub discussion <https://github.com/AxiansITSecurity/Restsh/discussions/33>`__
- `F5 DevCentral <https://community.f5.com/kb/communityarticles/restsh-is-now-available-under-an-open-source-license/345860>`__
