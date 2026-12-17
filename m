Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.78.144.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522976;
	b=RjxEfibrkf809dsAt9jifJTmxw0hADPE2qDy8LwYd5ecG3zygTGQQ+arIKKUnFAIa6G4
	 RqNskeaGKM4U/UHALYRAoWode5tgHxKqU4eDf+0FX0vhP+4KjQfMWlAtn5LAkkhPNUq8T
	 ZzLxG3EGcVwsA7KPFS542v8+bZ6cz30V2r2UAQGVDeQs76ay/EPuwwFuzZBhkBjezJocE
	 ivU7JxaSzS2NiVWMIWdPMmF8olFPq4gTbbBsro1S72y2J90tacvfKWR3+lK4Sk0T9NreZ
	 9o2uxBoIZUoHxaBfu9UDFUZ136R7Ql2Tsx2AHUFuz0go5tm1eRM2TWrIIesmmqPXW8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522976;
	h=DMARC-Filter:Received:Subject:References:To:From:Message-ID:Date:
	 User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=LV1qPaY35nL44c7zK4O7BQHdadH0FTWstr10QPAxzDw=;
	b=be79s4a2yNJ8JM9plg/6uJKYi3HCc1NruJmq2Zun2bA8m3uZPRNxw8+tx0k0AxpVebC0
	 9d8zdrBH5g3U/sQo3b99FFpi2VYOlAe/lVF6OUrwjG13Zm5ZoXPreovM8hZAnjEgRMsMm
	 AA9Fd6hK4yvb8BJlHmiAeV0NzFWfoaiIxMpl82w3ylObVTl7lALyBLW1jcJZKiUd+GxMw
	 Ch2IhNgF04qLsWNhUT5qkYzZs7aciibW/p+6vk3lOYTmHPEvwRFPCBe7a2g3Bvvhp7CM8
	 Q4toYyB0vv4hkp7SFaAiLyHn5DJOcTCvjYBAUp2dn7XZVSBwOcKCj8KCOwylPspiaoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trinnet.net;
	spf=pass smtp.mailfrom=trinnet.net;
	arc=none smtp.remote-ip=96.78.144.185
Received: from trinity3.trinnet.net (trinity.trinnet.net [96.78.144.185])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CE973606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 15:56:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE973606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trinnet.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trinnet.net
Received: from trinity4.trinnet.net (trinity4.trinnet.net [192.168.0.11])
	by trinity3.trinnet.net (TrinityOS hardened/8.15.2) with ESMTP id 6BHFuFdH001685
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 07:56:15 -0800
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
References: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
 <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net>
 <CAEoi9W7_GEn=FPOU==jqC9pwoA22zLx2rs-wiFHJVUa-GsB+jA@mail.gmail.com>
 <a97d2c14-2f6f-accd-8027-11563c97d916@trinnet.net>
 <CAEoi9W7nDgA-6QE+enWQhaE4326poqeF1g-U2MCQaTF_PuTUnQ@mail.gmail.com>
To: linux-hams@vger.kernel.org
From: David Ranch <linux-hams@trinnet.net>
Message-ID: <6c1363ea-00cd-29a6-6496-f0a20ff837cd@trinnet.net>
Date: Thu, 17 Dec 2026 07:56:15 -0800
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
In-Reply-To: <CAEoi9W7nDgA-6QE+enWQhaE4326poqeF1g-U2MCQaTF_PuTUnQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit


Hello Dan,


> First, there's a difference between what a _distribution_ packages,
> and what's in the mainline kernel.  A way to thread the needle here is
> to package the mod-oprhan modules for the prominent distributions.

Yes.. this is technically possible but are you aware of *any* distros 
that do that today?  All I can think of are distros that support third 
party driver sets like Ubuntu to support Nvidia GPUs, etc.  I don't 
think Debian does anything like this today.


> It could also be mitigated by the ham community maintaining those
> packages for Debian, Arch, and whatever the prominent distros that
> ship RPM are these days (Rocky?).

Agreed.. if it would be allowed.  I'd be willing to help Bernard and any 
others to try to make that happen.


> I think it may help to define what you mean by "native Linux AX.25
> applications"?  If that's the ax25-apps/ax25-tools, then yes,
> probably.  If it's just applications that run on Linux and speak
> AX.25, then there are alternatives.

When I say "native Linux AX.25" programs, I mean AX.25 / Netrom / ROSE 
programs an utilities that depend on the in-kernel protocol stacks 
typically interfaced via the libax25 library.



> I have independent implementations of AX.25, NET/ROM (and INP3), ROSE,
> and ARNGLL running in a userspace server in Rust that I vibed, that I
> test for interop with LinBPQ and JNOS2 (not for ROSE, obviously). I've
> also verified protocol correctness and the sliding window algorithms
> with models written in TLA+.
>
> Those protocols live in a server program that exposes a client API
> over gRPC.

Oh, this is great news but does your userland stack offer backwards 
compatibility with the above mentioned "native Linux libax25" 
applications or all new programs need to be written using gRPC?



> It seems to work ok, but I was hoping to clean up most of
> the LLM slop before pushing them somewhere for public consumption, but
> maybe it's better just to push it out there; here's a current
> snapshot: https://github.com/arngll/urf

Thank you for posting this and I (and hopefully others) will give it a look!


> > I'm hoping that the overall gRPC API could be adopted more broadly for
> interoperability between projects.

Well.. there are a lot of ways to skin that cat and it seems people 
always like to do things their own "unique way".  That said, a lot of 
people have been using the AGW API interface but it has a lot of 
limitations and I've seen a lot of resistance to come up with any 
extensions to it.  I don't think it would be hard but we'd need some 
form of a standard to make it interoperable.

--David
KI6ZHD
