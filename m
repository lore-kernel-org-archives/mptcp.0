Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485988;
	b=sqdQ++0JK2gLuqNL1OK37RgXzB0NAmfQ3OLZfTTtlWveUcxP99vicQGk18NSOJ37n5zC
	 TWwaiaYNatuXrdYhibFE5Hf6zwtLA9ZmLyUAqmVTxxJvBiEEjPyB69kz1Ddqch7WTxGeF
	 kVOgaNrWMiPd863CmmPb70Si/Kz8niGL7G/XrgWQz/7SG4yEar77avTXdmN+HPbcdjS9u
	 Oou+skhjjD684JTnyqs1uB4U1+EPDw4srbD1jzSjVsIbI1XWGjdsB/n0uC2KCjFpQfWK0
	 VO+cGOr4t3Np+oRlc296gUzzJYeGM6IEu7pIQNOedM9qtOXlIlQKWN4k0Xo+UvTWlmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485988;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JnOMJkgwRMJ6V1SjYKB/vKBRq7s4CG+L+CBsbfEJmtA=;
	b=iX7Z2JGowXHo0eL6CXFdad6/3qbdXr3d+Br9xz3v+WpiLDTvW2iB0ZHeIrSfpYFMges2
	 AjDpwNG4Po5ho87CCVAP1aIujSw3RmOXtGEXFd1gKUeQ1PIWGnUt8RW5rEqXSiwHxVPlV
	 EJ3M7j3n0wAeW/UKaxKK7Fh85AZs8EHkKY/dGCJ7eqnUHBU7UsfdGbTEj2rbeDWgyAs3Y
	 PM3C66HhiudHLD3oRMoMEe9ayZDGUCy8nzn2WUNiZ/NVvDDguy/E9jwcCQ9BMe514LDiD
	 eMdTCEHNoST1TiwD+86HWdlrRIUUnnoD0rmndvyl3hgVnZDr6ERlM13udy14PhZyG4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lweo6wk9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FB97606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lweo6wk9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF86D1F000DB;
	Mon, 28 Dec 2026 19:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485988;
	bh=JnOMJkgwRMJ6V1SjYKB/vKBRq7s4CG+L+CBsbfEJmtA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Lweo6wk9aitIWj9k0fVTZgUTh5hY2jz3LszExgkoiy+k31Yz5PF1YBvfIzOCxMzJX
	 1RqKtaOrIvKzDvMG2RdHWHdE+zF8wH3ZnjP39RUielNjPj2Hs2xEcyMd6CwHoGKGeZ
	 m+L3dGYi7SqncP5tPCgq3F4zf8w1FVjAgwtxxvG2L8ZMrhXSGEYf2uk/8/q9qG6KAb
	 kLgW6Bm29K7GQ+L+X5/irwoNz+ivbhNVT9kr+HI9fCOnd2dlwlCdnJY+ZPj1W1pk+8
	 0e43KWqA3CPKokGkTOU6e29l4TjLblk76OCiConG+AzGwBs6mshBxg8kig+pQsQR5F
	 F4JgaaS+CL6Lw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:45 +0100
Subject: [PATCH mptcp-net v4 03/19] tcp: ulp: deny espintcp on a former
 listener
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-3-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2888; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=lCLwfgugnanbj3tPFNA1ne+FbMItsQXs9VqCTe67jYI=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl9ZUfjKZFVymriAMfOaGsZZTV+rty0ptfy1t7i6s
 oP/lVlcRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwES+LmT4zX6zae6z1//SLZJd
 N+kn+t66ylW88U/W5dSeEqHlS2qLXzL8M9sgdiGh+l1pQavzdIuVD0te2HCdf8TVxLUtuobhRE0
 MKwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be shut down at the same time, then get the espintcp ULP, which is
refused with a listener, while it is still being copied.

If this ULP is set before the copy, the kernel crashes when trying to
clone it, as this is not supported. If it is still being initialised,
the new socket gets its context and its destructor, but not its ops:
this context is then freed with this new socket, while the former
listener still uses it.

As done in commit 8cc3aef0cb19 ("tcp: Do not allow buggy transitions
between ehash and lhash2."), deny this transition. It is useless: a
former listener can no longer be connected, nor listen again with such a
ULP. The error is the same as with a listener. The other ULP that cannot
be cloned, tls, was already refused in both cases.

This issue was found by an AI code review agent (Clashiko), while
reviewing the previous commit. It has been reproduced with a debug patch
adding delays before the copy, and at the end of the initialisation, to
widen the race windows:

  BUG: kernel NULL pointer dereference, address: 0000000000000000
  RIP: 0010:0x0
  Call Trace:
   <IRQ>
   inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1204 net/ipv4/inet_connection_sock.c:1276)
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:557)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1750)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2238)
   (...)

Or, in the second case:

  BUG: KFENCE: use-after-free write in strp_stop+0x2b/0x50
  BUG: KFENCE: invalid free in __sk_destruct+0x76/0x670

Note for the backports: this depends on the commit mentioned above, for
unhashed_state. It is not in v5.15 and older versions.

Fixes: e27cca96cd68 ("xfrm: add espintcp (RFC 8229)")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3: new, for an issue spotted by Clashiko

Note (Clashiko): a socket does not support the zerocopy with io_uring
any more after a refused ULP. This is not new, and fixed by a patch for
mptcp-next: "tcp: ulp: keep zerocopy after a refused ULP".
---
 net/ipv4/tcp_ulp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index 8bc0ec5b8a83..3c9f4fefca12 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -144,8 +144,10 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
 	if (sk->sk_socket)
 		clear_bit(SOCK_SUPPORT_ZC, &sk->sk_socket->flags);
 
+	/* a former listener might still be being cloned, without its lock */
 	err = -ENOTCONN;
-	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
+	if (!ulp_ops->clone &&
+	    (sk->sk_state == TCP_LISTEN || icsk->unhashed_state == TCP_LISTEN))
 		goto out_err;
 
 	err = ulp_ops->init(sk);

-- 
2.55.0

