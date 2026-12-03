Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.78.144.185
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314083;
	b=wpfaTLSGX5oweTYdIUFK0WvL8LgjMrrjaBIj6y0N2hQIcvKMOuKOMA/QdxPJvdpgjlon
	 4H/0df+kEmB2aGP/UFQEjh25Jwdn4l95atsnxGqy8fPUMyJryTrDBGfPQSbEBtBqQucmx
	 pap0c3o/Rw5jBkcxgw1V/xCUYVackk2AHm9ECSbBb6KdhIjATMn9pDdvDebhMPBkqwsMe
	 zIb/hpF0NSo1leycIRfLioTigQuqlMacg67nVaAKrAP7NECV31bKJYejx5haJruk7xnFM
	 4QGS9YpRzY3u+HqH6bB13OH0R1VhU6EmRLh5LjdiSUxSEpTVX7K/ZL3HUUEsuzD7B6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314083;
	h=DMARC-Filter:Received:Subject:To:References:From:Message-ID:Date:
	 User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=CFnNL/UcSXlYMdw4VlNfTMPvwWhGTP82LlFiHIudKaY=;
	b=5pAG6su0Owvn7XhvkBgX5sN5aSwhJzxmhS+XLS+FRntj7mlB1IaKOEiuFJ/zQOMka/06
	 zGHae4Ve5PR9muxi04C4dFACS9ZbnFpEL7Je3WNMQ6o3sV72PaIjs86mVrPdnlJajDFHc
	 S4V5DQDKBxxiyzxtnVXAxxS5dJPOGYGIYK14ifbyOn6whb5EOpAy4uzX7krqNI8O1Lhx7
	 UimJPSf4pQXcAMSC/zuQ5Zv/gpYPy8ts7q6+k9gSdHGCEAOYEMDZnonRGot7X7X6rhc10
	 BzXYef2HwOHrA+xtXhFwArw9ownoGp0ViRRIXe8fdag9kX6pQoE7EF3EgeweGyQlZRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=trinnet.net;
	spf=pass smtp.mailfrom=trinnet.net;
	arc=none smtp.remote-ip=96.78.144.185
Received: from trinity3.trinnet.net (trinity.trinnet.net [96.78.144.185])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5C35C606A322
	for <linux-hams@vger.kernel.org>; Thu,  3 Dec 2026 16:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C35C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=trinnet.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=trinnet.net
Received: from trinity4.trinnet.net (trinity4.trinnet.net [192.168.0.11])
	by trinity3.trinnet.net (TrinityOS hardened/8.15.2) with ESMTP id 6B3G7t2j015366
	for <linux-hams@vger.kernel.org>; Thu, 3 Dec 2026 08:07:55 -0800
Subject: Re: Introduction & JNOS ?
To: Linux-Hams <linux-hams@vger.kernel.org>
References: <eaf5983c-4b51-403e-a7d9-32c0feb9d056@qso.com>
 <248c4f3a-afa0-469b-aa80-1e3b7df6d183@qso.com>
From: David Ranch <linux-hams@trinnet.net>
Message-ID: <2e87b258-ddb1-a579-4d0f-baf7bb954411@trinnet.net>
Date: Thu, 3 Dec 2026 08:07:55 -0800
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
In-Reply-To: <248c4f3a-afa0-469b-aa80-1e3b7df6d183@qso.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit


Hello Bruce,

> I notice the 'langelaar.net' site seems to not be answering. Is it 
> gone gone ?  or just temp down ?

I had read that it was temporarily down for a while due to the previous 
PHP Internet fiasco but I just checked and https://www.langelaar.net/ is 
working.  The front page has a form of initial captcha to get past 
before you can see the rest of the site but it's working.


> I suppose I could use KA9Q NOS but I haven't been able to find a 
> version of either one (ka9q or jnos) that will successfully compile 
> under Mint (Ubuntu 24 based).

There are lots of BBS programs out there still and I have a list of ones 
you might consider here including JNOS, BPQ32, FBB, BBS2, etc.

https://www.trinityos.com/HAM/CentosDigitalModes/hampacketizing-centos.html#9.packet-apps-and-daemons



> Plan to start off with just tcp/ip connection and get used to 
> operating that way until I can get another HW Tnc to use with my Kwd 
> HF rig on 10m Packet.

A lot has been recently changing in terms of HF / VHF modems these days 
where several new modems are available (depending on your chosen BBS 
software).  Some of these options include Mercury, Data2G, Modem73, 
VardeFM, Vara/Xara, etc.  There are still some HF BBSes using the 
classic 300bps AFSK mode but many BBSes have been adopting these new 
modes due to their substantially better reliability, performance, etc.

--David
KI6ZHD
