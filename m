Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044069;
	b=vFBZ/JCkhjzkL8/04ewFqrpXHvtaCvQq6kxdkAjFN8/UB5N2kEDrsupSKkfosIPwHzsT
	 wAlHmBUZuIdblc6m4xLfKTWv3kLRRLTDJuKh6ReSi0zsrgjU+kwCye9an8ZpgEeXxSWTe
	 WNgD6DFvpexre5qyXuo74PmxZljF0zN9Nchu5Q7SW4fxV5BsA3LuqYbUBb0PDDL1c2Zt4
	 AwUrnU6sotS1muWTpkyNUxsSsWip2M1d3x1L2EOx2Bl/vJHs301XeKT14s+vOLpD9U7xa
	 o0GaQoASXKIe9ygQGSoH04iV8wI6DJQY56P4Bq2iENsv+OABw4YtuYGu3FJFedoAbHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044069;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1sk3wtA3rpTgTNy7QbenGTv7ffVJmqlmicaKrNsMT6Y=;
	b=GLDec+WT5CphRKjmq+WTMlrEjsTxaK+l8ad9lbt1gNCWjZnf37MVooRg9gQfL8SfBP8F
	 ARjWdhqdXiikefiIuWMTTshigL3/LTLhm/wxi9RYIZq7HGFPKirG2WTQK3wZV2YEIXyvz
	 bc80isVAnYHNxUqdEftlCtWTOUlYdUR3LJ9ZMuqRgWPL3Bs7xovld0HkDco1DtcrYP4hS
	 En5gg1GiUnWAyXSKTqax488jdzTszKWczGjylGLZiM7kHkWh/NbURsQ3BhXMbCoocCddy
	 WmK8MK1f95gr4jx8vfZ6YpUYfCuvW0mYhFIQssHXPNEKsRr9xCfq9PfU23sr81KRw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeEFP2+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB09606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WeEFP2+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCEC1F000DA;
	Wed, 23 Dec 2026 16:41:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044069;
	bh=1sk3wtA3rpTgTNy7QbenGTv7ffVJmqlmicaKrNsMT6Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WeEFP2+QELPe40lNXttRPiKWrYjWCcFW2dxfsn0MKKd6+b0aoxCm9GhHbwg1N7Vry
	 r+jNX1BOhvkoAyMZ8OmP3FaFDMSAHQYT0wlHk5mRl2oTibW1l8ob3GuQaySzYi/9AC
	 BwgFF5AuU9FO+ICNRHrlEHfBGvcCg7fAg3Af8o346VbwA2I/cKx/aIM3Rl0UvTeAxm
	 qfysqIyKry0HaGzt/PYHzNTMF/mcQC4nHQL2DA18PXi2tR76ShBuwbzQ6vcdWe63EB
	 4JRDzG94/FAJpEK9tXyCXd5KaPaUMpc5kUoUJhVxUiy0tdS27UzNQdEgZmi3m2gJGJ
	 ZXmt9G1EstEgA==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:25 +0100
Subject: [PATCH mptcp-net v2 02/16] tcp: ulp: fix torn ops when cloning a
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-2-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3599; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Z1676E+UWvsypzzgrpje9VMf9MzajAsZOA+N4JEcUIA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f053mXjOz9BAUrz/bfdcr52m3izHDH7tvLFB7OmNw
 tnyc6bFd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEyk34yRYeqloNRLkT1MGk6/
 p/0WyHombba2Oe/vTe7jm+sVP9/zvMXI8Kvi18Z4Y21dsSABzuOOOu9Ml60RUPnwcrJXkVch2zp
 pHgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. Its ULP is then released, and the
pointer to the ULP ops is cleared. If this happens during the copy, the
new socket can get only one half of this pointer: the copied area is not
aligned on 8 bytes. The kernel then crashes when using it to clone the
ULP.

To fix this, read this pointer from the listener again, in one go. If it
was not set, don't do that: after a shutdown, the listener can get a ULP
that cannot be cloned, e.g. espintcp.

Only the MPTCP listeners are affected, even with plain TCP clients: the
other ULPs cannot be used with a listener. The previous commit handles
the case where the ULP has already been released.

This issue has been observed while testing another patch, by closing
MPTCP listeners in a loop, while clients are connecting to them:

  BUG: unable to handle page fault for address: 0000000082875d78
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:inet_csk_clone_lock (net/ipv4/inet_connection_sock.c:1201 net/ipv4/inet_connection_sock.c:1270)
  Call Trace:
   <IRQ>
   tcp_create_openreq_child (net/ipv4/tcp_minisocks.c:557)
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1740)
   subflow_syn_recv_sock (net/mptcp/subflow.c:934)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   (...)

Note for the backports: before commit 55250b83b02a ("inet: reduce
inet_csk_clone_lock() indent level"), in v6.15, inet_clone_ulp() was
called from a nested block: the new lines have to be added just before
this call, with one more tab.

Fixes: 1323059301c8 ("tcp, ulp: Add clone operation to tcp_ulp_ops")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: don't read the pointer again if it was not set, and
    mention the right commit in the note for the backports. (Clashiko)
Since v4: new, for a crash observed while testing another patch

Note (Clashiko): SMC no longer uses a ULP in the stable versions either:
"net/smc: Introduce TCP ULP support" has been reverted there as well.

Note (Clashiko): a crash is still possible with a ULP that cannot be
cloned, set just before the copy on a listener being shut down: this is
not new, nor linked to MPTCP, and to be looked at separately.
---
 net/ipv4/inet_connection_sock.c | 3 +++
 net/ipv4/tcp_ulp.c              | 3 ++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 7e1e8d3dc3a9..d4185f561d3b 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* a closing listener might have cleared its ops during the copy */
+	if (newicsk->icsk_ulp_ops)
+		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);
 	inet_clone_ulp(req, newsk, priority);
 
 	security_inet_csk_clone(newsk, req);
diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
index b58045df101e..8bc0ec5b8a83 100644
--- a/net/ipv4/tcp_ulp.c
+++ b/net/ipv4/tcp_ulp.c
@@ -124,7 +124,8 @@ void tcp_cleanup_ulp(struct sock *sk)
 		icsk->icsk_ulp_ops->release(sk);
 	module_put(icsk->icsk_ulp_ops->owner);
 
-	icsk->icsk_ulp_ops = NULL;
+	/* Paired with READ_ONCE() in inet_csk_clone_lock() */
+	WRITE_ONCE(icsk->icsk_ulp_ops, NULL);
 }
 
 static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)

-- 
2.55.0

