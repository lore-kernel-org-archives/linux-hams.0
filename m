Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797011097;
	b=BoaazmRebl47xMNVgLeuooUgPXrTmJ4s6bjHAjbM/skDYnIp65q374GmDIBSjseJZFMz
	 CxxhOjcLBDAsWc1mPUH0zG4JJu9I9q9TXa7cSdKq8+NLEzuSPd1JiHb+hyEEbUpjk6YAM
	 4nLyYdu8IjvfuHRnHKd0mpeATK+RhefG2GPoG3k0sguaHYvbol9MfXZdWshyrlT8ceAw0
	 ryTiwgBx5NQk50rzhYBCmVw5N5WbKkmSSgfHEJEaNHaKBw8eM9bO+4fl2GQAhU8cG8t5f
	 lnvMZOAemaHVp6UcKMH+KexUNtlZWqXfc/7zF7zqrtHXAzEcZLqc0P3JqPHo4Jn95pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=qbBRXC1gnscV1eRjqnJdPAN1juMax/qWujL3QpHJloA=;
	b=AgbmmWoX+jnfDKax4L40sR9I+VCZMv47qltFB0HxPPzm5MFPJ/e4Eoq4Q+SghnBKqWDE
	 +crCZvwtf+bM/Hnfx2sBtEGsqwziGNf3CedLsgY5LIk/7bEC7JJbw5nKMgkpkPyZmWaiQ
	 jblikghvANaQstlhKtGRWTno+WHA8HLa6+AT92x7q0KsUytTLrcOemWpJToEtOBagmDen
	 woTKutq/ZlUqO05Il1tfE/R06Wm6JZ1esyklPKMswNHdidoCvHsXsGn3Jx+FdWtJm6lLL
	 5azqYG22u8fpr+cHlldmW+/a2RiCtRq1vK78fhWNfsPtNnNFPsNazryJp5++c0u323g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="X3KzF/kG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A88FD606A68E
	for <linux-hams@vger.kernel.org>; Fri, 11 Dec 2026 17:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A88FD606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3KzF/kG
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67be9601f31so1022718d50.3
        for <linux-hams@vger.kernel.org>; Fri, 11 Dec 2026 09:44:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797011096; cv=none;
        d=google.com; s=arc-20260327;
        b=lVyO6jB/FOgeyShFunL+ztgN5iBv92RR9EzmM7AjopyZOLr+/7i4j6c4g9/4aez5Nt
         5OEGVJUIoE/qmkhm4G7IYwm3ZJh+zWFDu5jh1YDkR+HHQsQipipmBxqvTOaCiuS+hUTN
         jCfkwx85gjgziuXnBua2SbR0Rxe3K1eluu06+VaCnazH9Oe4wzEWTXwolP/ojcrGWPba
         8V5ax71XGJ37taL/69qSXBkn3YqNEUeROYLRBrvqxZewyOW5lCHncjxQ+EhQaJHlFiaS
         dgCiMiS+m70w+cu3AsU35feHGb2cvzHFb4LQy4AM3Pqv9iAjU6JEx/6LyQQw25kgNchW
         0zJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qbBRXC1gnscV1eRjqnJdPAN1juMax/qWujL3QpHJloA=;
        fh=yvyQ0fNR7evt9jL2wClrmYYCzRjxmggS8kmKCqDY7Yw=;
        b=SNsgzDjA7u5z6ih4BEsAo1eobF1x4I6vaC+kCdeg+oMBcbd2udvJw4ldpvKS/A2jBZ
         59wDh3a4TyyKRu0lsJcNaR7KWo8t99GoQBL/Oa7gTXge8Iz+I96dfIsmiTn6Q01GKKTG
         AxdGg40/81ShGuxiDYxkOhtZI1MbzBTUPuh+xeDlpu9vJB0ChfL0tWkISZtBnrzKCagR
         +c3CsqCGpnFSMxTzP/4s/xRf6GJ1kXtAyp80Woc6f9Y7++FgGfiSiicgQhnH3A/QFfNP
         s7Ls9stu0f9q3XFM8xT7FJ+ZF8oJEPqeXu+5zUK5CyqxPbZNZomE/JLNVl9lqP+gKlE0
         7A2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011096; x=1797615896; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qbBRXC1gnscV1eRjqnJdPAN1juMax/qWujL3QpHJloA=;
        b=X3KzF/kGmaUqEvjGDGVjrLuRvvvQ8GOThvHnE1S6YeRFO684+LB2lX/qT2TXnjxrcT
         lwKp+bvTnTDoU/I6MNE2AtI7r9uhXDekEcFb79K9M2EDup9D8d8w3XILEmHnds+m0Sob
         q/X9qIpQANNREaqp1gdPZguuT9V5/8Ivu1brreCZ0iOHoACd+GIfYlycpMECOaTwoS78
         fmeirbqAN3irCDpNt2IQBAn7cVSgU18sytVamSZ0rPphc9fkmc0RONzCO274uTX96K4u
         iVBGGgXvF41CwHapBmxHc5Wj8vVCW2IT8q7jyiPS6EOxvCI4HPKtknpaiTrJ4vOLYRZ8
         5GLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011096; x=1797615896;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qbBRXC1gnscV1eRjqnJdPAN1juMax/qWujL3QpHJloA=;
        b=FkfXmLG0NUQ05YHLa5THM34Sk0DOkasjcwjPKsLmGV2oI+UStGDRGaY8cizR7YFj6+
         GJxeeKRUixb3m4QKTJHxNjGEkQa8fxyGyceBrmoSHD/oIevWjYRZEvSkAp3j7UgtdUq5
         gwcKpO1kUC0QAVbqT8xFgQ4QFm3YMe4WWUNMIdNtq/PM+X7crBnS4wO/+OYMdkyiLOUb
         UbL3BfZjQgbtNxN9k+5lpOvW6imwLpSl06JDEVNDclhh188XR+OqaSc2XS+1TkWhnfvL
         WfvMdHrvv2blQ/0hmRYckjeT8iskSRhnrOoRkHU0GDBwpFYK0nEkiAailO3wC3/yrKRl
         q7gw==
X-Gm-Message-State: AB4q+uEVUrgqtvLo24nH+k0JJ0zgKVVcMFmLwMVpbY/VI12WEs97Jw27
	7EpCqOF/jHs9hrCfSKImz0zD9TwW8HJcnGsqWHp+hF3qh1U6+WFTgq7h9caz7Vj2V3VEcqoiscM
	lNQEqRqpCDCpoGUDfEAfKys3hqjtF2Vh/GA==
X-Gm-Gg: AZFdTZcvQw3CQmwk7kFE6C/mjzHH00A4AfQHEF9gf1h6eGw2wpzXWO2WwHhfYWuHsqO
	4pmCU3z175ZXs5XKA0kNmKD2qa6WYAVrqjE6HM1Vc+ilAfZ1jKIgTo7KKz8qWnHfTLwkiK60IKv
	qqtPxdR/CluuFXh990H8EzIqG06Md/w9GBQ8/dUR/gttLkLlD2LuLe7V4akx/aHCfaUZw5DggMR
	Z5cViXDHImfaumARKYgoGIX/AblTypIRFQfAJDIQHbGiny1WgGRb+hI7HTte4WfcpLPswJdHqvW
	LwSgHQyjtpDiXeGct+ufTU1jE9ntuEcc5v39eQtQH17unE8npVEoBG3V61yFrMo9VF7oOEu5vQT
	gW8NEHD9k95TZGcmtEKmcPiUJJRznvuclCvEXvqeTXxMRzxmsiJvwV32VxBpSsBn1UvaM
X-Received: by 2002:a05:690e:bcb:b0:67e:5ae:4d03 with SMTP id
 956f58d0204a3-680500311bdmr1667687d50.41.1797011095623; Fri, 11 Dec 2026
 09:44:55 -0800 (PST)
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
Date: Fri, 11 Dec 2026 18:44:44 +0100
X-Gm-Features: Aa3M54pzyoLtUCpLS-D19vV8G_mp40_BSkIvM-E-Vki2-ZSqmTSlcCAosgkvG0A
Message-ID: <CAFAa3YCv3g0sfFprnPew3NnCLmihh2fnU7vTqpX22KfwNGwsKQ@mail.gmail.com>
Subject: [ANN] FPAC 4.2.1: dynamic ROSE routing by destination address
To: linux-hams@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello all,

FPAC 4.2.1 is out.
It is the first stable release of the 4.2 series, whose main new
feature is dynamic ROSE routing, plus one fix found this week.

What ROSE routing is about

A ROSE address is a 10-digit X.121 number, built like a telephone
number: the first 4 digits (DNIC) give the country or network, for
example 2080 for France or 5050 for Australia, and the last 6 digits
usually follow the local telephone numbering.
A user calls a station with one command, giving its callsign and its
address, and the network does the rest: the call is routed node by
node on the destination address alone, like a phone call or a letter,
and a virtual circuit is set up end to end.
Each node only has to know which neighbour leads towards a given
address or prefix, not the whole list of nodes of the network.

What 4.2 adds: fpacrtd

Until now, every ROSE route had to be written by hand in the
configuration of each node.
The new daemon fpacrtd learns the routes from the direct neighbours
and passes them on, with a cost counted in hops, and installs them in
the kernel ROSE routing table.
It also sets the kernel route to each neighbour marked "Route = yes",
and it can find a new FPAC node by itself (FpacAnnounce, FpacDiscover,
sysop command HNodes).
Nothing changes on a node that does not ask for it, and for the same
address a fixed route wins over a learnt one.
4.2 also brings safer sysop access (no more plain text password, new
program fpacmd5), new node commands (DOc, NNetrom, QSl), help and call
failure reasons in French, and many fixes.

What 4.2.1 fixes

fpacrtd did not announce to its other neighbours a neighbour whose
kernel route it had set itself, such as a "Route = yes" node with no
fixed route or a node accepted provisionally.
Such a node was known only to the node that hears it.
With the fix, the other nodes learn its route within seconds.

ROSE and NetRom

For a connection to a station one hop away, there is little difference
between the two in practice.
The difference shows when the destination is far away, several relays from you.
With NetRom, every node broadcasts the list of all the nodes it knows,
the quality of a route drops at each hop, and distant nodes tend to
fall out of the tables, so users often reach them by connecting node
after node.
With ROSE, the tables grow with the number of regions rather than with
the number of nodes, and a single connect command reaches a station
several relays away, the intermediate nodes only forwarding the
packets.

The cost on the air is also very different.
NetRom NODES broadcasts repeat the whole node table of every node, on
every port, at regular intervals, which takes a large share of the
bandwidth on a busy network.
fpacrtd broadcasts nothing: it talks only to its direct neighbours,
over a connected circuit, and sends a route only when it is learnt or
lost, plus a full table every 30 minutes; that table lists addresses
and prefixes, not every node of the network.

This is our experience on a small network of nine nodes in France and
Australia, and I would be glad to hear from people who see it
differently.

Getting it

The source is on GitHub, repository f6bvp/fpac, tag v4.2.1.
The signed archive fpac-4.2.1.tar.xz (minisign) and the update script
updfpac are on the f6bvp dot org web site, together with the FPAC
Mini-HOWTO in English and French.
On an existing node, updfpac checks the signature, then builds and
installs the new version; fpac.conf, fpac.nodes and fpac.routes are
kept.

Comments and reports are welcome.

73,
Bernard F6BVP
