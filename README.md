[comment]: <> (SPDX-License-Identifier: AGPL-3.0)

[comment]: <> (----------------------------------------------------)
[comment]: <> (Copyright © 2024, 2025, 2026)
[comment]: <> (            Pellegrino Prevete)
[comment]: <> (All rights reserved)
[comment]: <> (----------------------------------------------------)

[comment]: <> (This program is free software: you can redistribute)
[comment]: <> (it and/or modify it under the terms of the)
[comment]: <> (GNU Affero General Public License as published)
[comment]: <> (by the Free Software Foundation, either version)
[comment]: <> (3 of the License.)

[comment]: <> (This program is distributed in the hope that it)
[comment]: <> (will be useful, but WITHOUT ANY WARRANTY;)
[comment]: <> (without even the implied warranty of)
[comment]: <> (MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.)
[comment]: <> (See the GNU Affero General Public License)
[comment]: <> (for more details.)

[comment]: <> (You should have received a copy of the)
[comment]: <> (GNU Affero General Public License)
[comment]: <> (with this program.)
[comment]: <> (If not, see <https://www.gnu.org/licenses/>.)

# Ethereum Virtual Machine File System (`evmfs`)

<div
   align="center">
  <img
     src="https://raw.githubusercontent.com/themartiancompany/evmfs-data/2fb357f70c07ab25ef5c74b6558d23e63f8a26e2/evmfs.png"
     width="500"
     align="center"
  />
</div>

Reference implementations of the Ethereum Virtual Machine File System (EVMFS).

The EVMFS is the internet protocol
of the undeletable internet.

As an internet protocol EVMFS superseedes to
[HTTP](
  https://en.wikipedia.org/wiki/HTTP)
and
[HTTPS](
  https://en.wikipedia.org/wiki/HTTPS)
and so it is at their same layer in the
[OSI model](
  https://en.wikipedia.org/wiki/OSI_Model).

### Quick overview

The Ethereum Virtual Machine File System is a multi-level distributed,
network-independent, cross-network, uncensorable, undeletable,
permissionless file system running on Ethereum Virtual Machine-compatible networks.

Links pointing to the file system resources are structured in the following way:

```
evmfs://<evm-network-id>/<evmfs-contract-address>/<user-namespace>/<file-hash>
```

Files can be published by running

```bash
evmfs \
  publish \
    [files]
```

and retrieved with

```bash
evmfs \
  get \
    <uri>
```

Public file system's contracts' deployment addresses on
selected blockchain networks can be found in the 
`contracts/deployments` directory in the source
tree and are configured into the program at install time.

The file system currently has public deployments
on around 4% of all Ethereum Virtual Machine
compatible blockchains networks.

Options for user-defined deployments are discussed in
the documentation.

Extra to the command-line utility, a standalone
super simple Bash graphical interface using Zenity
has been made available in the
[evmfs-zenity](
  https://github.com/themartiancompany/evmfs-zenity)
repository.

![evmfs-zenity](
  https://github.com/themartiancompany/evmfs-zenity/blob/master/media/evmfs-get-zenity.jpg)

The EVMFS is a core component of the
[Human Instrumentality Project](
  http://www.humaninstrumentalityproject.org),
of the
[Ur](
  https://ur.humaninstrumentalityproject.org)
application store for Life and
[DogeOS](
  https://dogeos.humaninstrumentalityproject.org)
and it is a pre-requirement for the
[*OpenPGP on Ethereum*](
  https://evm-gnupg.docs.humaninstrumentalityproject.org/openpgp-on-ethereum.html)
specification and the
[*EVM Contracts Source Index*](
  https://evm-contracts-source-index.humaninstrumentalityproject.org),
which allows Ethereum clients to perform
contracts source verification on-chain natively
without using a centralized explorer service.

The EVMFS tree implementation is also known as the
[*Git on Ethereum*](
  https://evm-git.humaninstrumentalityproject.org)
specification.

### Installation

The EVMFS has been officially published on the
[Ur](
  https://ur.humanintrumentalityproject.org),
the uncensorable, distributed, permissionless
Life and DogeOS user repository and application store,
so it can be seamlessly installed by typing

```bash
ur \
  evmfs
```

Since the EVMFS is actually an Ur dependency, if
you're coming from a system not integrating
or packaging the Ur, you may want to install
a binary build from the
[Fur](
  https://fur.humaninstrumentalityproject.org),
the fallback user repository.

#### Building from source

The project can be built and installed with GNU make.

```
make
make \
  install
```

A full list of its software dependencies can be found in its
[Ur](
  https://ur.humaninstrumentalityproject.org)
uncensorable and undeletable user repository and
application store
[universal recipe](
  https://ur.man.humaninstrumentalityproject.org/UniversalRecipes.html),
hosted on the file system itself.
An HTTP mirror is provided on The Martian Company's
Github namespace on
[`themartiancompany/evmfs-ur`](
  https://github.com/themartiancompany/evmfs-ur).

The
[`evmfs.js`](
  https://github.com/themartiancompany/evmfs.js)
Javascript reference implementation, included
in the submodle at `evmfs/nodejs` can also
be installed from the
[NPM Registry](
  https://npmjs.com/package/evmfs.js)
using `npm`:

```bash
npm \
  install \
    "evmfs"
```

A mirror of the source code is available on
The Martian Company's Github on
[`themartiancompany/evmfs`](
  https://github.com/themartiancompany/evmfs).

### Documentation

EVMFS documentation in HTML format
can be consulted in HTTP on
[`evmfs.docs.humaninstrumentalityproject.org`](
  https://evmfs.docs.humaninstrumentalityproject.org).

A mirror of the documentation is published on
the
[Github pages](
  https://themartiancompany.github.io/evmfs-docs)
of the `docs` documentation source code
submodule Github mirror from The Martian Company at
[`evmfs-docs`](
  https://github.com/themartiancompany/evmfs-docs).

The static binary repository, containing logo,
screenshot and artworks is available for browsing on
[`evmfs.data.humaninstrumentalityproject.org`](
  https://evmfs.data.humaninstrumentalityproject.org)
and it's correspondent to the
[`data`](
  https://github.com/themartiancompany/evmfs-data)
submodule in the source code repository.


#### Manuals

Manual entries can be consulted using the `man`
utility and are automatically installed with the program.

```bash
man \
  evmfs
```

The program manuals can be browsed in HTML format on
[`evmfs.man.humaninstrumentalityproject.org`](
  https://evmfs.man.humaninstrumentalityproject.org).

A mirror is available on the
[Github Pages](
  https://themartiancompany.github.io/evmfs-man). 
of the `man` documentation source code
submodule Github mirror from The Martian Company at
[`evmfs-man`](
  https://github.com/themartiancompany/evmfs-man).


### Standardization

The EVMFS has been proposed both as an Ethereum standard
and as Internet standard.
You can follow the development of those processes at the
following resources:

- [Ethereum Improvement Proposal (EIP)](
    https://github.com/themartiancompany/eips/tree/evmfs/EIPS/eip-5555.md)
- [Internet Engineering Task Force (IETF) Request For Comment (RFC)](
    https://github.com/themartiancompany/evmfs-rfc)

### Donations

The authors of the EVMFS are not used to ask for donations,
but it's an euphemism to say this work is huge and foundamental
for the development of the internet, so any form of
[donation](
  https://patreon.com/tallero)
would sincerely be very much appreciated.

## License

The Ethereum Virtual File System is released under the terms of the
GNU Affero General Public License Version 3.

- [EVMFS Authors](
    AUTHORS.rst)
