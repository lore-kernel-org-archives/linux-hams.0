Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.78.144.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797526522;
	b=BkYdMKrRX8FPfOxFVMpkDWcUyf/bw1teRtN1U2TrPbDfO7nnmZoLNnLrgoLX3QNhx7Fj
	 WVA9WHeWvKpAPY5FXQN5+wAhxYgZtKx/8AX6mNH29Nap4WpeS7Yfu6F6MGG3vgK35d2Vp
	 mUkXFcEUfT5m7wrMag4DisTq+de6B+rlumimUOLZskdFwERJ80ByJUQJXYZVkAqaGPx1s
	 ZxJcv+9p2u3EfK8C/fVUPqnmuQqtsDRLh86BqcQrEvnDLPKV+KogPsb4Xaizf4Ue991vo
	 5fP5+6egWlpgcjwQE/8mOE2tLBgx9TOg20lQkQO9kE+PeF4Srq00V86UzEvZhc9ZUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797526522;
	h=DMARC-Filter:Received:Subject:To:References:From:Message-ID:Date:
	 User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=SwqgjnSXZsh3ANp1pRp//Ib6lkdoLlWZgbmPAmdTR/E=;
	b=adfB7wPh3JY9kZhHMD580tapEaoZSbW2RpHz5CzUOkTHG6QHOfYSCjVChd06bjjrElRi
	 X15St6pUmiTbBG7ep+aAm8M82Gk6bOZ6e6/ssv56HT+Y2zHssGqYH9fJT3KxUAYS93u84
	 huxhpIn/XzP/aNFsVCWpgzrojTqMM5JYscURxuxQUwBcN/9uFMBkogaXu87fx9cyvgH3I
	 nsAyRsuToipHxKfC0uxMsGGwMdZVBdlZEhcCjdrHoQEMB0KbiTZllSaQo/jsqd9Xkr7rx
	 8Mk+rhsbXKOwNUplnDNaSkNRoKpTUwMvWvs2Vw0pXLr6OutxOfYfziMHLaW88yD2nHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trinnet.net;
	spf=pass smtp.mailfrom=trinnet.net;
	arc=none smtp.remote-ip=96.78.144.185
Received: from trinity3.trinnet.net (trinity.trinnet.net [96.78.144.185])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46930606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 16:55:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46930606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trinnet.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trinnet.net
Received: from trinity4.trinnet.net (trinity4.trinnet.net [192.168.0.11])
	by trinity3.trinnet.net (TrinityOS hardened/8.15.2) with ESMTP id 6BHGtL5G001865
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 08:55:21 -0800
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: linux-hams@vger.kernel.org
References: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
 <CAFAa3YDdNmeBp1izgnQTqXEx9tVb5NiVkf0F2AHCdin-7rD+Ew@mail.gmail.com>
From: David Ranch <linux-hams@trinnet.net>
Message-ID: <339a2ea1-1bf0-7b55-782a-0382ee695e0f@trinnet.net>
Date: Thu, 17 Dec 2026 08:55:21 -0800
User-Agent: Mozilla/5.0 (X11; Linux i686; rv:45.0) Gecko/20100101
 Thunderbird/45.8.0
X-Mailing-List: linux-hams@vger.kernel.org
List-Id: <linux-hams.vger.kernel.org>
List-Post: <mailto:linux-hams@vger.kernel.org>
List-Help: <mailto:linux-hams+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hams+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hams+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hams+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <CAFAa3YDdNmeBp1izgnQTqXEx9tVb5NiVkf0F2AHCdin-7rD+Ew@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit


Hey Bernard,

Excellent email and thank you for your continued efforts on all this.
I'm all for the user to have more options for getting AX.25 / NETROM / 
ROSE support.  We now have multiple real working options but they depend 
on the specific use case.  You have my continued support for getting 
this revitalized in-kernel stack brought back into the kernel and to 
keep it there.  I appreciate your mention on the gap on the TCP/IP ARP 
support and it's clear to me that this needs to be addressed to keep the 
in-kernel routing feature differentiation alive.

All that said, one thing I feel needs to be added to your list to be 
added in the future:

    - Add AX.25 v2.2 / v2.3 protocol support

Linux's stack with it's initial SABM-E support was ahead of it's time 
but beyond some initial features, it didn't get any enhancements.  There 
is a very active effort on clarifying confusing/conflicting elements in 
the v2.2 spec and it seems it's outcome will become a new version 
standard: v2.3

I feel it's important that the Linux in-kernel AX.25 stack catch up
to other userland stacks supporting v2.3 found in say Direwolf, 
QtSoundmodem, OpenTNC, etc.  If this isn't done, people (should) prefer 
the more modern, robust and performant stack over any older generation 
stacks.

--David
KI6ZHD




On 12/17/2026 02:30 AM, Bernard Pidoux wrote:
> Hello David, hello Dan, hello all,
>
> Thank you both. Dan asked a fair question: what is the argument for
> having these protocols in the kernel? Here is my answer, in full. First,
> the two questions from David.
>
>> Are you aware of any other issues that need fixing?
>
> The important fixes I know of are now in mod-orphan and in the two
> long-term kernels, 6.18 and 6.12. They run every day on the nodes of our
> network. There will be other bugs, but they can now be found and checked:
> I have a test suite of about 70 scenarios. It runs in virtual machines on
> several kernels, and most scenarios were shown to fail without their fix.
>
> One problem remains which no module can solve. Since AX.25 left the
> kernel, the ARP code of Linux 7.1 and later no longer builds correct
> requests for AX.25 and NET/ROM. IP over AX.25 then needs static ARP
> entries, or a small change in the kernel itself.
>
>> any updates on proposing that this code be re-merged
>
> David, yes: I will ask for the return of AX.25, NET/ROM and ROSE into the
> kernel. I have not done it yet, and I want to explain why.
>
> The commit which removed the code left the door open: if it is cleaned up
> and reworked out of tree, it can be accepted back. The ATM core, removed
> at about the same time, has already gone back in. Until now we have
> mostly repaired the code. That was needed, but it is not the rework we
> were asked for. I prefer to ask once, with the work done and tested,
> rather than too early and be refused. These are the steps of this
> consolidation:
>
> - NET/ROM: simpler handling of the node and neighbour tables, without
> their reference counts. This follows a request of the network
> maintainers. Written and tested here, not submitted yet.
> - ROSE: one lock instead of three for the node, neighbour and route
> lists. Written and tested here, not submitted yet.
> - AX.25: clear rules for the life of a connection: who holds it, under
> which lock, and when it is freed. Many of the crashes of the past came
> from there. This is the largest piece, and it is still to be done.
> - A new complete review of the AX.25 code, to look for the remaining
> bugs, now that the known fixes are in the long-term kernels.
> - The test suite run on every change proposed to mod-orphan, if its
> maintainers agree.
> - The ARP problem described above, to be solved with the network
> maintainers.
>
> Nothing will change on the air: the protocols stay as they are, and
> compatible with BPQ, JNOS, the TNCs and the older kernels.
>
> Each step will go through review in mod-orphan, then run on our nodes,
> with real traffic, before the next one. When all this is done and
> stable, I will send the request to netdev. I give no date, but this is
> the goal, and your support on the list will count, David.
>
> Now the reasons. I leave aside the existing applications, which would
> have to be adapted or rewritten: that is a cost, not a principle.
>
> 1. The hardware drivers
>
> Dan is right that a program can speak KISS directly to a TNC: mkiss is
> not needed for that. But baycom, scc, yam, hdlcdrv and bpqether are
> network drivers. Some of them serve interrupts and need the kernel. The
> AX.25 stack is what ties them all together. Without it, each one has to
> be rewritten or abandoned.
>
> 2. AX.25 is a real network interface, shared by all programs
>
> ax0 and nr0 are interfaces like the others. Routes, ARP, nftables and
> tcpdump work on them, and they carry IP for the 44 network. Several
> programs use the same radio port at the same time, and the kernel
> arbitrates. In userspace this takes a daemon which owns the port, a
> protocol to talk to it, and TUN/TAP to give IP back to the system. It can
> be done, and Dan has done a good part of it, but it rebuilds what the
> kernel already offers.
>
> 3. One stable interface for the programs
>
> socket(AF_AX25), poll and select have worked for more than 25 years, from
> many languages. Outside the kernel there are several interfaces today:
> AGW, the libax25 of Thomas, and now the gRPC API of Dan. A program
> written for one does not work with another. Dan hopes that his API can be
> shared between projects. I agree that a common one is needed: if the
> future is in userspace, this is the first thing to settle together.
>
> 4. The cost of staying out of tree never ends
>
> In the tree, whoever changes an internal interface of the kernel also
> updates its users. Out of the tree, somebody must follow every release,
> for ever. Dan is right that a pull request on GitHub is much easier than
> the LKML process, and I have enjoyed it. But the two can be combined:
> many subsystems have their own tree, where the daily work is done, and
> send their changes in batches to netdev. mod-orphan can be that tree.
>
> 5. Beginners and emergency communications
>
> In the tree, "modprobe mkiss" works at once on Raspberry Pi OS, Debian or
> Ubuntu. David is right: many users will not compile a module.
>
> Dan's answer is to package mod-orphan for the distributions. I think this
> is a good idea, and useful whatever happens later. I have studied a DKMS
> package limited to the amateur radio modules. It is feasible, but it has
> a limit: with Secure Boot, the user must still enrol a key by hand, and
> this stops many newcomers. For emergency communications, packet radio
> should work on a computer which has just been installed.
>
> Help is welcome here, above all from people who know Debian, Arch or RPM
> packaging.
>
> 6. Automatic quality tools
>
> In the tree, the code is tested all the time without anybody asking:
> syzbot, KASAN, the kernel test robot, static checkers, and automatic
> backports to the stable kernels. I know the other side of this: the many
> reports, with nobody to answer them, are the reason why the code was
> removed. But these reports were mostly right, and several fixes of this
> year started from them. The answer is to handle them, not to stop
> receiving them.
>
> A kernel bug can stop the whole machine, where a daemon can be restarted.
> This is a real advantage of userspace, and it is why the fixes and the
> tests came first.
>
> 7. Small machines
>
> On a Pi Zero or an OpenWrt router, a kernel module is light. It needs no
> daemon and no extra library.
>
> 8. The two solutions do not exclude each other
>
> The kernel stack prevents nobody from writing another one. Direwolf and
> the userspace stacks already live beside it. Keeping AX.25 in the kernel
> leaves the choice to the user; removing it imposes one way.
>
> And ROSE?
>
> As David wrote, ROSE is not planned in the work of Thomas. Today the
> kernel modules are what carries the ROSE network: FPAC depends on them,
> and so do the nodes in France, Spain and Australia.
>
> Dan, I was pleased to see that your server includes ROSE. You wrote that
> you could not test it for interoperability. I can help: I offer a test
> link over AXUDP with one of my FPAC nodes. A descriptive specification of
> the ROSE packet layer, written from the kernel code, was announced on
> this list on 3 December. Two independent implementations which talk to
> each other would be good for everybody.
>
> The real objection
>
> The code was removed because nobody maintained it. Good arguments will
> not bring it back; only work can:
> - maintainers who answer the reports;
> - tests which run on every change;
> - reviewers willing to put their names in the MAINTAINERS file.
>
> I will go on with the first two as far as I can.
> However one should know I will be 81 next week and this explains why I
> cannot engage myself for a long term.
> If some of you would
> review or test patches, even a few hours a month, please say so here: it
> would be the best argument of all.
>
> To sum up, I do not see a choice between kernel and userspace. I propose
> to package mod-orphan for the users of today, to finish the rework and
> then ask for the return to the kernel, and to make the new userspace
> stacks work with the existing network.
>
> 73 de Bernard, F6BVP
>
