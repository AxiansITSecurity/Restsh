# Changelog

This is the changelog for Restsh.

***

## v4.7.0 - not yet released

This version renames the F5OS-A module to F5OS.

- General
    - Feat: Add curl option to enforce HTTPS
    - Upd: Curl - do not retry all errors, add enforce option
    - Upd: `MO_F5_AS3_INCLUDE_DECLARATION` expands now also variable values starting with `CI_`
- Axians Automation Framework
    - Feat: `aafw.pipeline.start.task.certreport`
    - Feat: `aafw.pipeline.start.task.f5caimport`
    - Feat: `aafw.pipeline.start.task.f5-system-scanner`
- Certificates
    - Feat: `cert.bundle.count` - Counts the number of certificates in a bundle.
    - Feat: `cert.bundle.includes` - Checks if certificates are included in a bundle by SHA1 fingerprint.
    - Upd: `cert.bundle.show` - Use `openssl x509 -multi`
    - Upd: `cert.x509.show` - Show SAN
- F5 TMOS Module
    - Feat: LTM Pool management
        - `f5.ltm.pool.clone`
        - `f5.ltm.pool.create`
        - `f5.ltm.pool.delete`
        - `f5.ltm.pool.get`
        - `f5.ltm.pool.modify`
    - Feat: Certificate reporting
        - Feat: `f5.sslreport.cert` - Reports all certificates with expiration date
        - Upd: `f5.cert.expire` - Add option for markdown output
        - Upd: `f5.sslreport.generate` - Add certificate expiration report
    - Feat: `f5.device.reboot` - Add MCP force reload option
    - Feat: Support for Bundle Manager
        - `f5.cert.bundle-manager.get`
        - `f5.cert.bundle-manager.list`
        - `f5.cert.bundle-manager.update-now`
    - Feat: `f5.log.apm`, `f5.log.asm`, `f5.log.ltm`
    - Feat: List ASM signatures
        - `f5.asm.signatures.get` - Get details of a signature by its signatureID
        - `f5.asm.signatures.list` - Lists signatures filtered by signatureID, name or CVE
    - Feat: `f5.asm.policy.export.all`
    - Feat: `f5.system-scanner` - [https://my.f5.com/manage/s/article/K000160515](https://my.f5.com/manage/s/article/K000160515)
    - Upd: `f5.asm.policy.export` - Add format extension if filename was not defined
    - Upd: `f5.cert.csr.create` - Use secp384r1 as default if ec-private key type is set
    - Upd: `f5.ltm.pool.list` - Add option to print member IPs
    - Upd: `f5.version` reports now build version too
    - Upd: `f5.asm.signatureset.filter.modify` - Remove workaround for bug id 1980601
- F5OS Module
    - Renamed from `f5osa` to `f5os`
    - Feat: VLAN management
        - `f5os.vlan.create`
        - `f5os.vlan.delete`
        - `f5os.vlan.list`
- GitLab Module
    - Feat: New repository file management functions
        - `gitlab.repository.file.delete`
        - `gitlab.repository.file.get`
        - `gitlab.repository.file.metadata`
        - `gitlab.repository.file.update`
    - Feat: `gitlab.project.job_token_scope.push` - Support "Allow cross-project Git push requests from allowlisted projects"
    - Feat: `gitlab.project.pipeline.trigger` - Trigger a pipeline with a CI_JOB_TOKEN or pipeline trigger token
    - Upd: `gitlab.project.create` - Create project by full path
- MyF5 Module (Experimental)
    - Feat: `myf5.downloads.get.tmos.iso`
    - Upd: Add show links options to `myf5.downloads.get.as3` and `myf5.downloads.get.do`
    - Upd: Remove default App ID and Usage Key - use the values from the MyF5 API Catalog documentation

***

## v4.6.2 - 2026-11-17

No changes

***

## v4.6.1 - 2026-10-06

- General
    - Fix: `MO_F5_AS3_INCLUDE_DECLARATION` - print errors to STDERR
- GitLab Module
    - Feat: Improve pagination support
    - Fix: Pagination is 1-indexed and max per page is 100

***

## v4.6.0 - 2026-09-18

This version introduces the MyF5 API module.

- General
    - Feat: Add `restsh.util.print_formated` to pretty print json with plain text fallback
    - Feat: Add `restsh.util.print_formated_err` to pretty print json with plain text fallback as error
    - Doc: Add more tutorials
    - Upd: Pad output of `KV`
- Axians Automation Framework
    - Feat: `aafw.art.template.list` - Lists all Application Ready Templates
    - Feat: `aafw.pipeline.start.f5update`
    - Feat: `aafw.pipeline.start.task.sysdb`
    - Feat: `aafw.pipeline.start.task.f5-system-scanner`
    - Upd: Remove obsolete TASK_HOST option from `aafw.pipeline.start.do`
- Certificate Module
    - Feat: Add support for ML-DSA algorithm for key handling
    - Feat: New commands
        - `cert.bundle.verify`: Verifies a certificate bundle against itself.
        - `cert.key.info`: Shows the public key type
        - `cert.key.public.verify`: Check public key consistency
        - `cert.x509.create`: Creates a self-signed certificate
        - `cert.x509.fingerprint`: Prints the sha256 fingerprint of the certificate.
    - Upd: Remove `<alg>` parameter where possible
- GitLab Module
    - Feat: `gitlab.group.exists`
    - Feat: `gitlab.project.create` - Add default project settings
    - Feat: `gitlab.project.schedules.state`
    - Feat: `gitlab.project.job_token_scope.push`
    - Feat: Group access token management
        - `gitlab.group.access_token.create`
        - `gitlab.group.access_token.list`
        - `gitlab.group.access_token.revoke`
        - `gitlab.group.access_token.rotate`
    - Feat: Project access token management
        - `gitlab.project.access_token.create`
        - `gitlab.project.access_token.list`
        - `gitlab.project.access_token.revoke`
        - `gitlab.project.access_token.rotate`
    - Upd: `gitlab.project.schedules.list` - Add ref to list
    - Fix: `gitlab.mr.automerge`, `gitlab.mr.merge` - Get SHA of the merge request, this is required since GitLab 19.2.
- F5 TMOS Module
    - Feat: Route Domain management
        - `f5.net.route-domain.create`
        - `f5.net.route-domain.delete`
        - `f5.net.route-domain.get`
        - `f5.net.route-domain.list`
    - Feat: `f5.sys.snmp.user.create` - Add options for authentication and privacy protocol
    - Feat: `f5.ltm.vs.list` - Shows enabled state and description
    - Feat: `f5.ltm.vs.list.state` - Like `f5.ltm.vs.list` but with availability state
    - Feat: `f5.sslreport.generate` - Add option to create markdown report
    - Feat: Support of the new [declarative API](https://techdocs.f5.com/en-us/bigip-21-1-0/big-ip-declarative-api.html) (Experimental)
        - `f5.declared.app.declare` - Create or update an app
        - `f5.declared.app.get` - Get the app declaration
        - `f5.declared.app.list` - Lists all app declarations
        - `f5.declared.app.remove` - Removes an app declaration
    - Feat: Partition management
        - `f5.partition.create`
        - `f5.partition.delete`
        - `f5.partition.list`
    - Feat: tmsh script management
        - `f5.cli.script.create`
        - `f5.cli.script.delete`
        - `f5.cli.script.get`
        - `f5.cli.script.list`
        - `f5.cli.script.run`
        - `f5.cli.script.update`
    - Feat: New and reworked functions for software and volume management
        - `f5.software.hotfix.install`
        - `f5.software.hotfix.list`
        - `f5.software.image.delete`
        - `f5.software.image.download`
        - `f5.software.image.install`
        - `f5.software.image.list`
        - `f5.software.image.upload`
        - `f5.software.volume.activate`
        - `f5.software.volume.active`
        - `f5.software.volume.cpcfg`
        - `f5.software.volume.delete`
        - `f5.software.volume.list`
    - Upd: `f5.sys.service.restart` - Add workaround for httpd restart
    - Upd: `f5.asm.live-update.list` - Add option to hide previously installed updates
    - Upd: `f5.cluster.traffic-group.masquerade.set` - Add check for invalid MACs for F5OS
    - Upd: `f5.sys.snmp.user.delete` - Support fullPath
- F5OS-A Module
    - Feat: Enhanced tenant management
        - Add `f5osa.tenant.create`
        - Add `f5osa.tenant.delete`
        - Add `f5osa.tenant.get`
        - Add `f5osa.tenant.state`
        - Add `f5osa.tenant.image.list`
    - Feat: Dockerized services management
        - Add `f5osa.service.list`
        - Add `f5osa.service.restart`
- MyF5 Module: New module for the MyF5 API (Experimental)
    - Feat: Generic download functions
        - Add `myf5.downloads.metadata`
        - Add `myf5.downloads.product`
        - Add `myf5.downloads.product.containers`
        - Add `myf5.downloads.product.families`
        - Add `myf5.downloads.product.files`
        - Add `myf5.downloads.product.lines`
        - Add `myf5.downloads.product.links`
    - Feat: `myf5.downloads.get.as3` - Download latest or specific AS3 version
    - Feat: `myf5.downloads.get.do` - Download latest or specific DO version

***

## v4.5.2 - 2026-07-27

- F5 TMOS Module
    - Fix: `f5.ltm.clientssl.list` - List certificate

***

## v4.5.1 - 2026-06-29

- Certificate Module
    - Fix: `cert.csr.pubkey.hash` - Print correct hash
    - Fix: `cert.x509.pubkey.hash` - Print correct hash
- GitLab Module
    - Fix: `gitlab.group.clone` - Run fetch before pull to update a local repository

***

## v4.5.0 - 2026-05-26

This is the first version that is released under GPL-3.0-or-later.

Restsh is only compatible with Bash 5 or newer and checks the Bash version now on startup.

- General
    - Feat: Support proxy authentication
    - Feat: Add `restsh.passphrase`
    - Feat: Add `restsh.util.check.string` to validate values like names, ids, etc.
    - Feat: Add `restsh.util.check.filename` to validate values like filenames and paths
    - Feat: Add `restsh.util.check.uint` to validate unsigned integer values
    - Feat: Add `restsh.util.check.bool` to validate boolean values (true, false)
    - Feat: Add `restsh.util.jsonencode`
    - Feat: Add `f5.device.reboot`
    - Upd: Centralize module files in modules folder
    - Upd: Add restsh.setup alias
    - Upd: `restsh.util.setvar` - Add check for valid filenames
    - Upd: `restsh.util.setvars` - Add warning for invalid filenames
    - Upd: Documentation
    - Upd: Revised Mustache Template Engine
    - Upd: `XARGS` - do not run command with empty argument
    - Fix: F5 Token Authentication - Token renewal
- Axians Automation Framework
    - Feat: `aafw.art.new` - Support iRule Framework configuration
    - Feat: `aafw.pipeline.start.task.cluster`
    - Feat: `aafw.pipeline.start.task.liveupdate`
    - Feat: `aafw.pipeline.start.task.asmtemplates`
- Certificate Module
    - Feat: `cert.csr.pubkey`
    - Feat: `cert.csr.pubkey.hash`, `cert.key.public.hash`, `cert.x509.pubkey.hash` - Print SHA256 hash of public keys
- F5 TMOS Module
    - Feat: `f5.sys.license`
    - Feat: `f5.asm.policy.exists`
    - Feat: `f5.asm.template.update`
    - Feat: `f5.asm.entity.filetypes.remove`
    - Feat: `f5.asm.entity.urls-allowed.add`, `f5.asm.entity.urls.remove`
    - Feat: `f5.asm-live-update.check` - Add wait option
    - Feat: `f5.asm.live-update.file.cleanup`
    - Feat: `f5.asm.live-update.file.download`
    - Feat: `f5.asm.live-update.stage`
    - Feat: `f5.asm.policy.signatureset.remove`, `f5.asm.policy.signatureset.getid`
    - Feat: `f5.botdefense.profile.delete`
    - Feat: `f5.ltm.clientssl.delete`
    - Feat: `f5.net.selfip.delete`
    - Feat: `f5.net.vlan.delete`
    - Feat: `f5.cluster.traffic-group.masquerade.set`
    - Upd: `f5.cert.expire` - Add option to not fail on expired certificates
    - Upd: `f5.device.cert.reset` - Add required options for old cert/key name
    - Upd: `f5.ltm.datagroup.internal.list` - Add option for raw json output
    - Upd: `f5.ltm.datagroup.internal.create`, `f5.ltm.datagroup.internal.update` - Add option for CSV separator
    - Upd: `f5.run` - Add option to run command in background
    - Fix: `f5.asm.template.import` - Delete uploaded file after import
    - Fix: `f5.device.cert.install` - Always use `server.crt` and `server.key` as current certificate-key-pair
    - Fix: `f5.ltm.vs.modify` - Use fullPath to modify the VS
    - Del: Removed support for F5 deprecated telemetry streaming
- GitLab Module
    - Feat: `gitlab.project.get`, `gitlab.project.exists`
    - Feat: `gitlab.repository.file.add`
    - Feat: `gitlab.group.path`, `gitlab.project.path`
    - Feat: `gitlab.group.purge`, `gitlab.project.purge` - Purges a project/group (delete and permanently delete in one step)
    - Feat: `gitlab.group.move`, `gitlab.group.rename`
    - Feat: `gitlab.runner.delete`
    - Feat: `gitlab.branch.exists`
    - Upd: `gitlab.group.create` - support 'group/subgroup` as name
    - Upd: `gitlab.group.delete`, `gitlab.project.delete` - Support id's

***

## v4.4.1 - 2026-03-24

- F5 TMOS Module
    - Fix: `f5.asm.policy.audit` - fail if policy does not exists
    - Fix: `f5.asm.event.list` - Always define filter
- GitLab Module
    - Fix: Define and use GITLAB_TASK_CHECK_INTERVAL and GITLAB_TASK_TIMEOUT
    - Fix: Handle more pipeline states in `gitlab.project.pipeline.latest.wait` and `gitlab.project.pipeline.start`

***

## v4.4.0 - 2026-02-04

- General
    - Feat: `restsh.util.var.decrypt` - Decrypts a variable or fetches it from HashiCorp Vault in place.
    - Upd: `restsh.util.setvar` sets array variables now only with `ARRAY_` prefix.
    - Fix: `aafw.pipeline.start.task.asmsettings` - Do not default sync
- Axians Automation Framework
    - Feat: `aafw.pipeline.start.task.f5custom`
    - Feat: `aafw.pipeline.start.task.asmsignaturesets`
    - Upd: `aafw.art.new` - Add option to not rename variables.
    - Upd: `aafw.cert.new` - Add option for custom certificate settings.
    - Upd: `aafw.project.new` - Add option to define default project settings file.
- F5 TMOS Module
    - Feat: `f5.asm.signatureset.filter.modify`
    - Feat: `f5.cluster.device-groups.sync-failover`
    - Feat: `f5.ucs.create` - Add option to encrypt backup
    - Feat: `f5.cert.pkcs12.import` - Import a PKCS12 file
    - Feat: `f5.device.cert.reset`
    - Upd: `f5.asm.signatureset.create`, `f5.asm.signatureset.modify` - Add option for template
    - Upd: `f5.device.cert.install` - Wait for httpd restart
    - Upd: `f5.sys.datagroup.external.download` - Use options=-hidden to get the cache path for the file
    - Fix: `f5.run` - Quoting issues
    - Fix: `f5.asm.template.export` - Allow filepath for export
    - Fix: `f5.ucs.create` - Handle VALIDATING status
- GitLab Module
    - Feat: `gitlab.group.variable.export`, `gitlab.group.variable.import`, `gitlab.project.variable.export`, `gitlab.project.variable.import`
    - Feat: `gitlab.group.projects.recursive` - Recursive project list
    - Upd: `gitlab.project.create` - Add option for default branch

***

## v4.3.0 - 2025-11-10

This version removes support for F5 Next and adds initial support for F5OS-A.

- General
    - Feat: Add `restsh.setup`
    - Feat: Add support for HTTP HEAD
    - Feat: Support for HashiCorp Vault
    - Feat: `cert.key.verify`, `cert.x509.check`
    - Feat: `restsh.util.array.string`
    - Feat: `restsh.util.check.isvarname`
    - Feat: `echo_verbose`
    - Upd: `cert.bundle.split` - add silent option and do not create empty files
    - Upd: Enable certificate checking in distributed configuration files as default.
- Axians Automation Framework
    - Feat: `aafw.art.new` - Deploy an Application Ready Template
    - Feat: `aafw.cert.new` - Deploy a new certificate
- F5 TMOS Module
    - Feat: Allow setting explicit certificate name <> CN
        - `f5.cert.csr.create`, `f5.csr.create-from-key`
    - Feat: SNMPv3 user management
        - `f5.sys.snmp.user.create`, `f5.sys.snmp.user.delete`, `f5.sys.snmp.user.list`
    - Feat: `f5.cert.get`, `f5.cert.export`, `f5.cert.key.export`
    - Feat: `f5.asm.signatureset.attacktypes`, `f5.asm.signatureset.filter.create`
    - Feat: `f5.net.vlan.create`
    - Feat: `f5.net.selfip.create`, `f5.net.selfip.list`
    - Feat: APM package management
        - `f5.apm.client.delete`, `f5.apm.client.list`
        - `f5.apm.epsec.delete`, `f5.apm.epsec.delete.all`, `f5.apm.epsec.list`
    - Fix: `f5.auth.token.extend` - Define timeout
- F5OS-A support - Login and token management, backup and file management.
    - Login: `f5osa.auth.token.get`, `f5osa.auth.token.renew`
    - General: `f5osa.version`, `f5osa.tenant.list`
    - Backup: `f5osa.backup.create`, `f5osa.file.download`, `f5osa.file.delete`, `f5osa.file.list`
- GitLab Module
    - Feat: Support archived projects
        - `gitlab.project.archive`
    - Feat: `gitlab.runner.jobs`
    - Feat: `gitlab.project.history`
    - Feat: `gitlab.project.pipeline.path`, `gitlab.project.pipeline.latest.wait`
    - Feat: `gitlab.branch.delete`
    - Feat: Support marked for deletion for projects: `gitlab.project.restore`, `gitlab.project.delete`
    - Feat: `gitlab.project.move`, `gitlab.project.rename`, `gitlab.project.fork`
    - Feat: User management functions
        - For groups: `gitlab.group.member.add`, `gitlab.group.member.list`, `gitlab.group.member.modify`, `gitlab.group.member.remove`
        - For projects: `gitlab.project.member.add`, `gitlab.project.member.list`, `gitlab.project.member.modify`, `gitlab.project.member.remove`
    - Upd: `gitlab.branch.new` renamed to `gitlab.branch.create`

***

## v4.2.1 - 2025-08-04

- Feat: Manage job token scopes for projects: `gitlab.project.job_token_scope.allowlist.add`, `gitlab.project.job_token_scope.allowlist.list`, `gitlab.project.job_token_scope.allowlist.remove`
- Feat: Support live-update schedules: `f5.asm.live-update.schedule.list`, `f5.asm.live-update.schedule.set`
- Feat: Support masked_and_hidden and protected CI/CD-Variables
- Upd: `f5.asm.signatureset.list` lists all signature sets as default
- Upd: Support groups marked for deletion: `gitlab.group.delete`, `gitlab.group.restore`
- Fix: Export RESTSH_SECRET after reading it from file
- Fix: `f5.file.size` return 1 if file does not exist

***

## v4.2.0 - 2025-07-14

- Feat: Add `f5.asm.event.get`, `f5.asm.event.list`, `f5.asm.event.report`
- Feat: Add `f5.asm.live-update.check`, `f5.asm.live-update.file.list`, `f5.asm.live-update.file.remove`, `f5.asm.live-update.file.upload`, `f5.asm.live-update.install`, `f5.asm.live-update.list`, `f5.asm.live-update.status`
- Feat: Add `f5.botdefense.profile.create`, `f5.botdefense.profile.get`, `f5.botdefense.profile.list`, `f5.botdefense.profile.update`
- Feat: Add `f5.botdefense.whitelist.add`, `f5.botdefense.whitelist.batch`, `f5.botdefense.whitelist.list`, `f5.botdefense.whitelist.remove`, `f5.botdefense.whitelist.update`
- Feat: Add `f5.botdefense.override.add`, `f5.botdefense.override.batch`, `f5.botdefense.override.list`, `f5.botdefense.override.remove`, `f5.botdefense.override.update`
- Feat: Add `f5.asm.policy.signature.list`
- Feat: Pressing `Ctrl`+`h` shows the help of current command
- Feat: More options for `restsh.check.http-header`
- Feat: Support folders with configuration files
- Upd: `f5.cert.bundle.import` - Add option to set name
- Upd: Improved autocompletion for REST commands

***

## v4.1.0 - 2025-04-25

- Feat: Optional integration of [Atuin](https://atuin.sh/)
- Feat: Add `f5.net.dns-resolver.add`, `f5.net.dns-resolver.delete`, `f5.net.dns-resolver.get`, `f5.net.dns-resolver.list`, `f5.net.dns-resolver.modify`
- Feat: Use `RESTSH_CUSTOM_ENV` environment variable to source a custom file from `restsh.init`
- Feat: Add `gitlab.project.schedules.create`, `gitlab.project.schedules.delete`, `gitlab.project.schedules.get`, `gitlab.project.schedules.list`, `gitlab.project.schedules.start`
- Feat: Add `gitlab.group.id`, `gitlab.project.id`, `gitlab.group.subgroups`
- Feat: Support pagination for GitLab list functions
- Feat: Add `f5.ltm.pool.list`
- Feat: Add `f5.net.vlan.list`, `f5.net.trunk.list`
- Feat: Add `f5.cluster.traffic-group.ha-group.set`
- Feat: Add `f5.sys.ha-group.create`, `f5.sys.ha-group.delete`, `f5.sys.ha-group.get`, `f5.sys.ha-group.list`
- Feat: Add recursive option to `restsh.util.setvars`
- Feat: Add `f5.device.disable-setup`, `f5.device.dns.set`
- Feat: Add `f5.pkg.list`, `f5.pkg.uninstall`
- Feat: Add `f5.password.change.admin`, `f5.password.change.root`
- Feat: Add `f5.do.get`, `f5.do.get.id`, `f5.do.reset`
- Feat: Add `f5.device.cert.check`, `f5.device.cert.csr.create`, `f5.device.cert.install`
- Feat: Add `f5.sys.snmp.disable`
- Feat: Add `aafw.pipeline.start.task.axscripts`
- Feat: Allow encrypted variables in `restsh.util.setvar` for simple variables
- Feat: Add `gitlab.project.clone`
- Feat: Add `gitlab.project.pipeline.jobs`, `gitlab.project.pipeline.variables`, `gitlab.project.pipeline.latest`, `gitlab.project.pipeline.latest.jobs`
- Feat: Add wait options for `gitlab.project.pipeline.start`
- Feat: Add `gitlab.project.job.log`, `gitlab.project.job.artifact`, `gitlab.project.job.cancel`, `gitlab.project.job.erase`, `gitlab.project.job.retry`, `gitlab.project.job.start`
- Upd: Support subPath for `f5.sys.ifile.create`, `f5.sys.ifile.delete`, `f5.sys.ifile.download`, `f5.sys.ifile.update`
- Upd: `f5.cert.bundle.import` add option to not add suffix
- Upd: Add branch option to `gitlab.project.pipeline.list`
- Upd: Add `Accept` Header to HTTP-Requests.
- Upd: `aafw.group.clone` supports pull for existing repositories and is renamed to `gitlab.group.clone`
- Upd: Add automerge option to `gitlab.mr.create`

***

## v4.0.2 - 2025-04-17

- Fix: MO_F5_AS3_INCLUDE_DECLARATION - support empty arrays
- Fix: MO_F5_AS3_INCLUDE_DECLARATION - Array values with spaces are incorrectly splited
- Fix: MO_INCLUDE_JSON_ENCODE
- Fix: MO_INCLUDE_* - handle undefined second argument
- Fix: MO_CSV_GET_ENTRY_OR_DEFAULT - print default

***

## v4.0.1 - 2025-04-03

- Fix: `restsh.util.json_validate` mark correct line
- Fix: `scm.csr.sign` enforce required arguments
- Fix: Do not add default CERT_CI_STAGE

***

## v4.0.0 - 2025-03-10

- Feat: Add `f5.as3.info`, `f5.do.info`, `f5.ts.info`
- Feat: Add support for Declarative Onboarding pipeline
- Feat: Add `f5.asm.policy.signatureset.attach`, `f5.asm.policy.signatureset.list`
- Feat: Add KV utility to display key/value pairs
- Feat: Add `f5.asm.policy.new` to create a new policy from a template
- Feat: `f5.cluster.config-sync` add force overwrite option
- Feat: Add `f5.cluster.getstandby` and `f5.cluster.setstandby`
- Feat: Add initial test suite
- Feat: Add Mustache functions `MO_BASE64URL`, `MO_INCLUDE_BASE64URL`, `MO_IP_RANGE()`
- Feat: Add `restsh.util.base64url`
- Feat: Add `restsh.util.check.varnotempty`
- Feat: Add `aafw.pipeline.start.task.backup`, `aafw.pipeline.start.task.pkg`, `aafw.pipeline.start.task.signaturestaging`, `aafw.pipeline.start.task.asmsettings`
- Feat: Add `RESTSH_INIT_CMD` add defaults for F5, Next, GitLab and SCM
- Feat: Add `f5.version`, `f5.status`, `gitlab.version`
- Feat: Add `gitlab.mr.close`, `gitlab.mr.create`, `gitlab.mr.list`, `gitlab.mr.automerge`, `gitlab.mr.merge`
- Feat: Add `restsh.check.http-header`
- Feat: Add `gitlab.branch.new`, `gitlab.branch.list`
- Feat: Add branch protection options to `aafw.project.new`
- Feat: Add `gitlab.branch.protect.list`, `gitlab.branch.protect.set`, `gitlab.branch.protect.delete`
- Feat: Add skeleton variables for `aafw.project.new`
- Feat: Add `restsh.util.askpass`
- Feat: Add `restsh.util.isencrypted`
- Feat: Add `restsh.util.trim`
- Feat: Add `f5.ltm.vs.lb-detail` to show loadbalancing details of a virtual server
- Feat: Support path as alternative for id for GitLab groups and projects
- Feat: Add `gitlab.project.pipeline.list`, `gitlab.project.pipeline.start`
- Feat: Add `gitlab.project.variable.delete.all`
- Feat: Add `aafw.pipeline.start.as3`, `aafw.pipeline.start.cert`, `aafw.pipeline.start.waf`
- Feat: Add support for OpenAPI-File to `f5.asm.policy.import`
- Feat: Add support for Declarative Onboarding: `f5.do.declare` and `f5.do.status`
- Feat: Add option to enforce signatures to `f5.asm.policy.declare` and `f5.asm.policy.import`
- Feat: Add option to not apply policy to: `f5.asm.policy.declare`, `f5.asm.policy.import`, `f5.asm.signaturestaging.disable`, `f5.asm.signaturestaging.enforce`, `f5.asm.openapi.import`
- **Breaking:** Rename `f5.as3.install` to `f5.pkg.install` and add support for DO and TS
- **Breaking:** `f5.asm.policy.import` overwrites the policy with same name

***

## v3.0.3 - 2025-04-03

- Fix: Option parsing in `gitlab.group.variable.update` and `gitlab.project.variable.update`

## v3.0.2 - 2025-03-10

- Fix: max_json_policy_size is in KB
- Fix: `restsh.util.declare.var` use declare
- Fix: `restsh.util.parseoutput` use argument
- Fix: `f5.asm.entity.whitelist-ips.remove` use correct argument
- Fix: `f5.ltm.datagroup.internal.delete` assign FULLPATH

***

## v3.0.1 - 2025-02-14

- Fix: `f5.ltm.datagroup.internal.delete`
- Fix: Do not overwrite global FILENAME variable in `f5.file-transfer` functions

## v3.0.0 - 2025-01-20

- Feat: Support of AES256 encrypted `RESTSH_TOKEN_VALUE`
- Feat: Add `f5.asm.signatureset.get`
- Feat: Add `restsh.util.eval_stage_var`
- Feat: Add `f5.sys.db.get`, `f5.sys.db.list` and `f5.sys.db.modify`
- Feat: Add `f5.sys.service.get`, `f5.sys.service.list` and `f5.sys.service.restart`
- Feat: Add `f5.asm.advanced-settings.getid`
- Feat: Add `-f <filter>` argument to HTTP methods to filter output with jq
- Feat: Add `gitlab.group.projects`
- Feat: Add `gitlab.group.variable.copy` and `gitlab.project.variable.copy`
- Feat: Add `gitlab.group.variable.delete.all`
- Feat: Add `restsh.pwgen`
- Feat: Add module for Axians Automation Framework: `aafw`
    - Groups: `aafw.group.clone`, `aafw.group.new`
    - Projects: `aafw.project.init.as3`, `aafw.project.init.cert`, `aafw.project.init.tasks`, `aafw.project.init.waf`, `aafw.project.new`
- Feat: Add `restsh.util.uc` and `restsh.util.lc` helper
- Feat: Manage GitLab Runners: `gitlab.runner.create`, `gitlab.runner.list`
- Upd: Improve autocompletion
- Fix: Install pandoc in Docker Image
- Fix: Add feature detection for curl option "--retry-all-errors" supported since curl version 7.71.0
- Fix: `cert.key.create` for encrypted ec private keys
- Fix: Return codes for some scripts
- Fix: `f5.asm.policy.audit` support scientific notation for timestamps
- Fix: `f5.sslreport.generate` use correct options for column and pandoc
- Fix: `restsh.util.setvar` declare empty arrays

***

## v2.0.0 - 21.10.2024

- Note: Not setting `RESTSH_MODULES` is now deprecated.
- Feat: Support of AES256 encrypted `RESTSH_PASS` and `SCM_SECRET`
- Feat: Add `restsh.util.encrypt`, `restsh.util.decrypt`
- Feat: Management for GitLab Project CI/CD Variables
- Feat: Resolve variables in `gitlab.group.variable.batch` for value
- Feat: Support "-h" help option for all functions
- Feat: Add `f5.cluster.standby`
- Feat: Add `f5.asm.policy.unused`
- Feat: Add `restsh.util.check.isnumber`
- Feat: Add `gitlab.group.delete`
- Feat: Add `gitlab.project.delete`
- Feat: Add JQE - jq exits with 1 on null or false
- Upd: Add retry to get task status from F5
- Fix: `entity.urls-allowed.json`
- Fix: Migrate `f5.cluster.setactive` to lib
- Fix: Use correct API endpoint for `f5.as3.app.remove`

***

## v1.1.0 - 11.09.2024

- Feat: Add `f5.asm.advanced-settings` functions
- Feat: Sectigo Cert Manager Integration
- Feat: More complete F5 REST API autocompletion
- Feat: Overhaul private key management
- Feat: Overhaul CSR management
- Feat: Add `f5.cert.expire`

***

## v1.0.0 - 01.08.2024

- Feat: Add certificate csr and key functions
- Feat: Add F5 cluster functions
- Feat: Add option to enable only specific modules
- Upd: Add more REST API endpoints for F5
- Upd: Improve http error reporting
- Upd: `restsh.util.setvar` exports arrays now with ARRAY_ prefix
- Fix: Return only last value in MO_CSV_GET_LAST
