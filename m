Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309576;
	b=xSp4ZgiQXbikRRVBK0++rGvTBUAG0R2q/TsufojxsXNYc1s1E/3ekWTPE6ELh+XCg+L3
	 fcqJSIjOVt+xxCDOu7dUnTeBkJ2UBDDPlVmIqXlLNpUmj/A5ES84SwnwfvX/c5TqyLh2y
	 D/2UWgYygFdDdDHVLuDx7BTczHuDjXOzwrBJM7wQFQvn4Yw+EE7JOy9RGpKtptKeTLB6c
	 qZOrzEiIGKbDV8DnFaA/WvzlbbCUatZ2rXdNE1zz/fyetxvVqr0u8830v5GCoEaatDSVO
	 ul2Q7V5aXstALm/SovIWgUtEEu4bEP1Z/PCTTkhZqtxQkbUJ/nnivETSsz4qXuMSZ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bKpxxUP3Yvc7HZ8iNedSU3SaGgk8ARxnpC14Svxtqsc=;
	b=bnN0zy5sQADGX2DKaIt6iQrBwfR77yOS3CpTXjg6ZYc6oi5zGwro0y3St65FY737T13h
	 H2/FSRdmpBOq8bSfXsd9vOCVYqzcL8PHe1M7pYkf48sAGXRMExEI0sed85tyoIIFXt1kl
	 lgEMGfUg17+leNJsHpVzAiWUI+a2qCxldUPQ/QYW50Wv9KrIuY9fYeyNpOhID+6QXdzT9
	 KcIS8jwXH8dJSaqxZBaO/SDokciXsvE5BA8+vDhSreQZEu7pzaebz/nT+VzCWbdxQMm4L
	 B76AXNfRBZT78bT+yMCdwSAO9Atx1a9ydFk2Xg6cEGLoa8272PicH9CJszv9b1FwrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idgitaqT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC919606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:52:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC919606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=idgitaqT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0213202fdso74993045ad.3
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309575; x=1796914375; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKpxxUP3Yvc7HZ8iNedSU3SaGgk8ARxnpC14Svxtqsc=;
        b=idgitaqTcHqU33CoLnXEFP93EMuyI1kvO1N6nL5GGCjKFavbMrFYGq5GTwh6oujI4u
         EQ1zN2rkSuAZ+c6c1mr3sBNX12n3J5xjcVkB298dxMEF7eBgX6w/Emfw+viBvhUf89lK
         9ZTZ+/prF8hITWEDY8qXW6kRhRZgfG72Xlpsh16n2A1OgVoEFUMzGMIOyIa6Cm+782sv
         BvlArpUQqluB4IqGBjAeJvNJ8ETi+/VsMbvhy3bTbch7JdZk9bPswwtHKNBbmB7CcT5E
         v05j5dSN6toKLRq3+UB/wYgHre4ZNlYuGTC+caAN0dljGkXM2TduqIRRIZONyPqux/Ne
         m0ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309575; x=1796914375;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=bKpxxUP3Yvc7HZ8iNedSU3SaGgk8ARxnpC14Svxtqsc=;
        b=Ayrw+l1YQoH3pblFAF6ShL8kHTkKXIKBrJ29pvtdcV3xtubFPYd9kuSYiU/4CcxsT5
         2v3brzF+TYE6gHhC36DrYdc4QeTsAGe3s5wMV+kwRJjNZL/1JnUobt6qfOHNKeNVEkiV
         6y0rFQSPnBxVPQwQaJBMB4gNUb3UR3bpUu9g/b8xc4LqnA31DrB8YFg8mqvRwAakaW74
         jKMyXGcG4e0ILhkrQxfSyMJwSZUNIvy+I9TqHtYROfvJUkmZmzMvs9wHai7Ozg2VMi8z
         u5SButCtH91p9LLOkvE46bIQQMYClqVMO/+fKyZQXiydMrDR1rxGmCXQ+mGXaVFIYc0s
         2riA==
X-Gm-Message-State: APuU4Z+nAqK35Vj19BQ4ygQ61RgfSIJGIl31JVK608VMnB7zFYsw7fZv
	mz1PYQwZ4uyPirw05w2iiDqaKbUN7alusxYyr8lYfP89+irbpFmmhtgR/28RJ2cGU6s=
X-Gm-Gg: AZFdTZcVymGfO4Ho+1liPZfgrMN6qEZZ9d1E6QErDLS2ShO7UvWtEkF0G+ztne6/LPE
	afS+PJEBsO85+QbX0g5Sc1jgk6++5xkqYks4n6gGLD+8bT74m6L12Sam+JCYFgc4GORfCwGSbb4
	inXZ3b+oJ73X/tdC7K4tR6rRo2aZYRoyVKjOGqmgqKDuR58h7KaCqFZa3rp9MmCpaW8cGkHxwHi
	gkmsgyBXph5iLTahFV64fb9kLhFavlNY4Z4nVA2XNUm2dKJ9e07PCJbkkq7C64Ri3d0Q9M151Cu
	pL8E+pI3YYRgVO25t7pJHZ9Si1WejWcq0SMLToGV8Z0HxLowRdEyVMZAP9gXHdi1CwdIKWv6RV9
	vPz7LKd7c/gr/kNnrbI8EgnpHa6VqsmoW/msFyVyfJT6S12EUpzy1tBdx0JTaDEFDbueBtetxvn
	1AcdgdoQ5li5Q5Gt4CgyheFECjYNEfbtdInz/LAA9O58K8ht1EJJ6xTiyN7sYE+Pm9cQKXqCCAf
	pUmbg4fPJDvxXDviXOGXbqS8Gavx+LN5td7RbOxEyWx2QRXAqEJGMuepXBNNY/SewHl8ww+7Ocg
	tvNzzq3EaYYzSFukn8NwSsbGanLUh9sc9aa/zko0F5B7rNPFBpxWTv0eHBzVd0MSHPqfy7mgQB8
	M0w9DL2j4ihnGw0b4czY2e6aiWosiahst+LLi5HE=
X-Received: by 2002:a17:903:246:b0:2f1:6ccb:e367 with SMTP id d9443c01a7336-2f1770a5fb1mr66762925ad.32.1796309574993;
        Thu, 03 Dec 2026 06:52:54 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ff28fda8sm121226625ad.56.2026.12.03.06.52.53
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:52:54 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 0/2] selftests: mptcp: exercise socket options across listen and accept
Date: Thu,  3 Dec 2026 22:52:40 +0800
Message-ID: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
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

The late_bind test currently creates a TCP socket for its MPTCP and
SCTP variants. The first patch uses the fixture protocol. The second
checks which options reach an accepted socket, including the difference
between an orderly close and an abortive close with SO_LINGER. It also
exercises receive timestamps on negotiated MPTCP connections.

On an x86-64 QEMU guest based on v7.4-rc5, 21 new cases passed and the
IPv4 variant of the IPv6-only case skipped. All 18 MPTCP port-range
cases passed. On the Fedora 7.3.6 host, six UDP port-reuse cases failed
both with the series and on the baseline.

Codex drafted the patches and ran the tests.
https://github.com/multipath-tcp/mptcp_net-next/issues/525

Ruilin Mao (2):
  selftests/net: use the fixture protocol in the late bind test
  selftests: mptcp: exercise socket option propagation and behavior

 .../selftests/net/ip_local_port_range.c       |   2 +-
 tools/testing/selftests/net/mptcp/.gitignore  |   1 +
 tools/testing/selftests/net/mptcp/Makefile    |   2 +
 .../selftests/net/mptcp/mptcp_sockopt_test.c  | 348 ++++++++++++++++++
 4 files changed, 352 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/net/mptcp/mptcp_sockopt_test.c

