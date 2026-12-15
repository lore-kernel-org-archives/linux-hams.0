Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797368770;
	b=bBXiA/ePm+BXIaWLA09qgw3k73+MCCTtz15Q6dMn4Rj72rKjEaNI4g6WlOGHDIebjpi3
	 NHMyCvXT3hwTA66dY8dzDtV59k5FcO4NZWZRGY8xZD87xIpiHtbYAggU/zzEPrckBhzkG
	 98fteZw14ORouQX0JeT8V21Q9Q47MYLHLwEtd3adnspLfP6N21RjNoPHKMgUVEOkjLSb9
	 x0ySdJMgW44SN2mHz3ur3ZJqemNu7ojUlNV6EltkVTjFh9sHbWPuKsm/zYNhwP+jpY8aC
	 iY2TJhHDk11zRY8D3oVz4JlH3N7AOJpjiAGhTt+Dxtiyj+MdjW0VzNoeLM0MseYv1uQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797368770;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IeIYDaJ6K9yw/DXmQwN9eDNCHH/9pCYzre2lMxLaLDE=;
	b=eDl/Tez2MjhasjNp/NHcUwgBIGhHvbcT7G/Lkdr25CZPTHLZ2mVWCX8HInDKvHky+k3b
	 XKVoEUbUh0DDRKFEz/QN94Ot+bztYUxrTK+xwf3MBObt/G7WtCLmATKR346M6ZixHacYX
	 rpW1TAjsqAP1DM951saneXkL+jr3/zTVV6JE9fPOhUi48ToPQj8i14ssYB1u0Q2O3p3Vl
	 v8GCktrZJduA7elvtmdLwZNWXJCucftu7VyXcYkqIrVG3LGykkm76GPzFbjVdL7MhUpcr
	 XTh1HLMVE4P49I5GN1P8LXTVSRp7Wg8tpzaImPK466OJ3i7ww44HxoUySWyS8QMhdkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0PmMook;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69602606A31D
	for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 21:06:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69602606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O0PmMook
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67990a45e02so1368877d50.3
        for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 13:06:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797368769; cv=none;
        d=google.com; s=arc-20260327;
        b=OkbmLbksYIqRBZ7+zLh/usUKoEvrWeb/FyjAixORlH3rFDONizOrPrO7Y0GA2pkTxn
         PcLGnloPrMPOld1VA32qBWR9HlnRgbD/Jcbtlm66NEfvv8sNsWfHAkw4djpK+VhavfUB
         vWvKNgZ1J+AdSkHmT4whELM56oyjTeOTg3ZzHkKRDBDeUmAdPVNFs9ixil6m4luevWwG
         8iLcmvlz8j1VhWZJDA5+6mggNrva3ZG1AxirJ13+TG1GIPZLWnJsd6G8hUcJsIGh0pn4
         KN1IT8sCiDUeh7eQiuR9BwbqbpjNmd6UeY/lLIUUuW5vzyI6yUy31cNl585zQfPqx71L
         phhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IeIYDaJ6K9yw/DXmQwN9eDNCHH/9pCYzre2lMxLaLDE=;
        fh=1rj/rcgiL6cwRsdbcwMSDBvYvayt84WaodJUVhFuX2Q=;
        b=QeVjDbblfrY+9efHOK3rYnuTvwst7DxG1d/Kyx06W8VRvRueCf6+TlIkmV3oK5qqS8
         a9EMGs8T1w8vU4IS+2T1j8Wn3x73PV8bHbyXKprdtb1KKBpaxeB8lgUfbE3JuKTNUcJ9
         iS4VVvF9xJiEzBQgDJJp9EPTRRVyF/A9NQ1Yx1jbh5NWsVVogJIbqNOu8C5M97hL3B09
         cK5CY8n9Y57BSq8R5/uBNn8jO9aYJDKPBO89rUsaViMIUOQUhQSAnjIvKIUXL1dD5pB1
         mdhySs9KzGMvGKExeWu1XiCKRqXDXJR7LDxWn0DMFFKdh1mfIbQ+38ItSFJ1UZABTN6a
         U1IQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797368769; x=1797973569; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IeIYDaJ6K9yw/DXmQwN9eDNCHH/9pCYzre2lMxLaLDE=;
        b=O0PmMookbwM6Qv+3296+oX4+P0/InhpHTKNA2VNp83vEz7QSuTI8csKTqADqH6UZ1+
         fwq53t9MgAzf7teRnG4mkJO9h1vRLSE2KzjiHlVUVS8WdxI6IspsKJPF4Gx57kJ2vCzY
         pSSpdv4bA52r0sn23ZTg+i0AObK+wucImo6NP2yIpDi053W4TTJHgJOhqb6kpalqPCSR
         n/N2Jo6wvFX6SglxhAFO2Kses2UaKMz5KIgf0QMD7P7zLkUor4OT+CcPJvCpaWvQKYV+
         dx3rDim+jgN0Y2ofCQ27nMvt7WyQgmTwC53FqqjpRpDvCEDFmkJDV7TpRcUhx/5cpYFn
         TuvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797368769; x=1797973569;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeIYDaJ6K9yw/DXmQwN9eDNCHH/9pCYzre2lMxLaLDE=;
        b=XWLZl0l0iO2cDH1U6a+nFPm88XndGlhGJlEo82k+GuRvtLJQZyu1kbJ46e2X00LMml
         3nIW/UMO0iw7EhZcqemDRfd6enXs9EBwFjiUxXsztbixektp5z4OwPc+7Zy3mCUtK2sa
         phgvwTTcjFLb/iHtJYjuP00j7PURviSGXFq0vZnK7LDtqJrvVvpL1xNJ+WGDXmLXGzCZ
         B28SfQDOIBycrNQRWjDprS1tkGyf4F1RzzibESa9RJ4AuGdGTnQFkUHkBK51aCcEvAeM
         cdIdeA4RTxV//ZZkCtR4aXzDXzeN77tLQ6aX8yBeqeZ6sQsQg49Zfm4yDVP3RoBhaqdy
         eDLw==
X-Gm-Message-State: AB4q+uEZndIzjAYniTOt+SHfRgn8aSX6+tXkpZSPu7XxJ3MaUz0uXp61
	YX9F/ZbOzdEhgAuaLu1NYVyKOVB89E9lPnCHv/YiYwm7x3roE+o3wEBuFaO22+UbiLrWMQ36zex
	TunsDQANTfe+FQOwuCQX11XZy1LZ+3jo=
X-Gm-Gg: AZFdTZfXDTqpDkbIlIusg+3DB6wRUHuMqIiV5bi/6fMACd/+tLoEEm0F2Kh+l6I0t57
	5OM5gqCtED8vN4YU79VwU3Nb5+BT/N3DiO3GaMUIjaGUEazb09bs6LQF8xewGnLms8D1dshNgvU
	sDy7bRvLBTOHCFi8BuZy10AUonRcnRMrLrliDNrERGf2bdSKbuRDVw7Ij0s9go3xK4TQMs7P5tz
	96clj4F3s0U8SxBqtmR5bLOYDrOSY/ICpzybjNxgQmz4MZ5ia8fe1dzHtJoPzZHfLwAYiX0+fUV
	D2G2onMbg1Da9E/K/MhPEyXHDlGhObshFC1RYHRWU2xttuIVRSSSfqY8U6m5SssUZlxWS1YjrEI
	SWgCNtyMWifN7MpRtRlhj0JMyQNHK0pDQLrbZFLaFGQpDuf6tKv5nOZJl9FA7H3tNHmnlN670ql
	AhbxZMYeO3p/e3qdSIRB+3XRvctXks20GrHz9l2YlQJYuumV8GainBwzwtdLdDjATfY1uBGD5Sm
	0vQZjZR6tUPfkdcHpiP5dDa1g==
X-Received: by 2002:a05:690e:140f:b0:680:48ac:6a7d with SMTP id
 956f58d0204a3-680a3f4e0a7mr180698d50.5.1797368769234; Tue, 15 Dec 2026
 13:06:09 -0800 (PST)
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
 <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net>
In-Reply-To: <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net>
From: Dan Cross <crossd@gmail.com>
Date: Tue, 15 Dec 2026 16:05:33 -0500
X-Gm-Features: Aa3M54oqVVAvPVWDHsWNzO4O-UMPTj2Uxy9RlwvGhr-DLXDSUcNNPEB_PrtMHkQ
Message-ID: <CAEoi9W7_GEn=FPOU==jqC9pwoA22zLx2rs-wiFHJVUa-GsB+jA@mail.gmail.com>
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: David Ranch <linux-hams@trinnet.net>
Cc: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:55=E2=80=AFAM David Ranch <linux-hams@trinnet.ne=
t> wrote:
> Thank you Bernard for all your hard work on getting all this long
> standing issues resolved and bringing these protocol stacks up to
> snuff.  Are you aware of any other issues that need fixing?  Beyond
> that, any updates on proposing that this code be re-merged back into the
> mainline Linux kernel sources?  I feel that should be the ultimate goal
> here to restore this important area of the kernel.

Goodness I hope not.

The reality is, this code is doing much better _outside_ of the kernel
than it had _in_ the kernel in the last 15 years.  Getting back into
the mainline distribution would put it back under the aegis of the
LKML and its change process, which is much harder to navigate than a
PR against a Github repo, followed by emailing the LTS branch
maintainers.

Further, Thomas Osterried has done good work extracting the stack and
porting it to userspace: https://github.com/unix-ax25-stack
That is going to be significantly easier to maintain going forward. l.
I've got a stack I'm using locally that is similarly in userspace,
written in Rust (it's too sloppy to post at the moment).

I appreciate that Bernard is keeping the kernel stack alive, but
really, the future is userspace, not the kernel.  I could be convinced
otherwise, but I have yet to hear anyone articulate a good reason why
the AX.25, NET/ROM and ROSE stacks should be in the kernel.  What is
the argument for it?

        - Dan C. (KZ2X)
