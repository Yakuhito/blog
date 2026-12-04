---
layout: post
title: "A Path to Chia Hardware Wallet Support"
author: yakuhito
permalink: /a-path-to-chia-hardware-wallet-support
category: blog
section: protocols
description: "Chia community members have been asking for Ledger support for quite some time. I managed to sign Chia transactions with my Ledger, Trezor, and Tangem cards yesterday. Here's how."
original_url: https://blog.fireacademy.io/p/a-path-to-chia-hardware-wallet-support
image: /images/a-path-to-chia-hardware-wallet-support/cover.jpg
---

I managed to sign Chia transactions with my Ledger, Trezor, and Tangem cards yesterday. Here’s how.

Chia community members have been asking for Ledger support for quite some time. That being said, making a Ledger app is not easy. From what I’ve heard, the coding part is difficult just by itself. There’s limited space - Ledger Nano X has 2 MB of storage, which is advertised as being sufficient for ‘up to 100 apps’ - and very limited computing power. Within these constraints, building an application that can parse Chia transactions might not even be possible - and we haven’t even considered issues such as application verification requirements, limited screen size, and possible delays in getting support for new primitives.

If developing a Ledger app is so difficult, why not find an alternative path? To understand how that’s possible, we first need to take a step back and talk about a popular Ethereum standard.

## EIP-712

When people say “signing” in crypto, they usually refer to signing transactions. But the cryptographic primitives powering blockchains mostly allow signing \*any\* data. At some point, some websites/dApps started asking users to sign messages off-chain - the signatures would either be used for logins (i.e., proving the user owns an address) or later submitted on-chain to custom contracts.

There was, however, one big problem: users didn’t know what they were signing. They only saw a final hash - with no way to tell if they were signing into a website or approving a malicious actor to drain all their funds on another dApp. The signing requests looked like this:

<img src="/images/a-path-to-chia-hardware-wallet-support/1.png" loading="lazy" alt="Signature request before EIP-712 on Ethereum. Image taken from the ‘Motivation’ section of the EIP-712 specification" />

*Signature request before EIP-712 on Ethereum. Image taken from the ‘Motivation’ section of the EIP-712 specification*

The [EIP-712](https://eips.ethereum.org/EIPS/eip-712) standard was proposed to solve this problem by specifying a way to convert structured data into a hash to sign. Websites could then pass the structured data to wallets, which parse it and display a much nicer request to the user:

<img src="/images/a-path-to-chia-hardware-wallet-support/2.png" loading="lazy" alt="EIP-712 signature request. Image taken from the ‘Motivation’ section of the EIP-712 specification" />

*EIP-712 signature request. Image taken from the ‘Motivation’ section of the EIP-712 specification*

Most wallets currently support the EIP-712 standard (including hardware ones), which made it an interesting avenue to explore. A Chia wallet could just prompt users to sign a message to ‘prove’ they want to spend a coin in a specific way. Indeed, the [demo puzzle](https://github.com/Yakuhito/hermes/blob/ee8fbea32919a4e20453ed8f029c97bac36d6757/clsp/p2_eip712_message.clsp) I used last Friday verifies the signature of such a message on-chain. Here’s how the signing request looked like in my Tangem app:

<img src="/images/a-path-to-chia-hardware-wallet-support/3.png" loading="lazy" alt="Request for the signature needed to spend a demo coin. Note that the request contains the genesis challenge of the simulator network (‘salt’), coin id, and delegated puzzle hash." />

*Request for the signature needed to spend a demo coin. Note that the request contains the genesis challenge of the simulator network (‘salt’), coin id, and delegated puzzle hash.*

The puzzle was made to act as a replacement for the standard puzzle - meaning that hardware wallets should be able to hold CATs, NFTs, DIDs, and any other primitives we invent. Because EIP-712 is so widely supported, this approach allows integrating Chia with pretty much all wallets that support Ethereum and EIP-712.

## CHIPs

There was one critical barrier in adopting EIP-712 for Chia: Ethereum uses keccak256 for hashing EIP-712 data, while Chia relies on sha256. The keccak256 operator isn’t currently available in chialisp.

Thankfully, there is a process through wich new operators can be added: CHia Improvement Proposals (CHIPs). Community members can propose standards or operational changes, which undergo a feedback phase. Some proposals end up being withdrawn (such as the [one](https://github.com/Chia-Network/chips/pull/13) proposing a minimum transaction fee), while others pass (such as the [one](https://github.com/Chia-Network/chips/blob/main/CHIPs/chip-0035.md) defining an upgrade to the datalayer standard).

After my request, the keccak256 operator now has [an associated CHIP](https://github.com/Chia-Network/chips/pull/131) that will eventually add it to chialisp.

## What’s Next

Now that we have a clear use case, the keccak256 CHIP will proceed at full speed. Since it’s a new operator, a ‘soft fork’ will be needed, meaning nodes will need to be updated to support keccak256. In practice, this involves a transition period - typically 2-3 months - before the operator is enabled, giving farmers and other node operators time to upgrade their software.

While the CHIP process is in motion (follow it [here](https://github.com/Chia-Network/chips/pull/131)), there’s more groundwork to lay for hardware wallet integration. [Rigidity](https://github.com/Rigidity/) has been working hard on an impressive Chia SDK I’ve had the pleasure of using many times (including in this project), as well as a new wallet called Sage, which plans to support the new puzzle. This is a complex undertaking, so **if you’d like to help, consider supporting Sage development, either by donating [here](https://github.com/sponsors/xch-dev) or by spreading the word about Sage (available in beta [here](https://github.com/xch-dev/sage/))**.

## Special Thanks

- [Julie](https://blog.bbjubjub.fr/) for first suggesting using EIP-712 [in this thread](https://x.com/0xbbjubjub/status/1792566358548345276) with me. The previous solution involved signing ‘fake’ Ethereum transactions and was much more convoluted.

- CNI for going through with my CHIP request even tho it wasn’t clear if the idea would work or how it would work (the latter being a communication problem on my side).

- [Rigidity](https://github.com/Rigidity/) and Indigo for quickly getting keccak256 PRs set up, thus enabling the development environment I needed. Also for going through the softfork operator with me.


