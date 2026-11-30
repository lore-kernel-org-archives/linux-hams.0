Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796052160;
	b=YHJeTtCXjvb21GX+EJfIpDTz+iQtD807v6mvwzo+7Auw5sy+48dMflLcJQ5Y1uCVH2pR
	 yr4TwmOWHoCV6xzkGsbPJQVXRSbmcf6GQEdBr4TiDiMSD/lxpqEDSKQybHacp68jaYcU0
	 tP/db9iHfNWVqCnyXNv/2eZInVZLPrHgugqHp2pIdaoFth8Kp1z81TUeAy1lpSMg8lNPu
	 XqMaZP3/9EmVcbXKXA5IU1eC963dS8qE30sAg11RrS7NEwj10owXGmpUh3CT3BqFT3aik
	 OB2MTVuH7/mHxUVX/YLCZPCTj+z8cswXYOXvwXMXKJXOkP37hm6HwnzBD987kQHf6CQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052160;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
	b=reLVoLtm4GnMIh+pCMaVLM9DmVoEYJCK7kqrWwQFJiw02k4XsHnQKKLSXNTCq9t7JWTv
	 C6nV7U/6AjaK37GBfd9Q9bynPRH9UfvbuGigi3rqsrjmBQa3mPI2kMqO/+G5FyGoWzZ/H
	 KDervCaovQhZs6AtD/0bIEmh9n2ddnGJajzF+8uCZs5HuBr+JTru7h03ykdXXBzZD2I3x
	 uope7oFcleAVxeJzXnf00LgfhaPLWzCm5eO6kdsjZsmHdtqT8yF4iQATRZBaBpMIX1PnJ
	 OBevaZlKsR9wa6S3TRldzm49MWSkp0YM1bXbMuddXo1xDnO6h3zZjTaTAOMOsDD0vSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E427606A32C
	for <linux-hams@vger.kernel.org>; Mon, 30 Nov 2026 15:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E427606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABBvVQP+
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-675617e81f9so12235990d50.3
        for <linux-hams@vger.kernel.org>; Mon, 30 Nov 2026 07:22:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796052159; cv=none;
        d=google.com; s=arc-20260327;
        b=deh1VOlLx83N697rTraTu/VaZana0iTaAn1Zla06Zd5qP+oFKnbu7nS6lLUKtRV3/P
         xqqlP4xZEmic3DVPNIcz6ekMqRKLJHDbTUpVWVz3WyNiyybFUzY4FODIt8bNAS43n2hT
         Mmc3YfTXyJV+PKYc+GgEg5zLzgkKQcUBmVrOYRLCntXn3zVs1fxsv4ilZdXDeVglWbFQ
         WeI+WX+22civjEEMBv74HXu2z7izdeaEKfaOGe9ZmNGLbl8h7PoxBWdwdeFXLDuv+8bp
         zzOxfmp15gAEJo8JxGzDWS5oEJU4w1jab1EHmmsIZmOjFpY1aXX1/FaGeBuf+RdX2q0L
         bZMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        fh=b4ji4Augq4T7fn7+11F/eQ3Urex5J7hU/tH+6EA3kOw=;
        b=cVKYuCeMvgiKS99sV01ynFsv4WmYn3UTlVfILlENwvwWjVfcFYICcBtiORhQst+ZNo
         FChlPZwJunhkqGeNmXvDquf2GJtgtubKBGu7222iC7tI4+k8YZx3jknhvreW1PrrDL9d
         KFOe5t+UIucVpg41cG9EgsQO9p85TezqmB2zt/LQ+INVKmfzHCGQBrjP3/NPnOUEwcCX
         XfaKJAhml9sq/qtaMLK3maOF6Xnnp9uYJBhs289y1kpqg/WA7D5fXKcgJZUK9S2OAeCE
         SrAeGrLndVZKG8oS+budOGIYMEVzKu07b/DkWvpzjMeadAQZjUISkQfidfZ+P3i63Vy0
         0xZQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052159; x=1796656959; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=ABBvVQP+sAHY6QLuRMmUbA9e4TD1HfkpmfrsKKQ4Buod4V/12WL6+h8BRJCGZbxCUO
         +pBn6kVRSCnb4fcQ9iU0obarJuEHVIqINaBZqRDvZqTVwIQIq2w4GclD5H8EFfNqzYOk
         QigBmofDTeY5LtimmyUP5D5Ml4USulzdRE194dXPKJdjUcGBnzDZDe56wzHCvxcQAhja
         7dfHkC1wCHXpv28Ngjtn3d5IXb5RPusmlwgTCa0Vfu1e88dmXwgEYLnSZ1U3WcUqtuOT
         QCNSSVMiQOQmPoGbO7yWtsd49QDn75NY7Jz36X16+9EkEXTmN6a7jjShFkKLFBuER4l7
         nhMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052159; x=1796656959;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DHPdzE0/dY/0wDYRmxWL0Lx6Eo7F7jVbk/NOfI4qwTc=;
        b=yDIvq1Qcq9ooGzLJm6NluyT93PXfVzDwHMPSeKWmWB60DI3xnPm/pQTyb/xrekSvey
         1IMfFFdgOGxnLFNNT5dPueQ/CsipoKVKmlFZAOKLRYmtnvSOp+lUi24HQ4W/YBs3wUxY
         lgBd9Kz3NxORJ132JC4OTBIm3693dhCLGsEbKN+wFsc1A6Zx6pnw/EPfX+v+UkhdGFg7
         2A9Uu/vluf75Wzm52WNHKr2OdSBP4D95FIqrUBeIUv6t74jRytFSs5ZC3Kzemdsh4xEt
         BiMnwbXeKcQE5SUqjuZh3N7zvnaOKHERN0qq5lHUPhg1llNoFSCW8kjynJDldiha2Hzk
         Elcw==
X-Gm-Message-State: APuU4Z9M7/RCkhVJr13rt1045IjSIkNSxdCTnkxIpySC5aWTOgugBbZO
	DpN/A49OPvejxy6aWEkyyU9E75Ma9hrkn9ncn2HGo8SCWxazu5fAEDuVxGdGvuJ8kFKzkTA0rnj
	raBHEkiqIvIyArndHVzGIGRh5bQjF3DM=
X-Gm-Gg: AZFdTZfsxw4YuXm5balW1gTo+C6aRQ1wJKgUYjeV8Y68KS+Cns+6XrOekF11y2q5VqN
	xXAqniF4lVkmhoFuR1Nttc1A2WLKjOY1jSxe34eTdFKJHRI5MxoANosIGuzVcpUKNkgY+8Cn1SF
	uaec0JXL09zmza16jdhKruxfIGw3mT4OX8YM1hCpm1zqijcmdOuWbvmCBXiSriSYUtyPQeq+9+p
	RCshUoGmCpxtA+GdGJo2leqauaD+utMkcW9gRLCp1Q34Vke5584b5RtjsZURF/reanIHwDLc57S
	sdXtndyUs1FROOcEC0yDpVWxNdIw06rBzL5oaqM92JpAF6nkEFDsJcFdI41CCmsMes3gOFM/NUV
	9VfcObho0h8bN1LSUMRhTtybKsYzjWj+ihQfntxJ4BoIUhae5h4qPUEEisakwz6jk5vXg
X-Received: by 2002:a05:690e:4148:b0:67d:b472:88a8 with SMTP id
 956f58d0204a3-67df4451913mr15364748d50.82.1796052159115; Mon, 30 Nov 2026
 07:22:39 -0800 (PST)
X-Mailing-List: linux-hams@vger.kernel.org
List-Id: <linux-hams.vger.kernel.org>
List-Post: <mailto:linux-hams@vger.kernel.org>
List-Help: <mailto:linux-hams+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hams+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hams+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hams+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123183818.24508-1-ertanuj96@gmail.com> <2026112418-freebee-tasting-68ba@gregkh>
 <20261125104157.265662-1-bernard.f6bvp@gmail.com> <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
In-Reply-To: <CAAnb6FSz3mbTOPmXg3AAq3qJ4NaDxEeG65Jt5K7-aVMiq2_70g@mail.gmail.com>
From: Bernard Pidoux <bernard.f6bvp@gmail.com>
Date: Mon, 30 Nov 2026 16:22:28 +0100
X-Gm-Features: Aa3M54qvhwu3mUcujMSuCDan3f0W0VXRivB-U3CpIK73Dd7Y-VM3OdBJwWc_4L8
Message-ID: <CAFAa3YAEhKBBzQxnUOhEgoWPuM1V55Y=4bXfZ2i62ApXmu=tBA@mail.gmail.com>
Subject: Re: [PATCH] net: rose: fix OOB read in CCITT facility parsing
To: netdev@vger.kernel.org
Cc: linux-hams@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tanuj,

Thank you for the answer.

One thing to know before you open the pull request: the mod-orphan
main branch has moved since your patch.
While reviewing your fix, I found two smaller bounds problems in the
same facility parsing code.
They are independent of yours, and they were merged today as pull request #96:

04f81e5 rose: test the length before the next byte in the facility loops
b4451d3 rose: count the length byte when checking the facilities length

The first one changes the loop condition in rose_parse_national() and
rose_parse_ccitt() to "len > 0 && *p != 0x00", so the byte after the
field is no longer read when nothing is left.
The second one makes rose_parse_facilities() reject facilities_len ==
packet_len, which was accepted with one byte missing.

They complement your fix and do not replace it.
The 0xC0 case of rose_parse_ccitt() still has no "len < 2 + l" check
on the current main, and your two lines still apply cleanly on top.
Please base your branch on the current main.

Once your pull request is merged, I will send it to the stable
maintainers for 6.12.y and 6.18.y together with these two commits.

73 de Bernard, F6BVP
