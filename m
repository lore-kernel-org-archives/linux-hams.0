Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.78.144.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350128;
	b=qBUS8VNej8T0zfOksLj2E6n5UU32LpJznzFBK/EJx3tLSZbL/Y58qYSb5Rp6NabgyXC3
	 fewQmqq72Do5hqs/EwpUlRvBwt+wlUfd4fOZvrK7N/khXtYbruzs5wmoTibEhCytwX1ZB
	 wyDtzZYJvvYhAb1BBJKW9YEdspf5ylEg/j/0kE2CtFQnvs5nsZI7Ajo3qm2qWwTw+SDY0
	 jj89TSr5c0JJts78C+YJOEOTWOnxZFgY6D9vAH49Wp5xkqf+AzDvEioqQwokFCGormSgl
	 nxQQnEWyPwbk0jGS7e81AZ6zbQIAbPWR8+oVkGFpREoZ9XR7fcnCDOhy/BQjzlmaSoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350128;
	h=DMARC-Filter:Received:Subject:To:References:From:Message-ID:Date:
	 User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=qpVSLsRUBrYK+9bryV81u1q9dNz/be5IAkvSva6/HuA=;
	b=crUdNe83Wu7LMBVjAxA06N5z+MQikGswFn5cxUBnqFWuvRo6mg4cqMmMUDlDnBYYCb94
	 Wk1GTxLTbDJduTt1hxMkbg9yZyq6xP3guz394XzgFpgGr5ZqlKm55TZbwfVNDXh1yKabl
	 AC5jaz4YqNbUh83pGN8Z/1ntVGmZ4JKddOSqqniKPKzrg1/yfRVIOB98NWukOVRVyzxPg
	 PVAnItjo8n1sxk0BSpYB5MQrWScfmaA/f987SZX7r0oRXYDJsD3aJGwj9RUw9Rc1K5jNB
	 TxFoK086c/qT5Qv5pZyvDThnsAq3NQVq3+1VCIFhdA/1HeC8uSycFYT5uW4Id4TeL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trinnet.net;
	spf=pass smtp.mailfrom=trinnet.net;
	arc=none smtp.remote-ip=96.78.144.185
Received: from trinity3.trinnet.net (trinity.trinnet.net [96.78.144.185])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5B424606A33B
	for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 15:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B424606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trinnet.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trinnet.net
Received: from trinity4.trinnet.net (trinity4.trinnet.net [192.168.0.11])
	by trinity3.trinnet.net (TrinityOS hardened/8.15.2) with ESMTP id 6BFFtL5g023226
	for <linux-hams@vger.kernel.org>; Tue, 15 Dec 2026 07:55:21 -0800
Subject: Re: FPAC mini-howto: a ROSE node in a few commands
To: linux-hams@vger.kernel.org
References: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
From: David Ranch <linux-hams@trinnet.net>
Message-ID: <1fd17b2f-5d96-cbc7-6423-81310995cd90@trinnet.net>
Date: Tue, 15 Dec 2026 07:55:21 -0800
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
In-Reply-To: <CAFAa3YCQFiG9mk7H=DCaWb6QEqRnkHD-GkpP-GonpFxP0YdWpQ@mail.gmail.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit


Thank you Bernard for all your hard work on getting all this long 
standing issues resolved and bringing these protocol stacks up to 
snuff.  Are you aware of any other issues that need fixing?  Beyond 
that, any updates on proposing that this code be re-merged back into the 
mainline Linux kernel sources?  I feel that should be the ultimate goal 
here to restore this important area of the kernel.

--David
KI6ZHD


On 12/15/2026 02:36 AM, Bernard Pidoux wrote:
> Hello all,
>
> A new mini-HOWTO explains, step by step, how to install an FPAC packet
> radio node (ROSE, with optional NET/ROM) on a Raspberry Pi or on a PC
> running Debian or Ubuntu. It is written for hams who are not Linux
> experts, in English and in French.
>
> Once Linux is installed, two commands are enough: one to download the
> script, one to run it. The script
> - checks the machine,
> - installs the AX.25 kernel modules, libraries and tools,
> - installs FPAC 4.2.2,
> - asks its questions (callsigns, ROSE address, first neighbour),
> - starts the node, which then starts with the machine.
>
> On a new SD card, on a Raspberry Pi 3B+, it took about 12 minutes.
> No desktop and no 44 address are needed, only one UDP port for the AXUDP
> links.
>
> The guide is on my web site, http://f6bvp.org/fpac-mini-howto.html
> A second page, fpac-headless.html, shows a full example of the answers.
>
> It is a good time to try: kernels 6.18.68 and 6.12.122 have just been
> released. With them, 122 patches for AX.25, NET/ROM, ROSE and their
> radio drivers have gone into both long-term series since June:
>
> ROSE 52
> AX.25 30
> NET/ROM 29
> radio drivers 11
>
> They cure crashes, memory errors, stuck connections and data lost when
> a link is closed. Many thanks to all who wrote, reviewed, tested and
> applied them.
>
> Debian 13 uses the 6.12 series and Raspberry Pi OS (trixie) the 6.18
> series, so their normal updates will bring these fixes a little later.
> Meanwhile the script builds modules which already contain them.
>
> Please note that AX.25 was removed from Linux 7.1: FPAC needs a kernel
> older than that.
>
> Reports, questions and corrections are welcome, and I will gladly be the
> first neighbour of a new node.
>
> 73 de Bernard, F6BVP

