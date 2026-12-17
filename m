Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797471732;
	b=ko8/irb5OGoZsIArS8C6hYc1H2OmGkIR7GP5WyuCKZ+PGfJQOHh8U89nY83sP4YPtstB
	 EzB3215x6dyR5dsqpPb/q56wK+HeQzxgKQs/PB8pOO7eu7GlIxrmEaS31HhDnniJO854A
	 wkXYUQBUiRffgJ8qCGvxGDbaAj7YRmoW3pmbagw6MY+BeEmNyPcQjzAJkkXMYlL8iKXYX
	 nWlf9n3SX1yGkCiPwnADdXHiii+qYq04qDujL+3byh8nprUJ4NtI/6ELoC4LkIjWH2lz+
	 rNK0gAe7NVs/fM5Tzo3IWLE2amh0j5AWp11eZ0PI5R7MHuneIGPSl7peE5c7PbEvJ2g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471732;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PIwOvBKOmWOx0Z5bKh//WYUt9bqdnb1M1Ox+aEN3cZU=;
	b=oE7MihoUfjs/j6RbNmhn0XWZNZvIYmStA1E8yuW380lggB7YBgeti4OvwsAkHn8QdUpL
	 o4B7FXwYBvzz0XxexC06T7EE1wb6vRcRXtS2WIfZQu3dGrzS3wCtWhy4Zy6DIrYr47fYi
	 GjbFuNNUwXEMqI8bMVxcT902aFpu/zZ3X2tk9OAENLzK9phKrqSvBok17iXZDKf+KlIG6
	 v8Tzo0gOC+drGLkHk70hZ0WgS68Htl7ZAp3IuLO79UqhqaSn24pXgDGT6O3XQydBEG50F
	 4Y3r8fr0KioYPxvWQmtEDjg/Rr8CQVgAVONg4qL2hDqtxT0uVBqJFOUry6aD1byW1rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JH8nHCaE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25A6B606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 01:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25A6B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JH8nHCaE
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4efdc8c20so1505927b3.1
        for <linux-hams@vger.kernel.org>; Wed, 16 Dec 2026 17:42:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797471731; cv=none;
        d=google.com; s=arc-20260327;
        b=WEBYyCWxm8NYT7OP+GqmHbv54J8k0oef+mMkeEDX/6cQNK2xRbAgNfg9M8BddIWG2w
         9j2IMS1g2LvH2nkxgKCG8wn/2U/GkEb/fEUoND+Uz5KecPNk+dyWunKN3NebM9SWyK0P
         oRWSIIP7SbQsI+HIko9Gx4zRoRbXt3wLoeJLndlniNP/s4C2AwPUOfobWaLnj7xh56xu
         EsMVA4JiPyLHghx10iS9RGL1y/7IwMc73OCHJc0lnrP2srUHJKU8AGo4FGPx+Mv1uPdb
         9ljpf+j5Gc9RqqjkRCBxTq2rbC8/DkmsVrRHgN3+k/WG9ZgxjuhbkDnTneMKi1GL9qDS
         X0Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PIwOvBKOmWOx0Z5bKh//WYUt9bqdnb1M1Ox+aEN3cZU=;
        fh=1rj/rcgiL6cwRsdbcwMSDBvYvayt84WaodJUVhFuX2Q=;
        b=T7Mltj7g1PeHCZvSXHMLb7uW2qpZTpzR2bMoSyK56R9UQGAaRQWLTq9RtrTYz5GUvP
         btCMmsqYkNID0Kcc0f5UM6yLscr09OdvfTXwXuLuTEl0PkKnb+OSQxmKLzphSubPribo
         7je5IVNuuxeNxpWXkGx6YEEgxKLYBd87S+Fp5HzAuSio0lRRqQqCkqGpruHNrSzvPcav
         MKElRwo16wb31NFsXWf3hT/k5/3HyM9v/jUv2XP2ejV6bUncRw/W9L+DpnfNIWnMlYav
         tH3r2c5kNY5DNv0M9YEiNYslD7QD3q8ZVp+AUwI+kcHdka8Lx6PrDusPl27xt6IdzdtZ
         i79A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471731; x=1798076531; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PIwOvBKOmWOx0Z5bKh//WYUt9bqdnb1M1Ox+aEN3cZU=;
        b=JH8nHCaEYZ6G3VEvMJPJfA2UatWrJvfuZ0/3CSu9//JbIfTEhdwWagyBRRsp/ELV80
         k7tNjSCurceDtTW2h1rMenkkywkRrmyBhq6DHcDIRsFfgzq04yCNN6sbwkRTTgycNl54
         5O+ZswBVj43+3XENRx2HeTSzA90wRxRZyDs95urPTWckOkDiNMBo8fXHfKefHJNb06lX
         DvdPro1/4U/0E3bSMaGszOeTnqg4Pw7Uy7B0XtI7TJwhl60qsphPNjfmXZ3H9o0yKcAV
         TjMUfAzOopthMq6wyHzdCykJ70Fn+FC4gZtf8F03LpYQhUEssi0yzG3D+Qh34qcB9UCT
         I91w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471731; x=1798076531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PIwOvBKOmWOx0Z5bKh//WYUt9bqdnb1M1Ox+aEN3cZU=;
        b=g7FNz6miyAdAzaOAgRUR2dumlHRdZ+zLbldDl2zSPJvdhP9L0p3YFXFwTyAU2Vv/ic
         AjeTl7ufTOKYXuW1n50T8iNGKgkMlAcTgQvTIZAvLWgcwz+9nCDjUhjrJMP6ppCLIkIm
         tg0dQt6uIZVoJMM/byswaBcORQUT8a9SK9HdrHlQW9IFAhQtUAPVJM42yjoK6bRWdGF7
         SlfSo1UqfNJ0vHbkp7WuE8V0BUQOcSM7g1xDqBxwjvtVH8vSe68NkOTfhJLCmYDjtr18
         4hwound2C95oQmP3tUy45CKDPzRHCyBu2nZgn+zpkoFgWVWm3+1FtOSjl3ECKHINi2Yn
         n72Q==
X-Gm-Message-State: AB4q+uGaWwser36WDQ/J8ikpvTjZm/oa+pDl+jTRq+ZpqeeWtkxU6qJr
	LnejufVbgiFIqAnbVql9bsGuNZ+6NaEQIZw8P33Y2ErN5F3z86+O6bWnqY/EZ7RpzbpTzK8JWzp
	uPVGtc5WoKwQimJ7luTptfhPhYqTHH/7O8yJV
X-Gm-Gg: AZFdTZcYqnlrIK1gN2K5WSYZJ8hABKMEP1JfT0da7ucJGndLvEz9Kbw9Ln82n9HV0kp
	i+qKuNkqN8quWdGkHxR/476bipBRAKXJd6N2VZyxw080pbbNHrQxt83KfKkQumssGlqoW7vM/Iv
	nh3oCLRvMWxd7jFRoRrN+TCaRlmahl/sUq1IJUNb6mCRI9m4LSUov9RCA27Mwa79vOH/kq/n4Ja
	SIc0ZKe3GxTXlk7RF6NCGDA6q/9oHpFvwVxAQcES6Or+jCPvI1fVUZ5ZRFFzEBybetXBexIMCyd
	0bmgELn9OXjB0uMmbupUuaJSMiKIlN1LBK5RB4LTiwRQLNTlS8d1t3Y1t0T6WBSHudaO7M6iz+6
	tovpkIBQTKcLGCSoDcSknAAENkSC3ka/ZlfU7Rbm2J5rPinf04KrpO2SiWxniD6s2hUwk5qGOnB
	Fks0Tnbw/bWFu+2vYfxdxlV/VsQZwHCk/dluYIGZd+S2uor/N3nXsoGuoJtgC+rh9fg5+vzgk9t
	uGmwCRrmzPn9A6i7Gl6jNhszWg0dEmH9NiTXpXuNH70Sp0KeMtkQ5vpcYs2
X-Received: by 2002:a05:690c:60c6:b0:8b5:6e9:2183 with SMTP id
 00721157ae682-8b7d86a7c1amr550717b3.7.1797471730837; Wed, 16 Dec 2026
 17:42:10 -0800 (PST)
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
 <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net> <CAEoi9W7_GEn=FPOU==jqC9pwoA22zLx2rs-wiFHJVUa-GsB+jA@mail.gmail.com>
 <a97d2c14-2f6f-accd-8027-11563c97d916@trinnet.net>
In-Reply-To: <a97d2c14-2f6f-accd-8027-11563c97d916@trinnet.net>
From: Dan Cross <crossd@gmail.com>
Date: Wed, 16 Dec 2026 20:41:34 -0500
X-Gm-Features: Aa3M54paGwk4EDwER1xJy1TuXYQUi3poeMWiTsnylxfkEoF9kFGf4sXJGnYg8p0
Message-ID: <CAEoi9W7nDgA-6QE+enWQhaE4326poqeF1g-U2MCQaTF_PuTUnQ@mail.gmail.com>
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: David Ranch <linux-hams@trinnet.net>
Cc: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:22=E2=80=AFPM David Ranch <linux-hams@trinnet.net=
> wrote:
> > than it had _in_ the kernel in the last 15 years.  Getting back into
> > the mainline distribution would put it back under the aegis of the
> > LKML and its change process, which is much harder to navigate than a
> > PR against a Github repo, followed by emailing the LTS branch
> > maintainers.
>
> The main challenge here is if AX.25 packet support isn't built into the
> the Linux distribution, many prospective users won't be willing to
> compile 3rd party kernel modules.

First, there's a difference between what a _distribution_ packages,
and what's in the mainline kernel.  A way to thread the needle here is
to package the mod-oprhan modules for the prominent distributions.

> Worse, this increases the risk of
> Linux distributions dropping all native packet applications due to this
> which will make things even harder on the enduser.  This could be
> mitigated if distros switch to supporting Thomas's new effort (below).

It could also be mitigated by the ham community maintaining those
packages for Debian, Arch, and whatever the prominent distros that
ship RPM are these days (Rocky?).

> > Further, Thomas Osterried has done good work extracting the stack and
> > porting it to userspace: https://github.com/unix-ax25-stack
> > That is going to be significantly easier to maintain going forward. l.
> > I've got a stack I'm using locally that is similarly in userspace,
> > written in Rust (it's too sloppy to post at the moment).
>
> Yes, Thomas's work may be the saving grace for native Linux AX.25
> applications from potentially getting dropped out of various Linux
> distributions.  This assumes distros adopt Thomas's software as a
> replacement.

I think it may help to define what you mean by "native Linux AX.25
applications"?  If that's the ax25-apps/ax25-tools, then yes,
probably.  If it's just applications that run on Linux and speak
AX.25, then there are alternatives.

> Please also note that Thomas's libax25/ax25-apps/ax25-tools code DOESN'T
> include an AX25 stack.  All of the AX.25 protocol function is translated
> to either an external AGW stack like Direwolf or to an independent NOS
> stack (Thomas is focusing on WAMPES today).

Correct.

> There
> are gaps though.  Thomas's solution doesn't cover NETROM just yet
> (though it's planned) and ROSE support is currently NOT planed for
> his solution.

I have independent implementations of AX.25, NET/ROM (and INP3), ROSE,
and ARNGLL running in a userspace server in Rust that I vibed, that I
test for interop with LinBPQ and JNOS2 (not for ROSE, obviously). I've
also verified protocol correctness and the sliding window algorithms
with models written in TLA+.

Those protocols live in a server program that exposes a client API
over gRPC. It seems to work ok, but I was hoping to clean up most of
the LLM slop before pushing them somewhere for public consumption, but
maybe it's better just to push it out there; here's a current
snapshot: https://github.com/arngll/urf

I'm hoping that the overall gRPC API could be adopted more broadly for
interoperability between projects.

        - Dan C. (KZ2X)
