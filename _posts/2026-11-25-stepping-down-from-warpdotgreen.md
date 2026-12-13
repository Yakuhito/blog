---
title: "Stepping Down from warp.green"
author: yakuhito
layout: post
permalink: /stepping-down-from-warpdotgreen
image: /images/warpdotgreen.png
category: blog
description: "A detailed story of the warp.green project, paired with the announcement that I am stepping down after nearly 3 years of building it and acting as its lead validator. I am incredibly proud of what we achieved, and deeply thankful to everyone who had a role in helping the project."
section: protocols
series: warpgreen
last_modified_at: 2026-12-13
---
**TL;DR**: I am stepping down after nearly 3 years of building warp.green and acting as its lead validator. The protocol will continue thanks to an amazing team of validators and the generous support of Chia Network, Inc., who will take over administrative duties. I am incredibly proud of what we achieved, and deeply thankful to everyone who had a role in helping the project.


The protocol will always have a place close to my heart due to its story - one of perseverance and unprecedented ecosystem collaboration. As part of this announcement, it felt right to write down the protocol's journey, which has been largely shared through X Spaces and scattered Discord/Keybase messages until now.

## Early Beginnings

I first met with Chia Network, Inc. (CNI) to talk about their Chia-Ethereum bridge initiative in January 2024. Up until that point, I - like all other community members - only knew they were exploring the idea. Needless to say, I was incredibly excited to be involved in the project, and even more so when I was offered the role of lead validator (likely because of [TibetSwap](https://blog.kuhi.to/so-long-and-thanks-for-all-the-trades)). Less than a week later, I received access to CNI's bridge repository and started analyzing it right away.

By that point, work had gone into the bridge, and it took me some time to digest everything. I thought some architectural choices made the bridge quite hard to operate for validators, and, on January 22, I proposed a new design that would simplify that while making it possible for additional apps to be built on top of the protocol (which came in handy later). Over the weekend, I had also drafted rough code (Chialisp puzzles, Solidity contracts, and some tests) to showcase the new architecture. This design would separate the bridge into 2 parts: a general cross-chain message protocol and a bridge app on top of it. I believe [this article](https://xch.today/2024/05/10/warp-green-updates-bridge-sneak-peek-and-developer-docs/) put it very nicely:

> warp.green itself is a cross-chain messaging protocol to allow sending messages between blockchains (e.g., Eth/Base to Chia and vice versa). The ability to communicate between two chains in a secure and verifiable way is the core enabler of a bridge - in other words, a bridge needs an oracle to dictate what action should be taken on either side and warp.green is that oracle.
> 
> A bridge itself is an app that integrates the warp.green protocol. Initially there will be two bridge apps available at launch but other apps could be built in the future leveraging the same protocol for other use cases.

We quickly decided to adopt the new design, which, with minor modifications, is what powers warp.green today. You can see the (later updated) presentation [here](https://pitch.com/v/xch-eth-portal-bridge-y86rsw) (and, if you want more information, [the documentation](https://docs.warp.green/developers/introduction) ([GitHub](https://github.com/warpdotgreen/docs)) includes FAQs, guides, and information on protocol design). A few days later, a group with Andreas (from MintGarden), dns (from dexie), people from CNI, and me was created to help with the project. This group provided great feedback that improved the design, as well as all other aspects of getting the bridge online (see below).

In those days, it was still unclear what my role was, as the lead validator was supposed to take over after the code had been finished and tested. We were told that other internal projects were waiting for the bridge to launch, and that the protocol should be ready for high USD volume from the get-go, so we wanted to get everything up and running as soon as possible (while not compromising on other aspects). I kept working on the code intensively (yes, including evenings, nights, and weekends), which allowed for very quick progress.

On February 26, the first successful transfer of ETH from Sepolia to Chia testnet (and back) was settled on-chain.

I implemented the protocol and interface from scratch, and I'd estimate I authored >95% of the code powering warp.green, with almost all (if not all) lines written by hand (and not by early 2024 LLMs) given that it handles user funds. The two other biggest contributions were Toucan's UI polish (giving warp the UI you see today) and dns' external monitoring tool (more on that below). I should also mention the warp.green logo, which is the result of a community contest that [SlowestTimelord (stl) won](https://x.com/warpdotgreen/status/1777376668593574292). While much of the interface was already planned out, I believe this logo gave the UI a lot of the personality it has today.

## Validator Selection

Around this period, the group also turned into the validator selection committee - getting the technology side right is only one part of building such a protocol, as most bridges fail due to the human side (validator keys getting compromised). As such, the selection procedure was the result of a lot of research, as well as reflecting thoroughly on what qualities make for a good validator. The feedback of the selection committee on my proposed questions and process was essential. 

On February 28, I had the pleasure of opening applications via a [guest post on the Chia blog](https://www.chia.net/blog/chia-bridge-validator-applications-now-open/), which provided a background on bridges and a call for applications. To give you an idea, the [listed expectations](https://docs.google.com/document/d/18_Gfrnf4No0Sgek8YmlJ-e1A9oVOuuBpeGKyn3oI2vo/edit?tab=t.0) from a validator included running nodes for all networks + a Nostr relay, high operational security (validators are high-value targets), fast incident response, and handling legal/tax aspects. The main selection criteria, also listed in the document, were technical proficiency, availability, and trust.

To be considered, candidates had to complete an application form. I've put a copy of it [here](https://forms.gle/yf5SWGAHNeCQYs9E9) - my favorite question was, "Why should you be trusted as a validator?"

The community response was incredible, with us receiving nearly 50 great applications. Out of these, the committee selected 25 finalists, whom we interviewed in order to both get to know them better and answer any questions about the project. I led the majority of meetings and took notes on each one. It was a busy - but very exciting - two weeks.

## Validators

On April 3, 2024, decision emails were sent out to the selected validators. As I've said many times before, we were all surprised by the incredible interest from the community, and selecting the final set was not an easy decision - we had to say 'no' to many great teams.

The final validator set is the group of amazing teams best equipped with the skills necessary to keep the bridge running securely. The starting mainnet configuration was (in case you're wondering - the ordering is practically arbitrary and based on the sequence in which the teams responded to one of my requests to generate their keys):
 - Validator 0: yakuhito from TibetSwap & FireAcademy.io (me)
 - Validator 1: Bufflehead (The dexie Team)
 - Validator 2: The SpaceTime Team
 - Validator 3: The SpaceScan.io Team
 - Validator 4: The Chain HQ Team
 - Validator 5: The Ozone Wallet Team
 - Validator 6: tjump from XCHscan.com
 - Validator 7: M.G. from Primer Security
 - Validator 8: The MIDL.DEV Team
 - Validator 9: GIRITEC.COM
 - Validator 10: The Goby Team

The set has been fairly constant since launch. We started with a 7-of-11 multisig. Validator 10 [would leave](https://x.com/warpdotgreen/status/2071923703101673603) the team more than 2 years later, on June 30, 2026, changing the configuration to 6-of-10. Validators 0 and 8 will step down in December 2026, likely leading to a 5-of-8 multisig.

## Road to Launch

The original target was for the protocol to launch with an ERC-20 bridge, which would allow people to transfer ETH and ERC-20 tokens such as USDC to Chia and back. Around the end of March, I had come up with a design for a CAT bridge, which would allow people to transfer XCH and CATs over to EVM networks. I thought this would become an important onboarding tool, so I proposed implementing and auditing the CAT bridge as well in order to support it from launch day, which would be delayed from late April to May. CNI agreed this would be a great addition - and, thanks mainly to [Michael Taylor](https://x.com/digdotnet)'s [initiative](https://x.com/warpdotgreen/status/1800939326286516579), wXCH's Aerodrome pool on Base would become one of the best places to buy/sell XCH for over a year (at some point reaching over $550,000 TVL - see [this article](https://xch.today/2024/06/16/building-liquidity-for-xch-a-primer-on-aerodrome/) for more info).

Little did we know that, less than a week from then, the legal side would generate a slightly longer delay. CNI had been generous enough to put us in contact with counsel to talk about the upcoming MiCA regulations. There had been some back-and-forth, and we could not proceed to auditing the protocol until we were sure the code was final, meaning our conversation had to conclude before we moved to the next stage of development. With responses taking some time on both sides, I used the spare time to build, test, and integrate the CAT bridge (which [stl found out about before a public announcement](https://xch.today/2024/03/31/chia-eth-bridge-updates-and-could-it-lead-to-a-coinbase-listing/); [PR](https://github.com/warpdotgreen/cli/pull/10)).

At the beginning of May, we were cleared (largely thanks to the properties of the latest protocol design), and we launched a testnet deployment with all validators as audits were scheduled. The testnet deployment was a 'dress rehearsal,' allowing us to test everything from normal operations to rekeys. Our Solidity contracts were audited by Hacken, with [no major findings](https://hacken.io/audits/warp-green/sca-warp-green-warp-green-may2024/) and a final 10/10 score, and we scheduled a Zellic Solidity audit to happen as soon as possible (but after a mainnet beta was launched - the audit [would not find any vulnerabilities](https://github.com/Zellic/publications/blob/master/warpdotgreen-cli%20-%20Zellic%20Audit%20Report.pdf) in our Solidity contracts). Chia Network, Inc. reviewed the puzzles before launch.

The public beta went live on [May 22, 2024](https://x.com/warpdotgreen/status/1793301716336611622) ([external coverage from xch.today](https://xch.today/2024/05/22/warp-green-launches-ethereum-bridge/)), as soon as the Hacken audit formally finished and all fixes were validated.

One example of a process that sped up our timeline was deployment itself. During testnet, I noticed gathering 7 signatures (out of 11) to deploy and initialize contracts could add hours to days to the process. So, on mainnet, we initialized our multisigs as 1-of-11, and I deployed, initialized, and updated the threshold to 7 in a single (atomic) transaction. This way, the other validators could verify the on-chain deployment was done correctly in parallel with me handling off-chain deployment (configuring the interface and infrastructure - which took several days given all the checks before launch).

Even after some setbacks, we managed to go from 0 to a live bridge in a little over 4 months. To get a sense of how amazing this is, I usually use the Alephium bridge as a comparison. They also designed a bridge using a similar architecture, and, while they essentially used known contracts on the EVM side (unlike us), it's fair to assume institutional guardians (validators) added a bit to their timeline. They started work on their bridge on [February 15, 2022](https://alephium.org/news/post/gate-io-ama-with-alephium-67b50d179d72/), and launched it on mainnet on [November 9, 2023](https://alephium.org/news/post/the-alephium-bridge-a787d90b2e4a/), which means this process took ~21 months. To be fair, I think this is an imperfect comparison, but I hope it gives you a sense of the scale of our efforts.

This feat wouldn't have been possible without great dedication and support from everyone involved in the project.

## Highlights

There are seven things that I'm quite fond of that I would like to mention. I find these easy to miss when thinking about warp.green from the outside, but they're definitely worth highlighting here.

### User Experience

I am very fond of the user experience of the bridge. Some people still complain it is complicated, but the truth is, the protocol is very complex. While I had used numerous bridges before, I walked through many flows at the start of the project, specifically paying attention to all details. Still, I would say the current design began as a list of requirements. That is, what does the user need to see (e.g., confirmation screen - what fields must show up on that?), and what must they do? As much as possible was automated, such that users only have to do 2-3 wallet approvals. Still, the UI reflects what's going on in order to keep users informed - the worst thing to do is leave someone to wonder whether the funds will show up in their wallets on the other side or not. I would go as far as to say warp.green has one of the best bridging experiences I've personally had.

### One-Sided Offers
I would like to offer some context here first. It's not trivial to build Chia dApps that only run on the client side. Thanks to initiatives such as Sage apps and signing RPCs, it is now getting much easier, but these were not available when warp.green was launched (or for the first years of the protocol). One of the big blockers was that wallets only "knew" how to do a very limited set of actions. If you wanted to finish a bridging operation and mint wUSDC.b, for example, there was no way for your wallet to find out how to assemble the transaction.

One workaround is using one-sided offers, which give the dApp funds to do "stuff" with, and security coins, which do the "stuff" while securing the otherwise unsafe one-sided offer (which anyone can accept to steal the funds). The warp.green UI was the first use of the one-sided offer + security coin pattern, which I have since integrated into the [wallet SDK](https://github.com/xch-dev/chia-wallet-sdk/). They're used extensively for websites interacting with reward distributors, XCHandles, and, from what I've heard, Chia gaming.

Building it was only possible because of [GreenWeb.js](https://github.com/Yakuhito/GreenWeb.js/), the JavaScript "precursor" of the [chia-wallet-sdk](https://github.com/xch-dev/chia-wallet-sdk/), which either was still in development or did not support bindings at the time I was building the interface. Because the UI was the first dApp to not require a backend to function, advanced utilities were needed, including a (de)serializer for Chia's custom serialization protocol in order to decode offers.

### Welcome Kits
As briefly mentioned above, to finish bridging to Chia, you need to create a one-sided offer to provide mojos to mint the warped CATs you'll receive. [Welcome kits](https://x.com/yakuhito/status/1865769523942478289?s=20) ([repository](https://github.com/Yakuhito/welcome-kits)) provide those for eligible transfers (to Chia, with minimum amounts for assets), making the bridge a much better onboarding tool. I'll quote part of one of my [other tweets](https://x.com/yakuhito/status/1888569035312292343?s=20) on what makes them interesting:

> They are powered by a 'smart' single-address wallet. The wallet not only manages its coins but also tracks pending bridging operations eligible to receive welcome kits. The wallet can generate multiple offers simultaneously, ensuring that accepting one kit doesn't cancel the others since they use different source coins. Moreover, the wallet auto-splits big coins with every accepted welcome kit.
> 
> Normally, one-sided offers are 'insecure' since anyone having access to them can claim the offered funds. The wallet, however, has a custom driver that ensures that:
> 
> a) funds are sent directly to the bridging operation recipient no matter what, not the person accepting the welcome kit offer
> 
> b) the offer can only be accepted at the same time that the bridging operation completes (it asserts the corresponding message coin is created and spent in the same block)
> 
> Unlike normal one-sided offers, welcome kit offers can be posted publicly. And they are.

### RBF & PB

Just 1-2 days before the mainnet beta opened, I merged a [seemingly unimportant PR](https://github.com/warpdotgreen/warp-ui/pull/9) that added two essential features. Let's start with Replace-by-Fee (RBF) support, which is still notoriously hard to get right - and, at that time, only TibetSwap did. On Chia, only one singleton spend can practically be in the mempool at once (later, some features would try to address this, but for most dApps this statement is still true). If a second user wants to also interact with the singleton, they need to fetch the pending transaction, add their spend on top, and make sure to add a fee that is high enough according to the RBF rules. The result is that, instead of one spend per block, you can realistically get a few without users coordinating through means other than the mempool. That came to be a really useful feature at times when the bridge was busy.

There's also PB, a lesser-known acronym in the Chia community since I just invented it to refer to portal bootstrapping. The idea is that, instead of following the full lineage of the portal singleton (which you need to interact with in order to relay any message), you can instead find the last unspent version of it (or a recently spent one) by looking at what the validators actually signed recently. Each signature is bound to a coin ID, so recent signatures will point you to one of the latest generations of the portal coin, which practically removes 99% of the time spent syncing (imagine you had to parse 10k+ spends the first time you wanted to relay a message...).

### Monitoring
How do you know a validator failed to sign a message they were supposed to? The dexie team had a great solution before I could even properly consider the problem - watch what messages validators sign, and, if one has a certain number of confirmations (e.g., 3 out of 11), treat it as a message everyone has to sign. The 'external' monitoring infrastructure then alerts every validator when they haven't signed a message they were supposed to.

Over the past year, we've also been adding 'internal' monitoring to the setup. For example, each validator will send pings every few minutes confirming that their Chia/Ethereum nodes received new blocks. This way, we can identify a node getting stuck before the validator has to sign a message.

### Attestations
It's easy to check validators still have access to their hot keys - they use them to sign messages. However, you can't say the same about cold keys - which are, by definition, supposed to only be used for more sensitive operations such as protocol upgrades, rekeys, and fee payouts. Thus, every 4 weeks, validators use their cold keys to sign a special message.

However, the message can't just be "I still have access to my cold key on [date]," as someone could sign such messages in advance. How do you make that impossible? Anchor it to the chain! Every message includes the header hash of a Chia block farmed just before the 4-week period started, which is impossible to determine even hours in advance. You can see the current attestation challenge (header hash) and submissions [here](https://attestations.warp.green/). 

### Patent

The bridge design is being patented thanks to CNI's initiative! You can see the application [here](https://patents.justia.com/patent/20250350482) (#20250350482). The authors of the "old" version of the bridge and I assigned the patent to Chia Network, Inc., which is part of the [Crypto Open Patent Alliance](https://www.opencrypto.org/). Assuming the application is successful, the patent will enter an industry-wide pool of defensive patents.

## Operations

I am grateful to have worked with such excellent validator teams. They've maintained excellent uptime, and there has not been even one indication of key compromise so far, the leading cause of protocols like these failing. Moreover, let me reiterate how dedicated each team is to the Chia ecosystem.

It is no secret that the volume going through the bridge did not generate enough fees to turn a profit. That is, validators have been supporting the Chia ecosystem at a loss for over 2.5 years. I was recently asked what validators do, so I'd like to include a list of a few of their responsibilities here:
 - Running the required software. That includes a signer, a Chia node, an Ethereum node, and a Nostr server.
 - Maintaining infrastructure (many validators have physical servers).
 - Keeping everything up-to-date, and following best practices when it comes to secure operations (important, as the hot key they use to sign messages is on their validator machine).
 - Quickly addressing alerts (mostly downtime notifications).
 - Sending attestations every 4 weeks.
 - Signing multisig transactions as needed (payouts, rekeys, etc.).
 - Reviewing updates before adopting them (e.g., updates to the signer).
 - Expressing their positions on matters related to the overall protocol (e.g., how the 'main' UI should list community assets).

As the lead validator, my responsibilities over the past 2.5+ years (i.e., since the bridge launched) also included:
 - Infra/Ops
     - Maintaining the monitoring/status infrastructure, and checking in with validators when they go down (and don't address it quickly).
     - Handling new token listing requests (listing them myself or verifying PRs based on the [self-serve guide](https://docs.warp.green/users/creating-a-new-wrapped-cat) each take ~1h per token).
     - Running the attestations API and sending reminders as needed.
     - Running the watcher API, which powers [warp.green/explorer](https://warp.green/explorer) (as well as a notification feed with all transfers, which I monitor regularly).
     - Managing and paying for the warp.green domain.
     - Running payout transactions as needed.
 - Support/External Comms
     - Running the [@warpdotgreen](https://x.com/warpdotgreen) X account (mainly seeing when users have trouble bridging and reaching out to assist + writing and posting announcements as needed).
     - Representing the bridge in discussions with other parties (e.g., the recent security incident, with CNI, etc.).
 - Security
     - Reviewing security audits/bug reports from external sources, and running AI tools against the codebase (preferably very soon after each new cyber-capable model is released).
     - Incident handling.

## Uptime

In our 2.5+ years of operation, I believe we've maintained great uptime. I would attribute this to a design that allows for redundancies. A few validators can go down for a number of reasons and messages will still pass as long as a supermajority is still online. Messages are posted to Nostr boards, each maintained by a different validator - only one really needs to work for the frontend to fetch the signatures. Moreover, the frontend doesn't use a backend (except for the explorer, which is not used in normal bridge flows, and for welcome kits, which are an enhancement but neither necessary nor guaranteed). To my knowledge, there have only been 4 periods of downtime before the security incident.

On July 3, 2024, a [malformed message](https://x.com/warpdotgreen/status/1808392756726780284) caused the signing software to exit. In short, the length of one of the message fields was incorrect, and the software was not expecting it for this particular field - so the process exited without signing anything, which was the safe behavior to follow. I identified that this would happen before the message was about to be signed (i.e., during the 15 minutes it was accumulating block confirmations), and the patched version was adopted by enough validators in less than 6 hours.

On February 26, 2025, the [official Base RPC](https://x.com/warpdotgreen/status/1894825518027153863) got stuck, which delayed the confirmation of messages originating from Base. Funnily enough, I think we noticed this before the Base team, as all the public status dashboards showed nothing was wrong. We notified them through multiple channels, including [tagging Jesse Pollak](https://x.com/yakuhito/status/1894828730561826928?s=20) (which [worked](https://x.com/jessepollak/status/1894834452880335176?s=20)!).

On May 23, 2026, a [reorg on Chia](https://x.com/warpdotgreen/status/2058244025325600849) led to the signer requiring manual intervention to continue. This was solved in less than a day, with the bug having a very low chance of occurrence. I believe we only found it due to a recent full node release, which was associated with more frequent shallow reorgs on mainnet.

On June 30, 2026, there was a [planned maintenance window](https://x.com/warpdotgreen/status/2070747029504954501?s=20). Technically, the protocol still worked, but users couldn't use the main interface for 47 minutes as I executed the rekey transactions, updated configurations across our infrastructure, and conducted test transfers.

## The Hack

Unfortunately, the protocol was also paused for longer as a result of the hack that occurred on August 23, 2026, affecting the backing of all ~93,000 USDC, which at the time was a little under 50% of the protocol's total TVL (the CAT bridge was unaffected). I used to have nightmares about a situation like that. Despite careful design, detailed documentation (allowing the 'good guys' to verify the protocol easily), community reviews, a formal independent review from CNI, and AI agents/harnesses pointed at the repositories, a missing TAIL check existed in the code I wrote. This allowed a malicious actor to drain the protocol's USDC reserves without compromising validator keys. You can read the post-mortem [here](https://blog.kuhi.to/warpdotgreen-erc20bridge-post-mortem), and a perspective on the broader ecosystem and security [here](https://xch.today/2026/08/26/a-difficult-week-for-chia-defi-warp-green-tibetswap-and-circuit/) (I also talked about my thoughts [here](https://xch.today/2026/10/05/peer-to-peer-an-interview-with-yakuhito-on-the-tibetswap-rescue-and-future-plans/)). I am very thankful to Chia Network, Inc. for their support in [making users whole](https://x.com/warpdotgreen/status/2102994609056145759). I also thank the members of the war room and our external collaborators for support during this hard time.

We (the validators) had to choose between two methods for a fix, an on-chain one and an off-chain one. After analyzing both through the relevant lenses (risks, added exposure, need for asset re-issuance, timeline) and consulting with external advisors, we made the call that an off-chain fix (that is, making the signer understand app-specific messages and not sign those generated by exploiting the bug) was better than an on-chain fix.

As a result, the signer codebase has been significantly hardened. You can see my main PR [here](https://github.com/warpdotgreen/cli/pull/26). Many more checks run automatically for each transfer (including app-specific ones - e.g., if the message is from the ERC-20 bridge, has the correct asset been locked/burned with the correct amount?), and there is now a fast way to pause all signing if anomalies are detected (a "kill switch" - or, rather, a pause switch - that can be activated with the press of a button). While I am the author of these changes, I'd like to acknowledge the many people coming in with ideas and results from running the PR in their harnesses, including but not limited to [Fancy Budgie](https://x.com/FancyBudgie) and [splitXCH](https://x.com/splitXCH). 

The protocol came back online on [October 20, 2026](https://x.com/warpdotgreen/status/2112648312364953714?s=20), and, as said before, all users have been made whole.

## Where We Are Now

At the time of writing this article, the protocol has handled 18,650+ messages, with a total volume of over 3,000,000 USDC and 623,000 XCH. Using the historical hourly price of XCH, that's more than $9,675,000 in value. Warped USDC from Base was added as a [default asset in the reference wallet](https://www.chia.net/blog/version-2-3-1-release/), [featured in official workflows demonstrating Chia's capabilities](https://www.chia.net/blog/one-market/), [used to trade carbon credits](https://www.chia.net/blog/carbon-credits-are-now-available-for-purchase-with-offers/), and slowly became the ecosystem's go-to stablecoin. Besides native assets and stablecoins, the protocol has helped move more than 45 community CATs to Base. These numbers seem surreal to me - it feels like it was only yesterday that I was iterating over the UX of the bridge or implementing an improvement for the protocol.

Now that users have been made whole, the hardened signer has been running smoothly since its launch in October, and there is a clear path forward, I intend to fully step down before 2027. Validator 8 (The MIDL.DEV Team) will also be stepping down for internal (team) reasons. Eight validators will continue to steward the protocol, with Chia Network, Inc. taking over the administrative duties required to keep everything running smoothly. I thank them for both their support to date and their future support, which will let the protocol continue.

Update on Dec 13, 2026: Validator 6 (tjump from XCHscan.com) will [also be removed](https://x.com/warpdotgreen/status/2132171687475228948) from the active validator set, leading to a 4-of-7 setup after the rekey.

And, lastly, I would like to thank everyone who interacted with warp.green, from those helping shape it from the early days, to those helping keep everything running, and to our users. It's been a great ride.

yakuhito, over.