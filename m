Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796299108;
	b=0bDuBhDiCKx0aGGytHQF3JIRGAjZfhqI7YcapIAh8o9z6FgXB4UDaHmiNwqh1wLLbaB3
	 h2aTCyEJNYDsO2ACJ7lGE5gWp/FGGA4L/63MLFidh+cKHD9AJVR2ku85//NyuOAEXCdb3
	 VbztEaAsiietqjsdELzN8aRnNETlHYLUCMt27kbGMtNmfHKW5jml54bGShjEOJ0L6VqLo
	 jY04T88mRyZP1it6WaMJUhMGZ/7O6027cWsJyOT62mndSRT+jnwdWkNeNIdBCd2HliyRF
	 sTR9aLw2at3Vpur/1lYlW48+hRHsXkOpkjzV1mm4UctKxO876K/kNrx6fMaAM/i4qWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299108;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=39Jd/4YyY+dpj4D0E9iR9Z88PbtP9L73EcuFH1GBTJk=;
	b=k1N3g/UE68hyBZy7N8Mk2o3bn7KILtmLPmikMJ4q1uGgYAxf1sdF79pfka+9bVhmavin
	 hPFbIK07cKfFKuFjzYPsCiHBlR+BeT17jw8MOG0Ia4Owjw5p649w1MzomnzjinnbkqrgN
	 liZiiH0EUQRrXE+mnzwyv9UFwJqKXzV7NwaT6Y3jZIKms5IqtnOxTHECBdO/ATn/Nkrfe
	 p6Kn7hfcN+oNa93bROLb/XFYpjx/LrlS0UDwBExWz1RY1kNYPq3CDv5P7awZxpqGqXCHo
	 MSNmAyeNCTMjaZm6uZ00HClYwML0PVQkZ/1BzJb2abxIiyVwtWPydqAfu1XRhNu6y9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvlkeuIS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.45
Received: from mail-yx1-f45.google.com (mail-yx1-f45.google.com [74.125.224.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DD8606A332
	for <linux-hams@vger.kernel.org>; Thu,  3 Dec 2026 11:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DD8606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vvlkeuIS
Received: by mail-yx1-f45.google.com with SMTP id 956f58d0204a3-679aeeddc6bso14109536d50.2
        for <linux-hams@vger.kernel.org>; Thu, 03 Dec 2026 03:58:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796299107; cv=none;
        d=google.com; s=arc-20260327;
        b=jPQdrn/mCA73++Z1z/Wknn2zz//bhrsnfiHi6cRAxPx9IYQe4V6dqMc4O13FVTsD9s
         GJnWtQxcZz1hvbqc3YkZKCR5O5Tnq5H37ZbvcDDm5fLwEioYAelR/hgrhYIZ04sS5c/f
         H7icVP1jZEzyQeDVhthUa4d0tAMK4FXErsNT3atS65g0N/kaSs1hzYW7l5kEe22mN8aW
         Mh1Hx+zoDZyNmj7xDoKuawDavBCUiYD7ZWn7SGADlyZJ1yXS86+i63m4zCCtS2XuQCRm
         SJNuOS4mVGvTlTAt+SZpa1dIE2q6i9PFxO1YsGR8T/gFH05zm1HszUS508GEXZB/+NRb
         TxRg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=39Jd/4YyY+dpj4D0E9iR9Z88PbtP9L73EcuFH1GBTJk=;
        fh=yvyQ0fNR7evt9jL2wClrmYYCzRjxmggS8kmKCqDY7Yw=;
        b=h66cLN1n2VVWvtHkjQcMKunSr4mgj6kPXqjyUcpvyvZEiY8zVpGczPse4vJBz5pXdv
         A8fxhEo3SRKYabJ5PUBs0jM/LV26DfEP9FF+M1RzNWyzQ7/GiClZkijDAe7tFnmPpykm
         wM6LMJmO771gEMfYUKvIVpcOyUe3G/IzUP2w8rEwsjt2Xu7tC9p0uP1C0vT/HRRpjhWR
         exkWSXZlHWs6bOtEF1YwKgDhHu54ix0vd/4Nd+zFy5ab/DWURmeqWHWfsob61LeMjk0t
         wtxnRS6l0MXpy/86SIcFRWJQzGxJ2ZiWlIjgCQBEGnNagb4TwTwjPxYgifVCTSP1+hkN
         tINg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796299107; x=1796903907; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=39Jd/4YyY+dpj4D0E9iR9Z88PbtP9L73EcuFH1GBTJk=;
        b=vvlkeuISnPS68qsp7pyB4wCljjCWgClDaYYEASVb5HkO0HOPRktIFHeNNDL08H/YKl
         5uLDgS0V3gPr4+IAKIRby1ogKb8lvmV+i1ZqfV9rYMxhMcvov9cuR6nbiR41+q8XN9xC
         jlJ2tQbzpGrdwsOn5nC5+LQb0ib9mB8Pt69EkW7T5y/gaQDuPmvIAOlLCUPhFOoAOjd/
         nfRHEnDMKDLPIwu5DC0NfUwHpaVB8lBUmcyHJG/lLR7wILEUQu8N85pAwzD81Q1umQbW
         dneHkk6ShoArBZTwDNnzaopq3/fN9Hdh0i//91rTuj3dkb9acJ6Ew3xQ4XejpLPIFz1Z
         KLkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796299107; x=1796903907;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=39Jd/4YyY+dpj4D0E9iR9Z88PbtP9L73EcuFH1GBTJk=;
        b=vjwMwc9IQ9AcfS98iG/Jd57vA0oXF2NNortuXbyX38If0hfkO7G2D1VCdzrcLrB8ln
         Rlk4R4fyU5em5lWMABVsFW6ccdrC7YzbthzMk3866soMi++Bgat+wQoZYyLHFxs9bXUX
         fbaL34oacGEtymwsRse80LEFBYDHjyacsyNxP9ygFly6A/Pkn+MMbw0O4bHWSOdNYEbL
         hXTwqEKSRvCvuKbm1t6w2BjFBqUfOn1Kcpl003DgF1AuyUxAsPJQyAMrI+4RpJQA5xjC
         A7jGEu5vemHJRmzA5UHinS2u5DafkLFbsGVwLl8Qi9ObZtjhAOhn/5mDAye4ZNf4hX5K
         RnGw==
X-Gm-Message-State: APuU4Z/Tl7KnCzrQ76OL0OwL8+Slvci6MejWzpxhsIrWYTK+V0Pm01cQ
	E/0FGBIYSqGghbYtW4XWtp2IaZDfOE7g4CBK5+oKMn/SFtnEd74ovbP0ofoiK4zSe5hmKxjOAxi
	/XB7T6RkFNCpPToFS3PsghHmkmJFMBMk0CA==
X-Gm-Gg: AZFdTZcCK3jIiKU1zbargZi9MimKpz5TI2bOye9g5zH5+OGjSiKkspL6tP3yscacAVG
	RtFL+3VyvQM4lLnHDanM2phLZycvWub3NIbgxnrHUrq6cc7ze0E8eQg0CUCMP7WqQKaxhV3B1Ds
	QLDkXftB/x6bb/O06SSkpH+vpN8e2hJqh4AWVqryTzTOiSgy1/j/Dbama6YWrP25NU8OQ06aq9D
	bMajjLmLQ4X8nueAy0bySkibkjHeOZomtqvcfogXVfcV4/Lx0C9o21fuivKep6VrxVBNKV/G6ST
	LWbOYIgQQlclUZZMxby8xDGyRzcXdiwwIwdhS0eILOPz6bwbDfiZgKQmcYKxHDWKerayY7jpH74
	FoKyOz6t9UahzTaSH2q8kT1ZMSkAgoKAvvkE5jD5533myKWBW1ocE/Efmh4KINJL8OzOrIHVnc3
	nRxzl6RYRwhnUN5Q==
X-Received: by 2002:a05:690e:169a:b0:67c:6e6b:2b58 with SMTP id
 956f58d0204a3-67e314f708cmr13300139d50.29.1796299107459; Thu, 03 Dec 2026
 03:58:27 -0800 (PST)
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
Date: Thu, 3 Dec 2026 12:58:16 +0100
X-Gm-Features: Aa3M54ounk1CaR31LECOnfzXGgWbrq17RqVEhlhk_IuopTvqovQr-8PZHCqMBTY
Message-ID: <CAFAa3YDx-xWVQpt5fvQjuE3a6Y==-LqMSPdMecCiLpbnG27tVQ@mail.gmail.com>
Subject: ROSE packet layer: a descriptive specification, and the FPAC protocols
To: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

No specification of ROSE was ever published.
The RATS announced a "ROSE Implementer's Guide", but no copy of it is
known, and the reference has always been the source code.

I have written a descriptive specification of the ROSE packet layer,
as its two implementations behave on the air.
The first one is the RATS ROSE switch of Tom Moulton, W2VY, whose
source code (1988 to 1995) can now be found on the Internet Archive.
The second one is the ROSE protocol family of the Linux kernel.
The document covers the packet formats, the facilities byte by byte,
logical channels, call setup and routing, loop detection, flow
control, reset, clearing, link failures, timers, causes and
diagnostics, with notes for protocol analysers.
It was checked against a 24-hour capture of real traffic on an FPAC
node with 13 ROSE neighbours.

It is on GitHub, repository f6bvp/rose-spec, under the CC BY 4.0 licence.
It is also on my web site, f6bvp dot org, page rose-spec.

FPAC uses ROSE, but it is not part of ROSE.
A second document describes the protocols that FPAC nodes use between
themselves: the FPAC/1 announcement, the route exchange on FPACRT
calls and the White Pages messages on WP calls.
It is in the doc directory of the fpac-4.2 branch of f6bvp/fpac on
GitHub, and on f6bvp dot org, page fpac-protocols.

Both documents were written to help the work now going on in Wireshark
on the dissection of amateur radio protocols, but they may help anyone
who works on ROSE or FPAC.
Corrections and additions are welcome.

73,
Bernard F6BVP
