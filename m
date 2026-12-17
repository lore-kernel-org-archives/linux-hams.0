Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797546520;
	b=U66DwY94zgdoEo1rT612u+x1Fhmj+Rvy2vjdQvGNSL+c/w5KnGusANXEkVlx6M+SE6TE
	 ekulPvJqHv/T7hJ/WgW97Won8BbHNfGBTKKWlg9wDnWHSBq7rqsUoEpmIfNrWNtv6oNI4
	 e4dr7LL3uN61vjuKQk3223tPQ8T4XqLeMGdQcklFet8sWnyjvGQaX3hiImtLyRV1y853U
	 U5nTvbk6hiVSNN6f1KM2/FzFTYCWFk2Yp4hpFJ9HnCtD6ERGnp6y89bJQd6CGcz/fYz9R
	 jLZZluui/70M3tmqcXddaRKzI5XtlTXlJ5lI6Jy70HoYwGRHhwsZNL/4/lZzc0ZWyHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=c9fROk/Tks6ska3Hh/Gog1borEAYr4XcvS2t8C9FaV8=;
	b=ElhM5kBTNC8kgjnghZE9hmM5KcbU3oVJzXkzXcOXhVk6sRTS1pKEXOQJ0AEi7jF0Yj16
	 eRIbcTTv3B/cPPrw9ElhTLElFnpeuhsgkc8gI5xHjEh9DpW93o6lNqUofzpB9tSOj8eIZ
	 ZI/Ia+XQ7kWkuu0fRCxF34omnnE2oF0V9xAnhVARtoTN6bZ6psdtaLEFCesIcHTE+8W3A
	 B+vjRT7cTav3tNS10RECSbY5CHp3NJl59N+HYh1DVqUXbe/TJPj+52AqHxh1AoVPbOdcU
	 muMUhA/zvhdVo0N+T0txoZyE3vErufIz6fsU0rfShKPydA1MRz5LUgfD6hOYYqoMJAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf9pVyuS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48A6606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 22:28:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hf9pVyuS
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-680c8b8d529so558318d50.2
        for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 14:28:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797546519; cv=none;
        d=google.com; s=arc-20260327;
        b=Cds7lpED1JW0RTgM03c1ppd6B2c0v4+kgKuCQo07pkOAYtD7hlT9gCLFeVVccv6DMl
         wrinq3ezwpnYEQaBhfgE5eFiR7jWgnVmvqipNkfmvwq21Pnt6EWt4L+Fz7MDt1BsjvrN
         wRn31nb87i5zBAnnzTxH7uu7aFKUciNhZWrj2W29UvrPaYmQA7N9gyZJKDoDWVNsjK22
         Gsx5R272HbvvjueLh9CG/nCn0x0QcME454KlUgF0TfVaN6r69Fn9Y4PhlbdPmeuLR2Y0
         XizJM3VOufs7MptMQN4f1xHdG/z5mI/oVXflZ/avr/tKj9MtP2CF9t6vN2ChaY6dmbSA
         liSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=c9fROk/Tks6ska3Hh/Gog1borEAYr4XcvS2t8C9FaV8=;
        fh=1rj/rcgiL6cwRsdbcwMSDBvYvayt84WaodJUVhFuX2Q=;
        b=qXl07Dj5uCg/IrJXNB6EBF0hHlQV3B3hnnG76ygdi2NhvlnQRhb9sPEcP07v8w4IQo
         gxhGm0lNnjrtwyofzCr0IywD1BkIY6MqIA5Cuv4AkvJnwoWHvcIjepSztYW7Jh8wa775
         VGNGR2NBvE8XfO4EAwYL+JkW0CdMcTcChC4YY2G2aAawx9OODZo0D+m3/vCb3ziawknv
         bn9Lcb5QVIxJTOLofQT5xyMo4M0J0x9IVb1dolq5Bh6bL72BU7qbAI2PTMBy+jZ2HieC
         PYyyEvOMPVfyLWwo4bW9JMt71vcitWPDGy8T4KZka6inffbuJaI+6ugZNZeKD0NlNGqc
         8C/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797546519; x=1798151319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=c9fROk/Tks6ska3Hh/Gog1borEAYr4XcvS2t8C9FaV8=;
        b=Hf9pVyuSVxXVu1PjM00Ou4M+0Px3b5OnCu5gKXWoY2TrkwlGs7py0sWKRF/nVeOkD8
         9jLZiIyEayw805RZI/pJMqwMLnsMUY29kw7IS8JWrg9m3e5faaan+SFtmUE6i3DD7e6B
         mr78ykYqwb8dtxVuruH5GaO/yCRlsoWTGbVoyYanj6Gd5blAPeJlruEjVuV0GWVfEQM1
         AIpUC/c3X2eAdO5YIj+8sCOSGxorIKgBwZi2ru2t3QU05AWT9iEdEwtNaUbrQ7Jourkd
         SKQoLR3WCNksASaIAlfNo8wDFddZ5j3L9XZIK1j34hLkTYxfcdxUAqGy8mdUbjGVgqcv
         VAGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546519; x=1798151319;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=c9fROk/Tks6ska3Hh/Gog1borEAYr4XcvS2t8C9FaV8=;
        b=k56OqytWzJbrPuDXjpLwI/GVcsUfzQZj7RhjQREPKJ8K6bd4Ko0PMIsd4UBbP6zVeW
         5U7cg1OMkR3TYmFb4EsCgKakXATYU0lkvIxtdwwHk6VfiSjbt1lvlxuQDUb1+v8JXuUg
         Lmhzl0QBAKM27cuqHkfTkq4tFJSJ6wA4SiCmSPedeQe2t97Ar3coeAwAOW5eie32OEXW
         ypscHGcrHE3TmtBBfFIBAWVM5JlWoWhQJnKN+wihHXXh388rblBnNetgmq0raktaWMzv
         1r+yI82l9m6tW5Y0IQ6GfguTC7Nj876YkHUK0wPeCPXr7YKemaBKBK2jHzrG0aaA1xlT
         kd/g==
X-Gm-Message-State: AB4q+uG9SnHOTnS1GeFrfDeyV839GA9Znfr5wMXTrN57ZyzMHaEJ86Lh
	UwKYlPz0WsHAtGzTH2zVaWcY+85IghTqZU/gq53KzFRPMeWGQWiwXlkqGEP2HcTD8LaLfpA3+T2
	zkUrci5ITOLSvuU6ogpXM9vCwNK+mW98PTgSn
X-Gm-Gg: AZFdTZcKCqa1bNErrahY4Ksy1JGuXKX56UmWpJXo2+Q/9Kp1v7vYLsTXkLo/UPGo98Y
	7o7juKQ2UIVjNj3SMyf+VePT4ueqv+KyeEOOcHHo9RxGvffgol1Q5gDgtUuSpP9aCx+9+0BM3lK
	32f2CkFsrdNs2GowjGIcWJ76Soy/BJXUpKvo7AJxBtR5s5d+vyTnxPzSj66D5z8Ev6uW8YIjUgD
	852Ng+wuw3YtqLReiCt5i8+CsCKGLrXWRCybX5AEY9mk3n9IofLDe8VVJ066UFbXBxzJFlnjPOQ
	siYB16FdVD7bCPahxzZp6lzu2G//ClnumgfERyY+CAUop6s/7QywuAoMpqyJn5WEzWDBNjx8zwx
	k2kDdWoiSl1tKNj9ZV9pw03uGi/W4V9e/e4l/91sWSBPoinhUgsd+t6IxDlRtkTv/NWizqgRjak
	XMRNAdByBKgRU6Oxmu/E+xwXXxhwvZIN2mUKHrS9i3y3dI7/MVYD019qWa51YPdWg8FifJisj6m
	ATYsnBXSta1FptekmP9fNpect74wiwUor+1OXrYgP1oTI9ZbJELJLU/+bvE
X-Received: by 2002:a05:690e:138f:b0:67d:bbf9:11e6 with SMTP id
 956f58d0204a3-680bd5bbacfmr1565823d50.60.1797546518790; Thu, 17 Dec 2026
 14:28:38 -0800 (PST)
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
 <a97d2c14-2f6f-accd-8027-11563c97d916@trinnet.net> <CAEoi9W7nDgA-6QE+enWQhaE4326poqeF1g-U2MCQaTF_PuTUnQ@mail.gmail.com>
 <6c1363ea-00cd-29a6-6496-f0a20ff837cd@trinnet.net>
In-Reply-To: <6c1363ea-00cd-29a6-6496-f0a20ff837cd@trinnet.net>
From: Dan Cross <crossd@gmail.com>
Date: Thu, 17 Dec 2026 17:28:02 -0500
X-Gm-Features: Aa3M54rhLFz9Cg7pGUf1R52jf4tD_edHNHv8uHoDBnwcixi_s_sGYunxFImxUBw
Message-ID: <CAEoi9W64N0oVtRc068v=se=Kf4xPe57cxSkTo+fnrMVWTHzf=A@mail.gmail.com>
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: David Ranch <linux-hams@trinnet.net>
Cc: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 10:56=E2=80=AFAM David Ranch <linux-hams@trinnet.ne=
t> wrote:
> Hello Dan,
>
> > First, there's a difference between what a _distribution_ packages,
> > and what's in the mainline kernel.  A way to thread the needle here is
> > to package the mod-oprhan modules for the prominent distributions.
>
> Yes.. this is technically possible but are you aware of *any* distros
> that do that today?  All I can think of are distros that support third
> party driver sets like Ubuntu to support Nvidia GPUs, etc.  I don't
> think Debian does anything like this today.

I don't know.  But if they don't, is it a question of policy vis e.g.
licenses and binary blobs, or is it a question of policy vs open
source drivers?

> > It could also be mitigated by the ham community maintaining those
> > packages for Debian, Arch, and whatever the prominent distros that
> > ship RPM are these days (Rocky?).
>
> Agreed.. if it would be allowed.  I'd be willing to help Bernard and any
> others to try to make that happen.

It seems like a worthwhile exercise to try.

> > I think it may help to define what you mean by "native Linux AX.25
> > applications"?  If that's the ax25-apps/ax25-tools, then yes,
> > probably.  If it's just applications that run on Linux and speak
> > AX.25, then there are alternatives.
>
> When I say "native Linux AX.25" programs, I mean AX.25 / Netrom / ROSE
> programs an utilities that depend on the in-kernel protocol stacks
> typically interfaced via the libax25 library.

There's an important distinction here that must be emphasized: you are
referring to programs that use the _interface_ presented by the
in-kernel protocol implementation.  But that does not mean that they
must use the actual in-kernel implementation.  As Thomas's work shows,
as long as there is a reasonable implementation presenting that
interface, they can be decoupled.

This came up before, around the time that the kernel protocols were
removed.  I remember mentioning the LD_PRELOAD method; this is, I
believe, largely what Thomas as doing (note I am not saying he got the
idea from me: it's a well-known technique and I would expect it to be
independently discovered through parallel invention).

Again, simply using the interface exposed through `libax25` does not
imply using the kernel implementation.

> > I have independent implementations of AX.25, NET/ROM (and INP3), ROSE,
> > and ARNGLL running in a userspace server in Rust that I vibed, that I
> > test for interop with LinBPQ and JNOS2 (not for ROSE, obviously). I've
> > also verified protocol correctness and the sliding window algorithms
> > with models written in TLA+.
> >
> > Those protocols live in a server program that exposes a client API
> > over gRPC.
>
> Oh, this is great news but does your userland stack offer backwards
> compatibility with the above mentioned "native Linux libax25"
> applications or all new programs need to be written using gRPC?

It does not, mainly because it hasn't been a priority for me.  I have
very little interest in the existing tools.

Personally, I think that the gRPC API is a better interface for these
protocols.  But, I don't see any reason why I couldn't provide a
compatibility shim library for the existing interface.  For that
matter, I don't see why the unix-ax25-stack implementation couldn't be
extended with support for AGW and gRPC backends.

> > It seems to work ok, but I was hoping to clean up most of
> > the LLM slop before pushing them somewhere for public consumption, but
> > maybe it's better just to push it out there; here's a current
> > snapshot: https://github.com/arngll/urf
>
> Thank you for posting this and I (and hopefully others) will give it a lo=
ok!

Cool.

> > > I'm hoping that the overall gRPC API could be adopted more broadly fo=
r
> > interoperability between projects.
>
> Well.. there are a lot of ways to skin that cat and it seems people
> always like to do things their own "unique way".  That said, a lot of
> people have been using the AGW API interface but it has a lot of
> limitations and I've seen a lot of resistance to come up with any
> extensions to it.  I don't think it would be hard but we'd need some
> form of a standard to make it interoperable.

I looked at AGW and decided against it for a few reasons:
1. there's some pretty weird language around copying its design in its
description,
2. it's an awkward fit for lots of uses; it's neither very expressive
nor extensible, and
3. as you noted, it can be difficult to change/extend for non-technical rea=
sons.

I also thought about the sockets API explicitly, but again decided
against it: I go into this a little bit in the packet API design doc
in urf, but in a nutshell, the amateur radio protocols come out of a
very different world than the ARPANet and Internet traditions, which
gave us sockets: X.25 came out of the telco world, and the way they
meant to program those protocols isn't a _great_ interface for
sockets.  For example, X.25 can elect to decline accepting an incoming
connection, rejecting it with a reason: the original ROSE
specifications supports this.  But that's not a case that is
gracefully accommodated by the socket/bind/listen/accept model exposed
by sockets (and used by the Internet protocols).

Btw, I think that the Linux implementations were written in terms of
sockets because, frankly, that's the interface that Linux offers for
networking, and it's ok for AX.25.  But once you're outside of the the
kernel, you're not constrained by the interfaces that it presents, and
there are other historical antecedents that I think fit the problem
domain better: System V Unix had something called TLI that was at one
point standardized as XTI, but was subsequently abandoned as it became
clear that the Internet had won over the OSI protocols and sockets
were what most people writing software for IP/TCP expected (and,
frankly, TLI and XTI were both just weird.  Linux never supported it,
nor did the BSDs, and to my knowledge the only open source OS that
does is illumos...and they'd rather not).  Anyway, the point is, you
don't _have_ to implement XTI or TLI, but you don't _have_ to
implement sockets, either.  It's possible to come up with something
that draws from both and is custom made for the application domain,
expressed as RPCs exchanging typed messages.

Personally, I hope that people would (strongly) consider the gRPC
interface because it is designed to side-step many of these issues of
these other interfaces.  Certainly, if a libax25 backend or
implementation that made that easier for compatibility with existing
software would help, that's something one can do.

        - Dan C.
