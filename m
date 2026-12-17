Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797541665;
	b=ITjBTEhsruLVVjrx8a7aCpG/4mScJ2AylQmQfZl7MaM8BkqkwYIptG2FOci9GPbl7sEY
	 OgNAhCEZMysWxqqpIiRYpHpfXn+DqN+fvxcr4oTidNN5YBVhzuv9/l3VVzDbAP6VeSK3E
	 jZTKuWc0R75NAPIZOkVLvF/v0I8aO8YngjAiG+iLZOAKAZWgJAykQKkDwGpQnEJfnRq9x
	 72sCTMcnCEWcMjgfUwrZfraSyr7aPDMcUUqv7JL3FHEvaJNtlsCd4GFDZeiXdL2gDS+Qs
	 pXWsyvfwkPo6P+1+CKcUR/xq4tu6ebGitwIPjzYlfSKaybL2YJRq8Fk3hnsmNVez+7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797541665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=dkk7UMyoeiQ5GCl0KDhfbaEDX028l4/09ap6nSq+xZ0=;
	b=VSv8nZxjIDJvUK0CeXB2gdsuED+yEI7YQkapyJ0W2CHWKFjeRxoHXADqKZeh53m31FTI
	 LTTVs2cA7VfAzpl84CginMQxr/XrL0O37LPMQGgV7GYUTQzbBKtKoWW2jmK+zOwebPcKh
	 0e3ftMsTqBSg9fQkxzi6BZA9Vns0tCsfdS7vSMhmtRVGiZBQcyKqu0IPI6c7XIioUdpzT
	 GTZORCvUrb774mAC78FQ8MdKP6U5DUJ/KC5oVLvfmqBIzdFE70zVzI5FE0D5z2c5O5VLb
	 8iQ7/PFLFGAXGAQ5/ghSiW/ao7UbHNqCCIGiYhRaSRlKJUx9FIBdGufpUrnEm0tKvGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfM71Ukm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F7FF606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 21:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F7FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfM71Ukm
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-68025ff7ea2so993527d50.2
        for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 13:07:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797541664; cv=none;
        d=google.com; s=arc-20260327;
        b=ZVDKBBwvRzKZZKrm/fgpto49WTxtFSbJnW04VXrpmuv9hWz9nES2wM81CotFtlaGEq
         raA1iWI6uUGfyeR0obMnKW/qLX60ZKMhannQJ/BhgONIYq0vjcQ5Es5G5mXP6F+G/+OK
         V0PtqxrHw0mkVWsemJVsQocJnG//0DIgetCpYU55oOI86h/8otIP+/5U68bz3DglmBze
         p4qBGBDM728Tgm8nfICXSel4hwWlld5xQft9oZSFUMkaTJccK77F+HSNN6F3ek8CpZVM
         4HwnxS1HwhY23DLlPogC3uAwqPuaVdO0k50GPl0RRYEGboZq6RnSxt4kVUOlJ+chPjdF
         hfQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dkk7UMyoeiQ5GCl0KDhfbaEDX028l4/09ap6nSq+xZ0=;
        fh=SAPh2qxjrXp2cwFcDEN6LQZRQEvVnH6veE2HWCG2/Lc=;
        b=SObmF0hK4zFl42tgv8tuCDxWcNR2fYPl4+zCSEWfAoYCx0Tt0ZnZHAJZ9HOSXtICjs
         ku7iylRlYaL7HRw1PShiEpIntltgEjOjAiVVADQ8TZr9lgp/M/ndX1h46bJeR36GL2+6
         4VLYXMEw7dKFONaJgAY61DxMkEpH/L+BWOSRgp4QU/OBt+cpYUSTTLfjfzbkTCh3GmZM
         JRBe370QE5jKez3RjOzC9XmfigblAn0r2hEQtY42brKOhDLrfgn9vMthucEXmptf39YN
         AKcMNjB+eauVeQuH8kMOEoRoNTLrV83IUXpsHqTgw+wlRttKPm+v4nJ94xwCZ97b7+fF
         FxPg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797541664; x=1798146464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dkk7UMyoeiQ5GCl0KDhfbaEDX028l4/09ap6nSq+xZ0=;
        b=DfM71Ukm1iAkBjkoj8jCVJCV/FFaKS6kl/PcotuFVVeq+AazcfV+e2CC1Q48EGK7qO
         n6MBmJAXcd9pSwHdHP+4Tu8FvPuJhIOeLb5kEzM2U6kWtM9M9pqeR7MV5OCyDo+Bwlom
         voaPs6RhIpSM2E3J42gqaHcwlsbZ428KEmGT1R7xDdwhHO2yq0hdshooRSJK54ltTZhr
         lOHSLtc7dAQjmOv89e8kuL6E5RgPiZBd9nDGirSBHmsAN6SogOXlmtxbhVjQoFEaV1cD
         JbEESL+aNyqugK2gS+S5+VSzyGVeT0n5pVVLfp/gIHo/qflzLVlavBZJKDhunugzFcLA
         hvtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797541664; x=1798146464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dkk7UMyoeiQ5GCl0KDhfbaEDX028l4/09ap6nSq+xZ0=;
        b=OeUMf9lM9we1W7GYVkkhhv3WZflH+WdWrr7g0DfnEouO2Yil+3rqQ/X1K/RgYA1DJc
         K6TSfO3SCKliFKj3XPA7tpprIDJ5+DNpHdhdvz+5FtsJTs0HZYpVNBnVA/X1QQo3LuXx
         Htq6t89V4EA8Vu1uY/22derbpipprkN2yTmnuCG8tgZS8MtAuanURTR4me6nDwTFg1qi
         B5aA4DnXyDzeX822f2G4uO34VP/72e/wAgAWNjtFShtYR1QQirITrUVFX0fn2lunbY9+
         my2EHt2wasrexRrBLtE3m+R84H24uWy+nH9DVd3nu4a2MobX2K5R6TTbyp7KBc+Vq4pS
         OC0w==
X-Gm-Message-State: AB4q+uF9OTLA9MeBrTuV9yjVctuCVATv3TX3skie+mWXJPVAx31fcvL3
	XGGNpbLQMAD8o/F6b6Ddp5O/RegtD4+ocOybZJ7jXXvpf896IjAHEePoGCnjkG6N4HytqZX7Je+
	UnKzxTP7DJ57GKgN9jklyuaXWI6K8JiM=
X-Gm-Gg: AZFdTZcqPO1Wq/uMrILuXXALMG+hjl7ToDhA4LG3guBwNq70PQA44ZOxeXDQ/I7xQYr
	KmHqblv8LT/ydprWZbG/7HXZtS79Q8Zqio8Qo6KiMLZCPFXACbklx649BN19ozY53JzprviKCyV
	gDkgf1NFK0ovdGOJ9vpROKgQYqcqx+Li+18YV+IlJb1wmN2IOe80x8oW/Qjh+kxbrm70199FnSj
	lOimVi0zx6QBO2U/5NlE+RDCgKnlnsQXqsAxm6AN1GcyZjpLPX0yqjlesGHNNP4xJTvrYgH14NP
	dBYOkgMPt+kTxQLLNjOPln1CxX3fTGT0umN3x68+Bgk179AoL60KlvdeTmc7m7wBKvvl/HKnn/8
	6Edf2ZQQHzqOBtp9M900jcv2cnrIy/XQvuca/cIe6tdaMZubLKiR8sT/SH/mVEVTj9RBJrsfYN3
	MBAUD6stxvpWC484wo84bJtACoT1/e0zwfsURecbPlosU5G5+z3B1wL0tW+vvTSxBApxkFP+QIz
	YMIB7btG9pkLFxw1dU97VelXBD/ajBuJVX37Z+O4xLKlhZInQj1INku/ZGL
X-Received: by 2002:a05:690e:4788:10b0:680:b907:9e38 with SMTP id
 956f58d0204a3-680bd5b6c1bmr807068d50.99.1797541663974; Thu, 17 Dec 2026
 13:07:43 -0800 (PST)
X-Mailing-List: linux-hams@vger.kernel.org
List-Id: <linux-hams.vger.kernel.org>
List-Post: <mailto:linux-hams@vger.kernel.org>
List-Help: <mailto:linux-hams+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hams+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hams+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hams+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
 <CAFAa3YDdNmeBp1izgnQTqXEx9tVb5NiVkf0F2AHCdin-7rD+Ew@mail.gmail.com>
In-Reply-To: <CAFAa3YDdNmeBp1izgnQTqXEx9tVb5NiVkf0F2AHCdin-7rD+Ew@mail.gmail.com>
From: Dan Cross <crossd@gmail.com>
Date: Thu, 17 Dec 2026 16:07:07 -0500
X-Gm-Features: Aa3M54pauWfu7NSXn794jyPMCaCBNMTyhJaNpjS7djddj5J4BEaXK5w9f20MoTI
Message-ID: <CAEoi9W6H0z2FEZf+pre5jw7mG37E1aeyni_f9HgXNH7Pi2vPLw@mail.gmail.com>
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: Bernard Pidoux <bernard.f6bvp@gmail.com>
Cc: linux-hams@vger.kernel.org, linux-hams@trinnet.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:30=E2=80=AFAM Bernard Pidoux <bernard.f6bvp@gmail=
.com> wrote:
> Hello David, hello Dan, hello all,

Hi Bernard, thank you for the email.  I will reply mainly to your
points about the kernel integration of the mod-orphan stack.

>[snip]
> The commit which removed the code left the door open: if it is cleaned up
> and reworked out of tree, it can be accepted back. The ATM core, removed
> at about the same time, has already gone back in.

This not true. The README.md in mod-orphan is misleading.  It was
proposed, and the first patch sets removed it, but what actually got
submitted was 6deb53595092, which included this text in the commit
message: "The ATM core protocol stack, PPPoATM, BR2684, and USB DSL
modem drivers (drivers/usb/atm/) are retained in-tree to maintain PPP
over ATM (PPPoA) and PPPoE-over-BR2684 support for DSL connections."
So ATM didn't "go back in" because it was never removed.

>[snip]
> Nothing will change on the air: the protocols stay as they are, and
> compatible with BPQ, JNOS, the TNCs and the older kernels.

As David mentioned in his subsequent email, this is unfortunate.  The
Linux AX.25 implementation is mostly 2.0.  It's true that it supports
SABME with the mod 128 packet numbers, but there are also a number of
deficiencies: no XID, no TEST, no SREJ.  Without XID, it can't
negotiate a packet length or window size.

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
> not needed for that.

I didn't say anything about KISS.

> But baycom, scc, yam, hdlcdrv and bpqether are
> network drivers. Some of them serve interrupts and need the kernel. The
> AX.25 stack is what ties them all together. Without it, each one has to
> be rewritten or abandoned

No, that doesn't follow.  First, all of these devices were _also_
removed, so now we're talking about not only putting back the network
protocols, but also those devices.  Certainly, they add nothing to an
argument for reintroducing AX.25, NET/ROM, and ROSE into the kernel.

Second, it's not clear to me that anyone is actually using those
devices; I suspect that the vast majority of users are using KISS TNCs
or a soft modem like direwolf.

Third, for something like `bpqether`, even if that were reintegrated
into the kernel, one can still get those frames via an `AF_PACKET`
socket.

Fourth and finally, even if such devices were re-added to the kernel,
there's no reason they have to tightly integrate with a
kernel-resident AX.25 stack.  They just need some way to send and
receive frames: read(2) and write(2) have existed in Unix systems
since 1968, and Linux since its inception.

> 2. AX.25 is a real network interface, shared by all programs
>
> ax0 and nr0 are interfaces like the others. Routes, ARP, nftables and
> tcpdump work on them, and they carry IP for the 44 network.

No, this doesn't follow, either.  nftables is IP-only.  The in-kernel
AX.25 stack only supports IPv4.  tcpdump could be supported via
exporting a PCAP file (or just a data stream in PCAP format) from a
userspace program, though I don't think tcpdump has ever done full
decodes of AX.25 packets, let alone the protocols above it (NET/ROM,
ARP, etc).

ARP, IPv4 and IPv6, nftables, and tcpdump, all work on TUN interfaces alrea=
dy.

> Several
> programs use the same radio port at the same time, and the kernel
> arbitrates. In userspace this takes a daemon which owns the port, a
> protocol to talk to it,

This is what all of the userspace solutions already do.

> and TUN/TAP to give IP back to the system. It can
> be done, and Dan has done a good part of it, but it rebuilds what the
> kernel already offers.

Except that the kernel doesn't offer it: it was removed.

Moreover, the issues with e.g. ARP are solved with TUN and no
additional changes.  TUN also supports IPv6, which the kernel AX.25
stack does not.

In other words, the kernel adds no additional benefits over doing all
of this in userspace, and provides strictly less functionality than
could be provided with TUN.  Modifying it in-kernel requires working
in an extremely dangerous code path (one bad pointer deref and the
machine panics or resets, versus just one program), with a difficult
and lengthy review process, not to mention time delta between when a
patch lands in the kernel and when it actually shows up in a distro.

Implementing the protocols in userspace solves all of those problems.
Even LinBPQ already implements TUN for IP over AX.25.

> 3. One stable interface for the programs
>
> socket(AF_AX25), poll and select have worked for more than 25 years, from
> many languages. Outside the kernel there are several interfaces today:
> AGW, the libax25 of Thomas, and now the gRPC API of Dan. A program
> written for one does not work with another.

This is also not true.  Thomas's libax25 work emulates the socket
interface the kernel exposed for AX.25 etc, but with the protocols
running in a userspace daemon.  The same client programs work
unmodified; the library abstracts those details.  There's no reason
that can't target any number of userspace implementations.

> Dan hopes that his API can be
> shared between projects. I agree that a common one is needed: if the
> future is in userspace, this is the first thing to settle together.

Agreed.  It's also a question of whether or not the socket API is a
good fit for these protocols; ROSE lets a service reject an
application request: that's awkward at best in sockets.

> 4. The cost of staying out of tree never ends
>
> In the tree, whoever changes an internal interface of the kernel also
> updates its users.

This doesn't really change if you're IN-tree, either: someone still
has to keep the code up to date as things change over time.

> Out of the tree, somebody must follow every release,
> for ever. Dan is right that a pull request on GitHub is much easier than
> the LKML process, and I have enjoyed it. But the two can be combined:
> many subsystems have their own tree, where the daily work is done, and
> send their changes in batches to netdev. mod-orphan can be that tree.

It's also moot if you run everything in userspace.

> 5. Beginners and emergency communications
>
> In the tree, "modprobe mkiss" works at once on Raspberry Pi OS, Debian or
> Ubuntu. David is right: many users will not compile a module.
>
> Dan's answer is to package mod-orphan for the distributions. I think this
> is a good idea, and useful whatever happens later. I have studied a DKMS
> package limited to the amateur radio modules. It is feasible, but it has
> a limit: with Secure Boot, the user must still enrol a key by hand, and
> this stops many newcomers.

I'm not convinced that this can't be done by the distros. Again, not a
problem if you've got a userspace implementation.

> For emergency communications, packet radio
> should work on a computer which has just been installed.

For EmComm, if you're installing Linux during the emergency, you're
already in a pretty desperate place; I don't think this is a realistic
scenario.

However, it's even easier if you can `apt install` or `pacman -S` a
userspace implementation and a few programs.

> Help is welcome here, above all from people who know Debian, Arch or RPM
> packaging.

(Agreed; this should happen.)

> 6. Automatic quality tools
>
> In the tree, the code is tested all the time without anybody asking:
> syzbot, KASAN, the kernel test robot, static checkers, and automatic
> backports to the stable kernels. I know the other side of this: the many
> reports, with nobody to answer them, are the reason why the code was
> removed. But these reports were mostly right, and several fixes of this
> year started from them. The answer is to handle them, not to stop
> receiving them.

The problem here is that it takes as a given that the best way to
implement these protocols is in the kernel, and then tries to address
the issues that came from the protocols being in the kernel.  But the
entire premise is questionable (and I would argue false): why do these
protocols _need to be in the kernel at all_?

In particular, you obviate almost all of these problems entirely by
moving out of the kernel and into userspace.

If you have a userspace implementation, written in a type- and
memory-safe language (like Rust, or Go, or Python or whatever) that
gives data-race freedom, most of these issues simply disappear.
Statically you've eliminated memory problems; you don't need to worry
about syzbot because you're not exposing system calls.  You don't need
to worry about automatic backports to stable kernels because you
aren't in the kernel.  And you can use modern CI plus linters, and
unit tests.

About half of Urf's code is unit tests.  There are property-based
tests that exercise the trickier parts of the implementation.  Formal
models cover the protocol state machines, and formal verification via
loom is done directly in code.

The kernel-based stack has none of this.  On that basis alone, it's a
big step backwards in terms of quality assurance.

> A kernel bug can stop the whole machine, where a daemon can be restarted.
> This is a real advantage of userspace, and it is why the fixes and the
> tests came first.
>
> 7. Small machines
>
> On a Pi Zero or an OpenWrt router, a kernel module is light. It needs no
> daemon and no extra library.

I don't think that follows.  It assumes that a userspace daemon is too
much to fit on a RPi Zero; I see no evidence supporting that.
Moreover, the kernel stack requires configuration from userspace,
which means extra programs and their attendant libraries.

> 8. The two solutions do not exclude each other
>
> The kernel stack prevents nobody from writing another one. Direwolf and
> the userspace stacks already live beside it. Keeping AX.25 in the kernel
> leaves the choice to the user; removing it imposes one way.

It is true that the two options are not mutually exclusive, but this
framing assumes they are equal cost, and that is not true.

Shepherding changes through the LKML process is laborious and (can be)
difficult.  It can take significant amounts of time from when a change
lands in mainline until it shows up in a distribution.  Mistakes in
the kernel code affect much more than just AX.25 operations on a node,
and also, the existence (and thus need to accommodate) these protocols
imposes a burden on the rest of the kernel.

None of this needs to be true in userspace.  In particular, the
development process can be both rapid and streamlined, and since the
implementation is just another userspace program, if it crashes it can
be restarted, and it imposes no additional burden on kernel
maintainers (it's just another program that runs on Linux).  Moreover,
it can be portable to systems that aren't Linux, whereas the Linux
implementation exists only on Linux.

> And ROSE?
>
> As David wrote, ROSE is not planned in the work of Thomas. Today the
> kernel modules are what carries the ROSE network: FPAC depends on them,
> and so do the nodes in France, Spain and Australia.

Bernard, you are using LLMs: have you tried asking an agent to
implement ROSE in Thomas's userspace stack?

> Dan, I was pleased to see that your server includes ROSE. You wrote that
> you could not test it for interoperability. I can help: I offer a test
> link over AXUDP with one of my FPAC nodes. A descriptive specification of
> the ROSE packet layer, written from the kernel code, was announced on
> this list on 3 December. Two independent implementations which talk to
> each other would be good for everybody.

Sure; hit me up off-list and let's coordinate.

> The real objection
>
> The code was removed because nobody maintained it. Good arguments will
> not bring it back; only work can:
> - maintainers who answer the reports;
> - tests which run on every change;
> - reviewers willing to put their names in the MAINTAINERS file.

But this already presupposes that the code _should be brought back_.
I'm sorry, but I have not seen a compelling argument for that.

The real objection from my end is that the kernel is not the best
place to house these protocols.  They're slow speed, so crossing the
user<->kernel barrier isn't going to affect throughput appreciably;
better alternatives exist for the unique bits they provided (e.g., TUN
subsuming the functionality of in-kernel IP tunneling over AX.25 and
handling ARP, tcpdump, nftables, and so on) and they make it much
easier to implement new functionality (e.g., IPv6 over amateur radio,
or how about tunneling IP over ROSE?).

> I will go on with the first two as far as I can.
> However one should know I will be 81 next week and this explains why I ca=
nnot engage myself for a long term.

Happy early birthday!  Congratulations.

> If some of you would
> review or test patches, even a few hours a month, please say so here: it
> would be the best argument of all.
>
> To sum up, I do not see a choice between kernel and userspace. I propose
> to package mod-orphan for the users of today, to finish the rework and
> then ask for the return to the kernel, and to make the new userspace
> stacks work with the existing network.

If you want to continue maintaining mod-orphan as a labor of love, by
all means, continue to do so.  But, respectfully, I'm still opposed to
this code going back into mainline the kernel.  I just don't see the
case for it, and I see substantial downsides, as explained above.

Userspace has substantial advantages over running in the kernel:
portability, robustness, better tooling, easier maintenance and
upgrades (you don't even have to reboot the machine!), faster
development and iteration, easier testing and debugging

Finally, we have an existence proof that existing programs can be
linked against a library that lets them communicate over RF using a
userspace implementation.  I see how reason that couldn't be either
replicated or extended to encompass the full suite of protocols
current provided by the mod-orphan kernel modules.

        - Dan C.
