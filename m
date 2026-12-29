Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580362;
	b=T+xoTTVaIGnbJGOYMyR1QCvww2w4NRiE9unIANsZ06DNxtbINfXfwgdOkvuwaXoKjgez
	 voKWIxKvzs8gAG+OTUPIn1UHWTh4IbGlAdMmLMTxJYU2TrRK2Ms5Q/89kZF9AhKiHw/+M
	 EhOKDnufp6OcjD+NsLwYWejPE9Zz2nY+6WIms0rCzGNlwCZwQl2TwoerZ61HsxK354n6q
	 i5M9Bz4ndSk0PkXhC0xsdPvlV8FLabl5sWNjdl4/BUFCoatPZ9+4SFwNdv0TWE7U5u1OS
	 jtrNEEwF6Tr7kMiY5Uv3e3PsK9jR3V7hHlO5jf87P9qVKSoNIUxAkndIQhNEewUcMjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qZRj3Q8ABXcG4T4EwhaVaIE4LquDMztdF+Iw7Qb2LiM=;
	b=b+Lh/znmrzAu6K1nBnD/q5Lmp9QsM8uOWmL6o78hXJKhRaF0r7HuY3/d93o8SnbGrPFM
	 rYwCSxfSyF587TOzjqNhSkeeH5nUemd9+obmohDDYGkN3cql4CXIDllE7jDCHVUdmTJwh
	 HA2eZ0jIL2B2FO59aKADYvMwfe6nLMTXBU8ULwyDoBbfYdAYA51sNqR9D6sRpTkhFTAyB
	 qLuFsV8wtO1/ScpZjhgBpNcmUJ2ebWW/iXeIkagzOmbgUEwxfMivzC+tbwzl0SYtffM+U
	 6ImKbqbux8RmTyZIIu5RSBYgZn6YAZnaxygm4anT9f081B4lx16RVqL/hzPs1V4G2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhZJYLws;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92873606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 21:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92873606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhZJYLws
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f7c86c0c7aso18894075ad.0
        for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 13:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580361; x=1799185161; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qZRj3Q8ABXcG4T4EwhaVaIE4LquDMztdF+Iw7Qb2LiM=;
        b=IhZJYLwshMUuirDSo3iE/R8UYkQvLB/QjEk/5Jbuut/Z7z+/xhwREePb73bAgr39Aj
         JR6wqBIJhOWtt0LesAWEinie/jKtk4OnE27ibjla+ehDl+rV9U1qoLbh19CuaZzlojxL
         GErtVBIO2oOOx+vEkewgUsKHLvkFH/IFc5ro5jCPCd9kOE1PnpsvJaJv775iVUXaKRKw
         +mLIqgIRBv8LNpwhiUbr77k5+L0I+vWdev+WLx/351JWKsYe240ux4TDPrX5fVMGWVFd
         0scary2EglKR6zypJ1BRuEkvmlSG8lPkwS+3RSEXQCmU9lOAXIeHNaIFFHiqjUyH00yf
         mQHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580361; x=1799185161;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qZRj3Q8ABXcG4T4EwhaVaIE4LquDMztdF+Iw7Qb2LiM=;
        b=eb0Rsob7pqlEbRRK72OPdCmsayFigPESvgBBoQiR6FSj0j7FVj8QVCW2XmGcy2Rw27
         5TwtoGd95B6y/rmCBN/h9+QN9Wh454qyNqrr/Yu/6E7LPXTriDRCEot6S8fC3t+nf8i0
         QOYei7cj/1M4NYGg26TbIqxbmx4OQP7DYuPZuPbONP4Wxpqa3x+0wv+msXr0RZvtLUH+
         wvKphS4fwNS2KX8HGd77Y4rdZtt/NKzrBB6qj/5V3L6tifid6EUGFpzQp+mtRQTsHjIe
         dQFMx0ZUegVmeoCt6wr9zVBttW2IiO/5/CyMuxyAp0lQUXf3QBYDfigpkXZ0LlGdNqvl
         eSkA==
X-Gm-Message-State: AB4q+uFUSPHqqFK4V36IcfmKnuNYd9BGcSQcEhf42JGCnawDJtOi+bkK
	3VXMWbBUcLxIRRnrvxaVAfx/1zsH1aHVLZgR78AtEM6FlFaPKo7sTyfYFejjhPoxBKUFTw==
X-Gm-Gg: AZFdTZc9dSwbhAvHhbVADZ8w9hm1Ndhv2hA371GRWAEMcZkx+vtnbomJwVi1swXTnLq
	/3nxiJ+30TXz7+DJGHDu71cVpfIPNl802S8LmBcqNEzcWzohlKlhGo1l9saYLaVhGdejiaAwheG
	xsCETX2Y3zJhkQN8Igj/ODsnl2fgMQ5U1aqYvsgPTLcfVAX83KQzdNI1Um4Qj0a9mIjWi0igJI4
	Q+FYb/pda9dmpTwIrfvlb9vm7GGPI2DuQsXE517PhRV2g3saVUyrDEtbnxLa/vTYiTfpfOMG3IC
	m5cUMZ5h2WrFXygmMd7AZ/miSFEM//FFUCOB4eQIx8dIWLG99y24qDE0rT5gJy0S/2RMgzsS2ok
	5G8V3PUONaLs1fQ4JgwXfkdj1o2zf8EsQ+H72T5964CUbRRNRqUFtjDpHGIonEH6mLBgI61JIlc
	sHEVwtn10ht0OmGrKWfigrHnwrHQDM1i6HKfUdfvEyhhJPWVZfNuL+wpVQYqIuJqd8n6RuBgaN8
	WoCMQVapEdgl+wWIiOKg6X9u0zj8q6G2vlNKOUOnsqHMIcjpaxuKqhMXvtU/S/QMIvXFfvHo+2N
	HjbwFgCr2j8YmmPm8EM3X9OmaiZpVUdvWI3sVeHQZQDXLfItvmr4No4oJvPK9MRrvyxGzMpl1g4
	A48t5DeQtP8iDkAIafdSc/J4sz5Z1YRPNA9Jwhkfz3mtge0Dz75xzi13/tRV5Pt5mgs5xQmupMe
	rr5Vhei329aGmGzrUnEOWmHZ/RXfAblhr1bBIToPcOxb2r8xsXVZbNOh1UNG51j3zo
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id d9443c01a7336-2f772110c91mr183831115ad.7.1798580360850;
        Tue, 29 Dec 2026 13:39:20 -0800 (PST)
Received: from localhost.localdomain (111-242-155-113.dynamic-ip.hinet.net. [111.242.155.113])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5a0f80c0asm207855085ad.49.2026.12.29.13.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:39:20 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: mptcp@lists.linux.dev
Cc: dennylin0707@gmail.com
Subject: [PATCH mptcp-net v2] mptcp: apply cgroup sock_create settings to the first subflow
Date: Tue, 29 Dec 2026 21:39:01 +0000
Message-ID: <20261229213901.15625-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

"ip vrf exec" attaches a BPF_CGROUP_INET_SOCK_CREATE program that binds
each new AF_INET and AF_INET6 socket to the VRF device. Such a program
can also set the mark and the priority. It is not run for kernel sockets,
so with MPTCP it only changes the MPTCP socket, and not the first
subflow, created later with sock_create_kern(). Nothing fixes this up
afterwards, unless an option like SO_KEEPALIVE was set before: the
options are copied only if setsockopt_seq differs, and it starts at 0 on
both sides.

A process without any privilege, started with "ip vrf exec red", can then
use IPPROTO_MPTCP to connect to a host that is not reachable from this
VRF. And by default, an MPTCP listener on the wildcard address started
there accepts connections from the default VRF instead of its own. Go
servers are affected: Go listens with MPTCP by default since version
1.24.

With MPTCP, users are likely to see these errors first: after "ip vrf exec
red", connect() to a host of this VRF fails, e.g. with "Network is
unreachable", and two servers cannot listen on the wildcard address with
the same port in two different VRFs: "Address already in use".

When a subflow is created, copy the three fields that such a program can
write directly. The device of additional subflows is still the one given
by the path manager.

Since v6.19, with commit 5ed17896a09e ("bpf: Support bpf_setsockopt() for
BPF_CGROUP_INET_SOCK_CREATE."), such a program can also set socket
options. The ones not stored in these three fields are still not applied
to the first subflow: this can be fixed later on.

Found by an automated code scan. Reproduced and tested in QEMU.

Note for the backports: from v5.9 to v6.3, the first subflow is created
before the program runs, so a different fix is needed.

Fixes: 2303f994b3e1 ("mptcp: Associate MPTCP context with TCP socket")
Cc: stable@vger.kernel.org # v6.4+
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
v2:
 - Target mptcp-net, and add Cc: stable.
 - Add a comment, and use READ_ONCE() for sk->sk_priority. (Matthieu)
 - Commit message: mention the errors seen by users, the limitation with
   bpf_setsockopt(), and how the issue was found and reproduced.
   (Matthieu)
 - v1: https://lore.kernel.org/mptcp/20261226011200.12888-1-dennylin0707@gmail.com/

 net/mptcp/subflow.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..489b8369ae2f 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1907,6 +1907,11 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
 	/* the newly created socket has to be in the same cgroup as its parent */
 	mptcp_attach_cgroup(sk, sf->sk);
 
+	/* cgroup sock_create progs set them without updating setsockopt_seq */
+	sf->sk->sk_bound_dev_if = sk->sk_bound_dev_if;
+	sf->sk->sk_priority = READ_ONCE(sk->sk_priority);
+	sf->sk->sk_mark = sk->sk_mark;
+
 	/* kernel sockets do not by default acquire net ref, but TCP timer
 	 * needs it.
 	 * Update ns_tracker to current stack trace and refcounted tracker.

base-commit: b9bf12f58c31662c9744b4ac2daa15c8b524ed13
-- 
2.43.0

