Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309641;
	b=U4SppB97bRcIFyNcGOvqlZtZpjZUJ3atZi5k6eCs9yME9rLk+yjkaUJsAtGNOEauI3J6
	 H9zdgZc4K7RhMEbSqIPopWU7sya85LDKCGoq4CYAZxMS4TI3fME45TeolusuqsVrzSb+h
	 YdH+KLItKQULYBYNuRR9Zq1FYhc7FNwUSSlmaeF8zIs8xBlKpRF4FzQSm71m7yZ8na4Sb
	 Pg9CG5qjMbVRX+hIHzy+Znc83x0BJUTILWatPxdI109pb6DpPG9mCgZrd4UJSR695iar4
	 lgCrXiyOJwUqVYy0KPVVqFxE2ySeHQId12lszRbaiNPE2DFkAuz5oYi0Kp0AdNf5M5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309641;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KLbSfP9hTOBQE2ZkDz4Hzx1rsTDP8qu2D7BGrFN4QmI=;
	b=lTquJvaQklTjdUGQboMb48C4+dVfmqreZoOcOJdienuxckCvERIDWW2Mt1K9gBHPLF/T
	 ZuDHAmqidpzn/SHhhYPfmyRHrmpnGsYsFMNs9RRgOhlkF+DZD05XuFR4J4a7fQEYC0Pt2
	 zAIVSxN/ZOfE3srvJYG+XCf45Fwm/19JNPEUyOfRVQ42g7LIV16JpfeY3TiPAKytqmz+Y
	 veZ/y3F6FQb85KMxOoNeID86Fe+8A00gFxl/Dj4hVhaFqUkg8+CoLjcbjGuFrtwJIthsQ
	 f2tdl8vmrbmdbaTaxc6gOHhwgFd3+verPEhPdSV6LV2xryvElZ2M6jisVogcafFE7Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9rhkn4T;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88570606A32C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88570606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G9rhkn4T
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0481b35c9so87938045ad.0
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:54:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309641; x=1796914441; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KLbSfP9hTOBQE2ZkDz4Hzx1rsTDP8qu2D7BGrFN4QmI=;
        b=G9rhkn4TJh9n734fyC4NEFxidoKg/BMg3Wup4N/tv560/6JByDMG6JUCG0osSQfDhk
         pghtOfHkgZ5Uh3F+ZwYVgcrZ7wl9dupFxmZYvgGfjMYLOxOX9G2vXezmttU1tGWfedIW
         H8xOREiopaDLY5ACOydUR+r3YMC/czegaWPE1NgQidE3af1dP1rvpxBTSeJ4AqGd0vUs
         WqbZw0QsSf/53VVJU/18sxI8JkvqyuZyynblC1TL9Zq83Iolol2FSUEgbYUsx+c6dfPm
         xgC/xCY/iHTBaqyBZJQKy/dAcI7d3N7vh7hPilKKmT9iMTf1Km/oMTZtPZ93vReAhce8
         nTww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309641; x=1796914441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KLbSfP9hTOBQE2ZkDz4Hzx1rsTDP8qu2D7BGrFN4QmI=;
        b=vUSCY1GjAmtUSzgWCcWI/vSlMnvYpcCm9yuITm3ASVHQ2SVxn1WOesI4uL0xtQd58G
         K85lb/7kk26JqQg5D5d+1O8mRODbZU0MgJmupBrCvdHHqL9/dHObXvv91kTWcwfwcFir
         hQI8R6msgxEYcPz0wYwDqwn9rFxDhNedgmvX08ANIhrBH/SmUjE6DVkgO+sDb85D3BQA
         2pjUlYYpdsGBOsUWfMHw7WZtFe23vIOsHLAO7etuMEOz4cQFVWSWLlCwWTweT46+Wrcu
         h5lK5re7GFESFTZmaq8YUHV5sZFuFu00lSlM5D/S0CmaM+POTFqfOx+LjNn54zt69Rcp
         8K5Q==
X-Gm-Message-State: APuU4Z/8dW4P/l3g7vHtkT9P1ew8hTEbI9hf+L+HGW2GA5oVWZBBSHFB
	s0QYwYWrtGEFIVhUwAwOQ+Io674+LepCxKQyNgaqOqBLcR9oL/JpDvnFSE9n4FBUXk4=
X-Gm-Gg: AZFdTZedbXO8K9GKO51WlonC6UY82yAv7m38vANISxVTtdobFCjFeY6ISVkbgZypaAk
	yuR01rLxNrKMfrr0hpBzh3od/0xEUSl4kJClfQXpB25Yuja7k23yXamm6pSf49OU7+pgyboE0rJ
	OV0YAnOm2Pg3LX5K5jeLf258hS7HTbe+z7t44wrhC5y1V30WSo05CDIchHn9Hhb+mXsKL5Q4wbJ
	UKJ1wNEpD2JzO+/EvALf3Za91aAz4vb4OkiZzhRhgy6b/wY1rdbdLCDU0xR96MHEhDXKvPkr1ka
	wpIQqWayWyU6UGXCRWlYKoq44xeGPcm2uQl8bg9mmpll1KlSHHcyTzEflBwpHDICqy4Gk8DI/oh
	HSczt0FpPWv9ue7uZxAefZ/fYBnX72izRs2HN/889IOPNUA4HpnwEYJW9J0CeAA0/ZJfjm+QLs0
	mRz6gxOcMlQH6vmlo4vgQ4wDXvuMvRKf3BnI0CDcE1RA9dyuP6LzNCOigKN8RJ4kFfFgwgXFlJm
	kmpF+VmurrKdO8v6053hdoX5SMd5hUpo4+kMZw7XrmBuiLPSKjl8MNofxtbqOap4VODtDBY4DJu
	efOx9NCOl9KPIwEts/R9G1rrUWzxp8Lx6c/3le5AwrpOyZpy4Uwz3+FxBls6WXbzZC4LdOB1B7d
	56igEbg1DSGx0qSg8Mqnh1IVUj08Dx2uIRrPL6Dg=
X-Received: by 2002:a17:902:da8e:b0:2f0:3647:6224 with SMTP id d9443c01a7336-2f03f261825mr424846045ad.61.1796309640659;
        Thu, 03 Dec 2026 06:54:00 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm51299715ad.43.2026.12.03.06.53.59
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:54:00 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 0/2] mptcp: pace subflows against a connection-wide rate limit
Date: Thu,  3 Dec 2026 22:53:19 +0800
Message-ID: <179630953225.20.4977913523988952504.mptcp-578-0000@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An application that sets SO_MAX_PACING_RATE on an MPTCP socket needs
the limit to apply to all its paths together. This series accounts
transmitted payload against a common clock while keeping each TCP
subflow's congestion-control pacing in effect. It also adds a
two-path regression test to simult_flows.sh.

On one two-path connection, caps of 500,000 and 250,000 bytes/s gave
496,841 and 249,269 bytes/s respectively. Removing the cap increased
throughput to 903,945 bytes/s. Both paths carried payload. All 11
simult_flows.sh cases passed in x86-64 QEMU with both coarse and
high-resolution timers. The affected i386 objects were compile-tested.

Codex drafted the patches and ran the tests.
https://github.com/multipath-tcp/mptcp_net-next/issues/578

Ruilin Mao (2):
  mptcp: support a connection-wide SO_MAX_PACING_RATE
  selftests: mptcp: check the aggregate pacing rate across two paths

 include/linux/tcp.h                           |  1 +
 include/net/mptcp.h                           | 14 ++++++
 net/ipv4/tcp_output.c                         | 12 +++--
 net/mptcp/protocol.c                          | 40 +++++++++++++++
 net/mptcp/protocol.h                          |  9 ++++
 net/mptcp/sockopt.c                           | 47 ++++++++++++++++-
 net/mptcp/subflow.c                           |  9 ++++
 .../selftests/net/mptcp/mptcp_connect.c       | 18 +++++--
 .../selftests/net/mptcp/simult_flows.sh       | 50 ++++++++++++++++++-
 9 files changed, 190 insertions(+), 10 deletions(-)

