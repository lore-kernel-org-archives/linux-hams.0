Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.35
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796276734;
	b=HyfPVvXxGAIPHb9YHKWVyr/LhJsVjMZQgLrlB3MobKPjqn78Y1kS5j+9y9KtiNi9h5jf
	 VK7jnRLtfB20/ELHxE9uJZhnaJ2D1/xZWEVNAms+tdyzDg/GQCugsV9EbeVx4CboZ4C6z
	 IFyXz8/Hp3W69ItW3IwdTB5TJSFIl5IDaIDrWv8xwcx5uDQg4+lqfYVk5a7ekbHZr09FZ
	 oqMYZJNmUVb5zVAICaynin4g+iZtV/c0vFHO24R+hlz85ysY93oOA0FXA09UG378M+TBg
	 JKdqtFbKkSUVSOUduI5yZAiXwhikfp592h1evGUfl31BRqsbrRSsp+CtRm+0b+mJKQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796276734;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:References:Content-Language:Reply-To:To:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=W8qmoa4sWxE+NRZabRUGkk9tT8ogeqoU//2oZYVGYHU=;
	b=cl+8ZrY5bAAHr94JwPav8sQsDNf/UYZs/tvxcPGWl1BAMt/TEOjSnWvynT/5oIxVMGZp
	 4mf9CQwzF6oOve2Z3/zjZs/l9WYXmf8uecBhFpRpRmbiaC/tiZFzk0QLpjrMeMI2JFgv3
	 kanMhDYXvzStfHC73PnypxLYT2e76w4woBN6w7o69YzCVO0Sfv/vOqrcEPHOaLdrw4t9l
	 lVFwlBni3PuW8GFuClwuZyc8YETDkHHJnAQ+pUQmX8YCA5F27C6k9qcoC004Q4Az7jpij
	 4e0+mkFTlYfKBbXhgQPtzf61RMAz2GyZamCHJZEiU8BAWTPWBn8GTHmtBqtYeWgHx3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=qso.com;
	spf=pass smtp.mailfrom=qso.com;
	dkim=pass header.d=qso.com header.i=@qso.com header.a=rsa-sha256 header.s=mail header.b=Xg7iJUOY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=162.216.242.35
Received: from mx1.wiredblade.com (mx1.wiredblade.com [162.216.242.35])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D70606A322
	for <linux-hams@vger.kernel.org>; Thu,  3 Dec 2026 05:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D70606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=qso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qso.com header.i=@qso.com header.a=rsa-sha256 header.s=mail header.b=Xg7iJUOY
DKIM-Signature: v=1; a=rsa-sha256; d=qso.com; s=mail;
	c=relaxed/relaxed; q=dns/txt; h=From:Reply-To:Subject:Date:Message-ID:To:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=W8qmoa4sWxE+NRZabRUGkk9tT8ogeqoU//2oZYVGYHU=;
	b=Xg7iJUOY8q9ivDFfIhsyHyIsua09gd8el52x+xUvMImE+gAYhhUkvOeBVG7dE6y5xQTSr4NlVF7BKMDjmxU3gFFUUsCE67XNe8QoNLZirksaBArKbFZvV0qfLLvqZiQFPE7HVWIdx1QU05LU1ijpsYm+JxRXrRKwwcmIeK5HkrGGMBEQ0ZKU+yj+QMws2oBqmGkYTlKF0fU6Q4PQCewkD8wkU0BqmHrUnRdUCuE/Nn3VeU+h3wsFF38wjz
	xpb2zCS37z4sXUw6JUP57duQhGDpWeQRrvq5vysYp+FoJ5JMMBMRPKRysc3vlwyjwNWsHnxntX93T1Ij3HElNkvcETew==
ARC-Seal: i=1; a=rsa-sha256; cv=none;
	d=dynu.com; s=mail;
	b=xx9bash/midbaCtHvOmW/FH8e+Qqq9Ma1pFFcOL8o2QGKMcBLaKdTGjofCnZE4eeWedvpwj1lSjK4Zb+kg8pPNAWrLij+8qSxv8fEJ8QTn/Hqrl5Ql4tv24CpIdh6YSUYdTrwcIM0XIAPWok34kDFpycMXPJuhDJT6mbeNyOmHx/iXD/J53e5YkfeclOnDsUusQpsOlOda3uM8HOl0syIEVZzwZwb1489+J3ShUrc6bGLYnPkQW7yy/ulF
	KRbl79s5BJCh/7rwMtQn5yunqSZeoQcHieMh40+XfbWAIGnDlno0W7KsduKYEXTCXYt7YS3r12b4b8VdvBNSGJGiHEEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed;
	d=dynu.com; s=mail;
	h=From:Reply-To:Subject:Date:Message-ID:To:MIME-Version:Content-Type:Content-Transfer-Encoding:In-Reply-To:References;
	bh=W8qmoa4sWxE+NRZabRUGkk9tT8ogeqoU//2oZYVGYHU=;
	b=FXRz61Dm0SMSGzHv2Xl1Ic/BfjA2/my7mDjVMTwXfn0pMXhdYYNy8qyRP1BKQsfxVpn8915E1AiYkDk2BhPq8rqUT8Tqe0uiDHDk2qQVcav/oLoB8v5Yox+o7ZdYb4fscj7g9gHRRWsjKSQVomXgArm0Y3SogXzWXQnt3EPfxjrZvi6FP+tM8kKqFHBtMGfcXOvKWtaCvcuCV/6TLfzSX7HzaD/aTddUt3T6ejM4ks6gtK8lcimdrdRWH8
	OiRTLJLz+05sMNpvAwVmLrmhOPAcJxy1z+r2UlQxsTIbLqeuczj+K1G422oXsmUNYsOYPKcIAVw59Pk2TPBRdb9q79Gg==
ARC-Authentication-Results: i=1; mx.dynu.com;
	dkim=none;
	dmarc=none
Received: from [192.168.1.132] (customer.snjecax1.isp.starlink.com [98.97.63.35])
	by mx1.wiredblade.com with ESMTPSA
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128)
	; Thu, 3 Dec 2026 05:45:32 +0000
Message-ID: <248c4f3a-afa0-469b-aa80-1e3b7df6d183@qso.com>
Date: Wed, 2 Dec 2026 21:45:31 -0800
X-Mailing-List: linux-hams@vger.kernel.org
List-Id: <linux-hams.vger.kernel.org>
List-Post: <mailto:linux-hams@vger.kernel.org>
List-Help: <mailto:linux-hams+help@vger.kernel.org>
List-Subscribe: <mailto:linux-hams+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-hams+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-hams+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: KB6LWN - Bruce <kb6lwn@qso.com>
Subject: Introduction & JNOS ?
References: <eaf5983c-4b51-403e-a7d9-32c0feb9d056@qso.com>
Content-Language: en-US
Reply-To: KB6LWN - Bruce <kb6lwn@qso.com>
To: Linux-Hams <linux-hams@vger.kernel.org>
In-Reply-To: <eaf5983c-4b51-403e-a7d9-32c0feb9d056@qso.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
Authentication-Results: mx.dynu.com;
	dkim=none;
	dmarc=none



Just joined.  nm hr is Bruce, from Clearlake CA [CM88qw]

70 yo Retired Computer Consultant, U.S.Army RTTY Op.

Running Linux Mint/Wilma v22.0, and want to install JNOS

on the system to start getting back into RFtcp/ip Again...

I notice the 'langelaar.net' site seems to not be answering. Is it gone 
gone ?  or just temp down ?

I suppose I could use KA9Q NOS but I haven't been able to find a version 
of either one (ka9q or jnos) that will successfully compile under Mint 
(Ubuntu 24 based).     Plan to start off with just tcp/ip connection and 
get used to operating that way until I can get another HW Tnc to use 
with my Kwd HF rig on 10m Packet.

Anyone have any ideas where I can fill this shopping list ?

73!


On 12/2/26 20:47, linux-hams+help@vger.kernel.org wrote:
> Greetings!
>
> This is the mlmmj program managing the <linux-hams@vger.kernel.org> mailing
> list.
>
> Thank you for confirming your subscription. You have now been added to the
> normal version of the list.
>
> The email address you are subscribed with is <kb6lwn@qso.com>.
>
> If you ever wish to unsubscribe, send a message to
> <linux-hams+unsubscribe@vger.kernel.org> using this email address. The
> subject and the body of the message can be anything. You will then receive
> confirmation or further instructions.
>
> For other information and help about this list, send a message to
> <linux-hams+help@vger.kernel.org>.

