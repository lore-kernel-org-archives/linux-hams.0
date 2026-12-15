Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797330982;
	b=Vl/bV29SefpkQG7+lcgeYK/8g7Rz6mV79SZe1Qc53vmVLxtZU8XuQWOo7nnMYw/6nC6d
	 d1TqHZIfkz/ue264li1yqvhcNhzQvrt/dDB3nuzZ8Pj87f/jrMkYhsNsbVY7aJnQm/Ne2
	 y5Y42SYfz4Jze7enW15NPDt95FUo1R9aObaURACGpozQnUbN7eUfemVe5TIopj86ZJdDd
	 KAymarWv/splBvVs1xWTH3tqDnuxdk7GBxy3AbTwZ68oxDsR5nBqb4Rjp+swa+I1dPQGK
	 8H146y74/ENKLNXw7eZu0LZrnJMTee9D6wzZ7MYdx97/UDVRPsYaX16RqBEmb9o78qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330982;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=vLoOdsmGp3w1MFvg5DhU/s96nK3WD4a9N1nluVH5muo=;
	b=Rc6bvMfUdyRLop65CzS7a0SwNKFtVs8SAOXd75X7XFz/LVmL2EBf6RV/s9eVxucT5Xlc
	 MHxC/r41fsxn4NvsuifSF0yBJn+qq0QfpMuI2plSpI8TewXutL3aUNzzNxAXCYq376ixX
	 03UeoOHaYxUR6S7G4Ci5DRUyVtJcpQAXSjTk/qBo3VWnswT3M+1AWsUIfwtN7q24uL9Z7
	 1jd+Cmq815rG6v2EwEyJ07T0EWGUykv3mScjFFwfh//RQd4sSN1yKSYskrb+46YG/JbqK
	 2AQrMi+dbHVkesiWeZA0LAMpvEQ8bmZgMZdfZ3WoEzKqfvTHhNbbd6pJpctwtcWuZ+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXRF5ieA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D672D606A321
	for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 10:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D672D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sXRF5ieA
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b4efdc8c20so4380697b3.1
        for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 02:36:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797330981; cv=none;
        d=google.com; s=arc-20260327;
        b=j8Jv3zBf+iBZIKjPx+XdsfSTnSozAzAXgVJtqgZD+Rn4nvnDWLcEwmq5tWovRdjWic
         SD0uBzx3Tkz7oaRhDU9pIZuYZpndjpS/n7e85TxVJsLsEuadz0LSbjQlqimEGNH7XB5P
         jSQjuk2ItTtq4oREnpcKntNgdGO7bWo22r/7h4yl7x5HE8HvTdlsotpcJiwuHRjzTX6s
         MqzsfsliQ+erm1V9lFipYrbvrrSWBfscyw3FVn+vDmGb0kj02lTzZXn0IRqcJr/AcXzl
         T2WHLlOAdZ9Wg/+FDFpGOw1cNfl9RVEWcVrc/jCEkXiLlSK9CjihtUSN7wBGjKFq6lNr
         FReA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=vLoOdsmGp3w1MFvg5DhU/s96nK3WD4a9N1nluVH5muo=;
        fh=yvyQ0fNR7evt9jL2wClrmYYCzRjxmggS8kmKCqDY7Yw=;
        b=iQcAo1AECsRIcI1giGC/GbQzC/qmXMbjCU1mYyiFaDLSbS1+p5dVK6cogoH5oWS3Ft
         3gOWPoFB7PJVKKWPecpW5EZ+YFobgAl2Y3xmYdb+3ubnmVAhIantZAc8Ts2CoFtbFVkU
         44hHy/QdyY9E3l6/9HvNKEp684JAhaH5f+X6vDIVeoRBiU26O8p5zETNKolCM/h6zK8e
         H0n/o8blfw6GGffo7rabl0rNHMnBBTWMcXX7x9mXk7ZIm73PU9OlujMcJFdtEtd/5YCJ
         ybC7EYyigosC7rCrR013AX0eBLlNG3/d96sLtNhRErUuPpagTT9KFc91BH2IQOjo7E0a
         7ZZw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330981; x=1797935781; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vLoOdsmGp3w1MFvg5DhU/s96nK3WD4a9N1nluVH5muo=;
        b=sXRF5ieAA66rhljStNfBZKjBnSBQyXWMrabMRWtsFLURMp3LikXxE+jSFrRG00hgh7
         x37/CHpKctmRzGaRS50n2lhdBM12pkwnfVsUsuBrlWSTEoMRoGDYXZyda1biXGl1wFFa
         45aGef7vKc9w5C58G+OWEmkLiubzS/xsmMv7/YAmsXgUFq4GTbUQ4F8qqgN7U12ZerHn
         ihQMODmq9BHTYWKZeVLCsBHwr0CpS5vhVuVhMqr5M6TxmVaL03/4bVp0oj/CQ1Vk9sKw
         dB86/W/pu/hJWuT4Tb91I2u7lFRY1bcgwpigZWj3BPCIrpg0iseyywWBeijz0RVjm4HQ
         vl5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330981; x=1797935781;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vLoOdsmGp3w1MFvg5DhU/s96nK3WD4a9N1nluVH5muo=;
        b=zONI5/PXrR/2QykcW9yt+p98V/JcqaF3ol7zL3rWIeiEJls8HEULYoRtS2kCbxLjp4
         UAfZTxdZ+IAx9iGFwXbSvMCSnersf9k50skEcsS2wfs/F8MK3dtDY9OBk0aiJYtSL+tZ
         eOwjhmWCWWiEVcXmStGheJ16ooWCSYuKalOwUiw9V0OekS34Lq5Gsg/6KR3MTpdn+mDM
         ONV6oKqgc+SHry/q3e78NXblIAiXB9hif5nwATFqDXkE0IFN7APUeIcaXbPQ7gBM/kCJ
         g5WDfx829OXUaaNe3cInhj/8SWFfz+zg0X+17b6xy5yvnZ7AB07/qCZwlMw3fAsf5vI+
         0BKg==
X-Gm-Message-State: AB4q+uFk8yCQ8osPrqrRA7/v/Lei30XQUOmLbmzQsM0dnFRKc0ix8W1q
	l2oFX7tjImz14c/YO9zNrwPvFYwCIGk5VzEA3KQq6SwDKUO+Nzc09omjGhdfqUgDbBemXqBOgAS
	JeQIEBi++qdHz1LLLSzn5Jf1DbHvTdQQnmw==
X-Gm-Gg: AZFdTZc7GcswsTmzSSi/snHJz54TrAUeQvkNMC/QQjWipOjuKOmH4TpzGQllgP/rSZ/
	oaINDa0jJJpZ6+xaW1Z8d1+K5xm4bbXATGimGnDke2jnpeEeA3NSDpwbdQxczytvjJPhelBqsGT
	dq60Q91u02l+20s/uydIcxZY68g7ldWpLXnlZmmV+n3mkkq+iaxHSDKh9g4xeSBB0i5mweATIpF
	Sba1qdqTOkA3mI8DRVG7HgqFl5i0847QxY4JgVp9hUEAXHA61iRu7W2Jrqj2cCKXlJ6Dsme6hM8
	fMqxJdQYKSs1tzbWSpog7UmEH2J45Tdi1Hzwzs6G2FLrzyE7VcjEWApn039N7LnkOa7xm02oecS
	3weD+6RvdUKos6BU2lQF97AqgnyipibDCHcnEQHmKCFrKJrD7VX3Us7VHmJpV9Qy+W3/u3PkQsd
	jiVkWiHlbp+xRv8dP+VW3kQFFRg/EPmPdi1y8=
X-Received: by 2002:a05:690c:a648:b0:8b2:bb94:8cb2 with SMTP id
 00721157ae682-8b777854322mr32578337b3.35.1797330980615; Tue, 15 Dec 2026
 02:36:20 -0800 (PST)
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
Date: Tue, 15 Dec 2026 11:36:09 +0100
X-Gm-Features: Aa3M54p_FKkQfYqGaD9E3DzLNRiRELEzSLBW11BPxRBNPC2PZwa83DH0oIZbgjo
Message-ID: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
Subject: FPAC mini-howto: a ROSE node in a few commands
To: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello all,

A new mini-HOWTO explains, step by step, how to install an FPAC packet
radio node (ROSE, with optional NET/ROM) on a Raspberry Pi or on a PC
running Debian or Ubuntu. It is written for hams who are not Linux
experts, in English and in French.

Once Linux is installed, two commands are enough: one to download the
script, one to run it. The script
- checks the machine,
- installs the AX.25 kernel modules, libraries and tools,
- installs FPAC 4.2.2,
- asks its questions (callsigns, ROSE address, first neighbour),
- starts the node, which then starts with the machine.

On a new SD card, on a Raspberry Pi 3B+, it took about 12 minutes.
No desktop and no 44 address are needed, only one UDP port for the AXUDP
links.

The guide is on my web site, http://f6bvp.org/fpac-mini-howto.html
A second page, fpac-headless.html, shows a full example of the answers.

It is a good time to try: kernels 6.18.68 and 6.12.122 have just been
released. With them, 122 patches for AX.25, NET/ROM, ROSE and their
radio drivers have gone into both long-term series since June:

ROSE 52
AX.25 30
NET/ROM 29
radio drivers 11

They cure crashes, memory errors, stuck connections and data lost when
a link is closed. Many thanks to all who wrote, reviewed, tested and
applied them.

Debian 13 uses the 6.12 series and Raspberry Pi OS (trixie) the 6.18
series, so their normal updates will bring these fixes a little later.
Meanwhile the script builds modules which already contain them.

Please note that AX.25 was removed from Linux 7.1: FPAC needs a kernel
older than that.

Reports, questions and corrections are welcome, and I will gladly be the
first neighbour of a new node.

73 de Bernard, F6BVP
