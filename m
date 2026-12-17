Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.78.144.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797466927;
	b=duW8OXu9VqfyHLd1veCNYy7qdeFXij+8bq4gJC2aQ5g4qGkVqpOUmJ4ceMhFU6Bo+4Zs
	 gZLIbZJqF1w5YVppE2RgxFr6ugaZdC+PVw9mlKIiEUaPwYFqHGwCQNu+SDwzAgsfKGtdj
	 TRR24QDMet9adeh/quo6a9KdP3zu2Z4IEq86QO6udXItFwE59yasbI1FXy4j6KOeCOlDP
	 BnFvvVeQHWKaJiHf8Z+JaAfn+yCdeWBuLEt3r5FqZk6kb+G+d6sYxu0k+DD6U40OgVWP4
	 vOa7hFH06rqZcBhfnJAVwORK4WJjIbBh1Tx0IGsBeBHoHrh8G7+gNBk6ccl8z1Oolzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797466927;
	h=DMARC-Filter:Received:Subject:References:From:To:Message-ID:Date:
	 User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=d/VS5xOJsem3VPRaKdO/Lx8NaPop3KWgDGF+xogXW9c=;
	b=4o2fr8oQmr7YpQ/3nWZp8VM0Ow132LKILgOTRGhszaYVl3JsR0xGd2EONQBvnHexMrno
	 lEvZSe8vyUvQBVzRbjMNCBsMdvOhgHwAjcFU+IXQHmI++QgIdtX2j+os1H3xdCBLHDVbo
	 7IUNtgNl2KxAgw1/LJRFv9mAnAaJD/jr5OCwwRQsqJT3HPGZM98Cdj3w41I76K1ZQbiAg
	 CyHPP8J1oCG+l1vPj0FyIlr8V6nNH3X4JObQw3mvM0zl9As7ezQtyVWNnvz8LwbvHgrAi
	 +fX1GQw+moaEtuxz5tRTBnNJU78R97kH8dPoZsjH0GDJjA61Ci6Pia42S35PEMdEJ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trinnet.net;
	spf=pass smtp.mailfrom=trinnet.net;
	arc=none smtp.remote-ip=96.78.144.185
Received: from trinity3.trinnet.net (trinity.trinnet.net [96.78.144.185])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BEE8606A31D
	for <linux-hams@vger.kernel.org>; Thu, 17 Dec 2026 00:22:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BEE8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trinnet.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trinnet.net
Received: from trinity4.trinnet.net (trinity4.trinnet.net [192.168.0.11])
	by trinity3.trinnet.net (TrinityOS hardened/8.15.2) with ESMTP id 6BH0M0uE030219
	for <linux-hams@vger.kernel.org>; Wed, 16 Dec 2026 16:22:00 -0800
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
References: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
 <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net>
 <CAEoi9W7_GEn=FPOU==jqC9pwoA22zLx2rs-wiFHJVUa-GsB+jA@mail.gmail.com>
From: David Ranch <linux-hams@trinnet.net>
To: linux-hams@vger.kernel.org
Message-ID: <a97d2c14-2f6f-accd-8027-11563c97d916@trinnet.net>
Date: Wed, 16 Dec 2026 16:22:00 -0800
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
In-Reply-To: <CAEoi9W7_GEn=FPOU==jqC9pwoA22zLx2rs-wiFHJVUa-GsB+jA@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit


Hello Dan,


> than it had _in_ the kernel in the last 15 years.  Getting back into
> the mainline distribution would put it back under the aegis of the
> LKML and its change process, which is much harder to navigate than a
> PR against a Github repo, followed by emailing the LTS branch
> maintainers.

The main challenge here is if AX.25 packet support isn't built into the 
the Linux distribution, many prospective users won't be willing to 
compile 3rd party kernel modules.  Worse, this increases the risk of 
Linux distributions dropping all native packet applications due to this 
which will make things even harder on the enduser.  This could be 
mitigated if distros switch to supporting Thomas's new effort (below).


> Further, Thomas Osterried has done good work extracting the stack and
> porting it to userspace: https://github.com/unix-ax25-stack
> That is going to be significantly easier to maintain going forward. l.
> I've got a stack I'm using locally that is similarly in userspace,
> written in Rust (it's too sloppy to post at the moment).

Yes, Thomas's work may be the saving grace for native Linux AX.25 
applications from potentially getting dropped out of various Linux 
distributions.  This assumes distros adopt Thomas's software as a 
replacement.

Please also note that Thomas's libax25/ax25-apps/ax25-tools code DOESN'T 
include an AX25 stack.  All of the AX.25 protocol function is translated 
to either an external AGW stack like Direwolf or to an independent NOS 
stack (Thomas is focusing on WAMPES today).  There
are gaps though.  Thomas's solution doesn't cover NETROM just yet 
(though it's planned) and ROSE support is currently NOT planed for
his solution.

--David
KI6ZHD
