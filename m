Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943342;
	b=yVfqXk2v7Kia7ZY8b/hELewbYdoTZ38KwNK4d6iUk9cUQtDzzVrh/gxBBx9eBWJ/h3Ky
	 bccu4ADyQRVpsEWeK+i4KN4JcGcNinhhNTE1vE1/JxxhKfcjPW7pcW+bJ7IBhK4LRWVXw
	 72RE0rzJYygjR/60U4TsdKlRp7x3TVRlCQssHTOw+cJAiVdryEOjVTgwQSc6oIGHA820Y
	 4fC2K5yDzvLjEe2rENkOQ/AZ3gVx0PhgMxAeOFmy76DAb7FdcxKqULBH2QSjvbAHq0v1d
	 IY4pSR7z+qOsIwSLYUTKWxJMsvdRs9rl5Uz9mD7qvn6NBjqlVjyJnQj9H6YYva2yXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943342;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wi7FXZy2lFzHfYzL8Wp3Pmc59t9yE6WJKXz47EDEH3I=;
	b=VOUIXvwUcqdtZcdbshhdDw9kag9IR1f9w1mkfGhoNTDIZVGcKpHa6IBFTHz7Nf3baPVF
	 JqiXaL47cVikwNwsfICIuJwfRKdDRh+tuIWroCqvh3gHPIVM2JzepsYjXVG2+jaJRUEOq
	 FhVkeBnF45HWmuzlf6aLWGhsTmhWVV3IeQYxx6YeK4Zt5XB4GXuGpmiNMZJtr4Y/1uFf5
	 EbWzGYgT01it/+OL4JFTCrfTmmRPTocTSqfSTg1hhKjV2ED3SjhG6t1XlWit8FPdnBYBm
	 IoZCSvg404P5Wb63IcxzJdq7Cru1BxRnTTkcKglyjEfL7ITmtzX9gfpIZyfoiAVx82w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqsMjEqO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2240606A333
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DqsMjEqO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27AD41F000DA;
	Tue, 22 Dec 2026 12:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943342;
	bh=wi7FXZy2lFzHfYzL8Wp3Pmc59t9yE6WJKXz47EDEH3I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DqsMjEqO/Z/7yZEmFKJhXjXoBIKcMkppqogLmrLfPZbfCEsHWf8nSZYxYqoHoNMZ8
	 Zaoog6vSbcJjNcVRDCoxSNOP5M5JQSAJg/4SUrbq71qEr/MgfFqdtLzWZWy1WSW5XT
	 JyB5mn6s6BnEbz23q2SabvFFx7KOUEjKfzW4eyatuoeoChxkNH36d/jd3k5rLXAkbt
	 80qVK3kBowvGwz+xYTQHxJtO+Qe63VUL3H8ok3/BafJ0fUzC8P343R0R7LqCVws+1Q
	 sbRnzTBzFQ/mJFGU0gB4Qy9Y5ND47ge8o+xPj46V0ivxSyCyJNnPujbO9KjExxGs3H
	 FGTaVz0uSA5eQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:28 +0100
Subject: [PATCH mptcp-net 01/13] mptcp: don't release the listener's
 context twice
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-1-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2851; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=1t9lXCnnNZAXIWtmD1Pa5koFhUNRGlQrzuZDxjxh8Hs=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1ChT2Krpcnsjy8E9cc4qm22SR5+fvO6/cvIBJV3nPP
 TXzUPZzHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABNRYGP4p91dtEHto83hnL4T
 /F5/Dv4231YgK8Bo2cuxvXilkk4bDyPDyYmze5ZfrBLPOnzxa+PZFwnSG7Rj+E96pokk1NTduLy
 RCwA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. If its ULP has just been released, it is
not cloned, and the new subflow keeps a pointer to the subflow context
of the listener.

If the connection then falls back to TCP, because the third ACK has no
MPTCP options, this context was released as if it was the one of the new
subflow: it was removed from a list, and freed, a second time.

To fix this, handle this case like when the context of the new subflow
cannot be allocated: it is no longer an MPTCP subflow. The original
sk_prot might have already been restored on the listener before the
copy: don't modify it then, not to use the IPv4 one with IPv6 sockets.

This issue has been found while working on the next commit, and
confirmed by closing MPTCP listeners in a loop, while MPTCP clients are
connecting to them, and a firewall is removing the MPTCP options from
the third ACKs:

  Oops: general protection fault, probably for non-canonical address 0xdead000000000108: 0000 [#1] SMP NOPTI
  RIP: 0010:mptcp_subflow_drop_ctx (include/linux/list.h:264 include/linux/list.h:275 net/mptcp/subflow.c:839)
  Call Trace:
   <IRQ>
   subflow_syn_recv_sock (net/mptcp/subflow.c:1059)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207 (discriminator 2))
   (...)

Note for the backports: sk_prot is only overridden since commit
b19bc2945b40 ("mptcp: implement delegated actions"), in v5.12: the
modification in mptcp_subflow_ops_undo_override() is not needed before.

Fixes: 4c8941de781c ("mptcp: avoid flipping mp_capable field in syn_recv_sock()")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for a crash found while fixing the one of the next patch
---
 net/mptcp/subflow.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..1f95dc268d11 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -937,6 +937,12 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 	if (child && *own_req) {
 		struct mptcp_subflow_context *ctx = mptcp_subflow_ctx(child);
 
+		/* ULP not cloned: the listener has just been closed */
+		if (unlikely(ctx == listener)) {
+			subflow_ulp_fallback(child, listener);
+			ctx = NULL;
+		}
+
 		tcp_rsk(req)->drop_req = false;
 
 		if (!subflow_child_get_net(child)) {
@@ -1875,8 +1881,8 @@ static void mptcp_subflow_ops_undo_override(struct sock *ssk)
 #if IS_ENABLED(CONFIG_MPTCP_IPV6)
 	if (ssk->sk_prot == &tcpv6_prot_override)
 		ssk->sk_prot = &tcpv6_prot;
-	else
 #endif
+	if (ssk->sk_prot == &tcp_prot_override)
 		ssk->sk_prot = &tcp_prot;
 }
 

-- 
2.55.0

