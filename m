Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797504023;
	b=xmN06iPfhtKSlr41z5iANuaLDdWajkjqq6UjKB0YJjLMBtAcy7y+8zXQjAKA8ia+6E3p
	 bDlMhilKPsZrnuYc1aGNhx8OEjnunK7mSDeJyEErrgSRbPLBAuShzV9GdDlXwriNDmuRX
	 3I3scl6JGZz4MFqaEEsr4nYFVRZ6CjK9KvY9RDwS3FT1qQR3cOwDLmFI5Nem7BjV+TGJN
	 mH9cO+PFoAP6OY3yXjDIA6/EKI6HpufHMN+hNYFPlDxLRlMNO2dDV/mmmGefLfaLmHCOC
	 svhGD7aejy2TcxNeoeMs/llUuzF0Mjy/oqCCAlmWGN/FLmmS3JCSL0EOX2N2mWyM8pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=GPOgq3koBo/HAhXGCdeKnVXRjOYBL+h/zL+1R79oe8I=;
	b=QC6nhLoMg/xjE1SfIoxgxXPAHeO3SL3uKIMVuz4/CCK3x99Prg1PsuwNQjpXkkUitdo3
	 k9qIQ8Fj+WW1taync82QbPOx38xnVSJzMs9Aoz70nCsRJPFdDBs3VEu9Y49LCom66XWHS
	 otjKCPGqJikxcJxRVVfSMNb/jqSWH6MCoiDOS4nBjaCuFSZfRtbOQPlkb8f2hDxmCY197
	 +4M85oq2BJnRt08eDskit1LsOIUgPqjuNY4xMaOL6ykYb098jS9sShgs2TExGghihpWEG
	 OqJNTjUBHFKtqQ8jyw5Er8yv885lQXNwtlNzusOMkgH7xclg97mIDJCY3w1J9P5JD9A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gz40OMRp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E10B606A329
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 10:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E10B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gz40OMRp
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b7d6fd7eb6so4194957b3.0
        for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 02:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797504022; cv=none;
        d=google.com; s=arc-20260327;
        b=Hc/zu+/kNSom8tXoAhhPKgW84f72i8jJcVSLJ9bwWKqhEUxGbBlo3l+gkRE41CGzLm
         wpAH9Sv2cp9830n4yJyi7JN6uApl70PjWB6QhzQ+BOGYx0QGyBj6NFTrib1buNh/YPUL
         Zpe/aONjLwT94gL/xIsQo44YEzwMYKh/QsZWJihz+Id0B6wPsMYJ8IH0O/ccxkbxqhOz
         rbOXRVrxCm14BhyVDTXbz0BMUJY9lsratqA8SnIChWrcb7xBITN3HfFNCpPpG4saDvPp
         OOButwfB5cep1oFsZozGXorVJduTjlmhI4GADNyuhtET0qB9Y3wey2EbVok1d0c4aygG
         cikA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=GPOgq3koBo/HAhXGCdeKnVXRjOYBL+h/zL+1R79oe8I=;
        fh=yvyQ0fNR7evt9jL2wClrmYYCzRjxmggS8kmKCqDY7Yw=;
        b=a7vFYtJ9A9G5TycOSq5TKk0jiow/libi/OXTL7p4rF90X/UIGTlpcwVS0uzItCieMS
         vp9EmGRsqUAuguHYq6wLzwPa6QI9lVjHrUgKQyUdoeyinKnIKKJ6W4bGCqG3VQIJxZpk
         eLm791iv/1Amb4TE/Y545ypVJj4VOM4wF+FxjJZNcxdk5fPlJgOR7f4z5W4hpj8Qz5kY
         uJZIpwXrILgNnddv36sEU4JOgXKXYGTUQy+ZUFYqe38zHl7TPbrE2C1vjNaavaJZJpyb
         ySNPDrfSzRjCOijl93wWVSXmIz4AFA/SBZd1Zjrsz76TE4M0Mwp+z4rMPpRp8mydpUGg
         ZFwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504022; x=1798108822; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=GPOgq3koBo/HAhXGCdeKnVXRjOYBL+h/zL+1R79oe8I=;
        b=gz40OMRpwPjGJBGf7jFHH6LC2m7wF0y0cMnUUYkT21rXaVZDYLDkc0+ierk0NDoEgX
         zOU1rcvU+eTI1t9TrPDHVJc8ZWPkeRj1ejaOcB6H3phtK/6Ba3YGfa6wI049XW0PU7xS
         nVViiAzoPOHCGclv832pC4sjTeX1ZCLHm+VJHSKCeo7haA9hRwtpeigta02DlSA9ok1G
         uL+DHdV0px+BXm+cgWHyfEXcKdSt3zbAFIefc+p+kuQsqfZAfOxQyCtArMUP/XIZEbRA
         N4EkqftpXhQ8YbYV5y7kzCw8MFIzMexvz1htQT3/4qPA/3g/dVlpeV7VxVDweT9HRmTH
         5Jkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504022; x=1798108822;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GPOgq3koBo/HAhXGCdeKnVXRjOYBL+h/zL+1R79oe8I=;
        b=TnZ7LBi06za2bfOVYqBENEZ6imWe/uD+XHzQZs5FnXKSOFBx5+1KK4DfpYv6IffMtq
         vwILUYNMulT0qIRB0+ygR03fl1zBCKwYC8Npx7dFJtmYYmXCRKgLv+J++ierDQEsj8ud
         mboLUCBXqPoyE9p6TV62q1r9KyWPVOjW9sAeca/kyi4zKD9Js083g8MlLkIUUhpxMme7
         HXk27kfSnw/YQcxIryO8RjrJy/OdQrepOeTcqnQ8nQh0rErbwaZYzVUMHF9GOS83Ua+C
         v9jEMgEUUlZGG3eqCqeQwMtc1pOONQv26jZl69loKsafTzcBuQ+0rgKqgE5ZNNAJ8e37
         uoSw==
X-Gm-Message-State: AB4q+uEmt1h3EbvwL1YHl+gPDdOM/yjfD0fhXsihhy0L5+HSyn/N8JpJ
	4R3RGsUj/TwMG6KJhhWMt1X4WGyus0oLpRE3EL4158AclzJiedQrr1OTrlySIFQcP+Vz+hyDCNb
	99iEUS1CwLnmIIAFoHPCEHT/mMKch6WYl6w==
X-Gm-Gg: AZFdTZd2JDP/NW6p30imE3OtzC5Ai+RL2SXW92IYVlStlIL7dPdy9JW5Djl2Jt4EcZi
	Xscs9GhrL7s8pxANyRj8dwBhsNWS/u4JrorxeZLOU2brRMy2eeYWTlRfBCKsMnbHg+c3gjY9Wmw
	8pym0R6pcfub3Z/swuqChKPTI2fTVlf+UqPNmeGxA9LlT190+VDqN9FEWphEOZnOTnAvzAP4um/
	0iCOtNG9Xq793B78E256G6HakYIvmNwT94vwJd582s2Qi4azqDiuamJHuOiUWZL2EJcw9d3xlK2
	AKdyY0xCDrCTI2Y/PS3m905rzNAsdkvoBg3vKdgVSwA/qqEMZhca4b0V5C2K9dAxOqJx9L+ZlK/
	a0g/9XNbFzBdAkEna591HOOkYGl5ForsZJ5q0TtEcYL8JFSXhWjceMnxirOErv1gBi9qQWWvxOG
	NCzhL0+zk0AYUm
X-Received: by 2002:a05:690e:1c1b:b0:67d:bb23:6317 with SMTP id
 956f58d0204a3-680bd5c58a3mr392561d50.69.1797504021817; Thu, 17 Dec 2026
 02:40:21 -0800 (PST)
X-Mailing-List: linux-hams@vger.kernel.org
List-Id: <linux-hams.vger.kernel.org>
List-Post: <mailto:linux-hams@vger.kernel.org>
List-Help: <mailto:linux-hams+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hams+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hams+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hams+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Bernard Pidoux <bernard.f6bvp@gmail.com>
Date: Thu, 17 Dec 2026 11:40:09 +0100
X-Gm-Features: Aa3M54p9ZVfOKpOqENrwQzfTs9igLlPy_4QzNsV_KhSGxm8VRshVQcL1I0g-1yU
Message-ID: <CAFAa3YDycDS_LVoV70_o9y00tUt_-qzKsig==RpG4EC4a9HX+A@mail.gmail.com>
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello David, hello Dan, hello all,

Thank you both. Dan asked a fair question: what is the argument for
having these protocols in the kernel? Here is my answer, in full. First,
the two questions from David.

> Are you aware of any other issues that need fixing?

The important fixes I know of are now in mod-orphan and in the two
long-term kernels, 6.18 and 6.12. They run every day on the nodes of our
network. There will be other bugs, but they can now be found and checked:
I have a test suite of about 70 scenarios. It runs in virtual machines on
several kernels, and most scenarios were shown to fail without their fix.

One problem remains which no module can solve. Since AX.25 left the
kernel, the ARP code of Linux 7.1 and later no longer builds correct
requests for AX.25 and NET/ROM. IP over AX.25 then needs static ARP
entries, or a small change in the kernel itself.

> any updates on proposing that this code be re-merged

David, yes: I will ask for the return of AX.25, NET/ROM and ROSE into the
kernel. I have not done it yet, and I want to explain why.

The commit which removed the code left the door open: if it is cleaned up
and reworked out of tree, it can be accepted back. The ATM core, removed
at about the same time, has already gone back in. Until now we have
mostly repaired the code. That was needed, but it is not the rework we
were asked for. I prefer to ask once, with the work done and tested,
rather than too early and be refused. These are the steps of this
consolidation:

- NET/ROM: simpler handling of the node and neighbour tables, without
their reference counts. This follows a request of the network
maintainers. Written and tested here, not submitted yet.
- ROSE: one lock instead of three for the node, neighbour and route
lists. Written and tested here, not submitted yet.
- AX.25: clear rules for the life of a connection: who holds it, under
which lock, and when it is freed. Many of the crashes of the past came
from there. This is the largest piece, and it is still to be done.
- A new complete review of the AX.25 code, to look for the remaining
bugs, now that the known fixes are in the long-term kernels.
- The test suite run on every change proposed to mod-orphan, if its
maintainers agree.
- The ARP problem described above, to be solved with the network
maintainers.

Nothing will change on the air: the protocols stay as they are, and
compatible with BPQ, JNOS, the TNCs and the older kernels.

Each step will go through review in mod-orphan, then run on our nodes,
with real traffic, before the next one. When all this is done and
stable, I will send the request to netdev. I give no date, but this is
the goal, and your support on the list will count, David.

Now the reasons. I leave aside the existing applications, which would
have to be adapted or rewritten: that is a cost, not a principle.

1. The hardware drivers

Dan is right that a program can speak KISS directly to a TNC: mkiss is
not needed for that. But baycom, scc, yam, hdlcdrv and bpqether are
network drivers. Some of them serve interrupts and need the kernel. The
AX.25 stack is what ties them all together. Without it, each one has to
be rewritten or abandoned.

2. AX.25 is a real network interface, shared by all programs

ax0 and nr0 are interfaces like the others. Routes, ARP, nftables and
tcpdump work on them, and they carry IP for the 44 network. Several
programs use the same radio port at the same time, and the kernel
arbitrates. In userspace this takes a daemon which owns the port, a
protocol to talk to it, and TUN/TAP to give IP back to the system. It can
be done, and Dan has done a good part of it, but it rebuilds what the
kernel already offers.

3. One stable interface for the programs

socket(AF_AX25), poll and select have worked for more than 25 years, from
many languages. Outside the kernel there are several interfaces today:
AGW, the libax25 of Thomas, and now the gRPC API of Dan. A program
written for one does not work with another. Dan hopes that his API can be
shared between projects. I agree that a common one is needed: if the
future is in userspace, this is the first thing to settle together.

4. The cost of staying out of tree never ends

In the tree, whoever changes an internal interface of the kernel also
updates its users. Out of the tree, somebody must follow every release,
for ever. Dan is right that a pull request on GitHub is much easier than
the LKML process, and I have enjoyed it. But the two can be combined:
many subsystems have their own tree, where the daily work is done, and
send their changes in batches to netdev. mod-orphan can be that tree.

5. Beginners and emergency communications

In the tree, "modprobe mkiss" works at once on Raspberry Pi OS, Debian or
Ubuntu. David is right: many users will not compile a module.

Dan's answer is to package mod-orphan for the distributions. I think this
is a good idea, and useful whatever happens later. I have studied a DKMS
package limited to the amateur radio modules. It is feasible, but it has
a limit: with Secure Boot, the user must still enrol a key by hand, and
this stops many newcomers. For emergency communications, packet radio
should work on a computer which has just been installed.

Help is welcome here, above all from people who know Debian, Arch or RPM
packaging.

6. Automatic quality tools

In the tree, the code is tested all the time without anybody asking:
syzbot, KASAN, the kernel test robot, static checkers, and automatic
backports to the stable kernels. I know the other side of this: the many
reports, with nobody to answer them, are the reason why the code was
removed. But these reports were mostly right, and several fixes of this
year started from them. The answer is to handle them, not to stop
receiving them.

A kernel bug can stop the whole machine, where a daemon can be restarted.
This is a real advantage of userspace, and it is why the fixes and the
tests came first.

7. Small machines

On a Pi Zero or an OpenWrt router, a kernel module is light. It needs no
daemon and no extra library.

8. The two solutions do not exclude each other

The kernel stack prevents nobody from writing another one. Direwolf and
the userspace stacks already live beside it. Keeping AX.25 in the kernel
leaves the choice to the user; removing it imposes one way.

And ROSE?

As David wrote, ROSE is not planned in the work of Thomas. Today the
kernel modules are what carries the ROSE network: FPAC depends on them,
and so do the nodes in France, Spain and Australia.

Dan, I was pleased to see that your server includes ROSE. You wrote that
you could not test it for interoperability. I can help: I offer a test
link over AXUDP with one of my FPAC nodes. A descriptive specification of
the ROSE packet layer, written from the kernel code, was announced on
this list on 3 December. Two independent implementations which talk to
each other would be good for everybody.

The real objection

The code was removed because nobody maintained it. Good arguments will
not bring it back; only work can:
- maintainers who answer the reports;
- tests which run on every change;
- reviewers willing to put their names in the MAINTAINERS file.

I will go on with the first two as far as I can.
However one should know I will be 81 next week and this explains why I
cannot engage myself for a long term.
If some of you would review or test patches, even a few hours a month,
please say so here: it would be the best argument of all.

To sum up, I do not see a choice between kernel and userspace. I propose
to package mod-orphan for the users of today, to finish the rework and
then ask for the return to the kernel, and to make the new userspace
stacks work with the existing network.

73 de Bernard, F6BVP
