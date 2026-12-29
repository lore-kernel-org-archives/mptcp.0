Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584698;
	b=nL+fmapWTrx+yiLr3Dt/jUJjZXy39bX14UJkGzEj6MtDzaZ7vi8tNo1H4Oo4y6CHqZ0B
	 0gtlqIWozlqUi7KsjfZ+HZJFfIrf8SFyyHaE5PpwpNw/eme7e03OHxi7xj/OcDM39qH1D
	 pj3VTos5aV5KRQS2qIDNbghvSGHN/CQpApbdGWEern8sFzwkTdoj5p/evsepb/G1Z5dj3
	 MPQrVT/0OoK5+rDXtPapAkhmMnXJoVqUq2lyliPD6eAoIUnvMSfbXphgvOknvIxMxoub2
	 IT8iiSl8fSUrq8rPTRYwZ9IhX7gMIc0qIWQwFLo2RYfhxSCTT2okx+mQJvNfrqOj5xQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584698;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LssYciBNtDimP+iL89+vkZ2bQF8/ADi2FcStDVoUo8Q=;
	b=2GX2Q3lebn2+BXNoZhC8O5WX56vavy6wSpF0akkYZLhVovCJZRtXgiRjWgsld3xiqpXp
	 JK/Mi1rYOunw5xV0d+IFhSMz3jX0GZgJiczV3LIkkKdKsGV7XR/hmGFAQXR9Y+pkQVLs2
	 zXFY92vuS21OuHrpq65gsPvRYePrDQt8Xy2uEnJgCWKNCTxxmr51bX9m8c3QIcS+lL3qk
	 TKqXOBY0SjpcZWc9aPoYR23nZkTmeGDriJ2sdznhlo6eabgcBbxAWmL4isNreFExHDRgz
	 C2vRc79UxwEcNwrnJpXFshZpvnEgC7XYTJLis9k10NCrUw+2a6dl3NfupgLtjgYEoww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAUj9A2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C011606A31F;
	Tue, 29 Dec 2026 22:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAUj9A2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 945F21F000D9;
	Tue, 29 Dec 2026 22:51:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798584698;
	bh=LssYciBNtDimP+iL89+vkZ2bQF8/ADi2FcStDVoUo8Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UAUj9A2eNLaBK/0O6uPY7jLiWQXOFqOYAibtFbDH4wOy/EOlvbVk4zgbNXdJKiHES
	 ZvLQ1cRaq7SCbCGWLH7+2H5WdhtUbe9p1mxv8ggxoH7QXLmVQLLG30VySowBn0XCxd
	 XoywUGJB/Kf+RTVUtdYqbc7OnnKfHUarm4luyR9ny0YeLb6GEWB6wkSisZ7B+vvWLz
	 yGQn+n0ieHK5HQuL/7tUVgFzb2PUzZz4xvTgWMoX856EImGKhvJYJV2r1qXorhoFQy
	 MPoRvR4AfLjyYVn7pYoHgTcg4h0SJwQaz2+FUoU2xU74MZmx68ZcGt28SBnk9g8SqS
	 0WSApzx0icqmg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 29 Dec 2026 23:51:04 +0100
Subject: [PATCH net 1/4] mptcp: don't release the listener's context twice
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
Message-Id: <20261229-net-tcp-ulp-listener-v1-1-ef9578898453@kernel.org>
References: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
In-Reply-To: <20261229-net-tcp-ulp-listener-v1-0-ef9578898453@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Neal Cardwell <ncardwell@google.com>, Kuniyuki Iwashima <kuniyu@google.com>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4016; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=rElcCViyxMqtFkqsMJ22lnAk0M5dmrT4DjsHqzhRvNA=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNLPP0ZmoLik//sXc2s/9X+byMO3PfO38vPnHxZX/8X
 P6PlRqXO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACayP4+RYe1Xr6w/To+urp1/
 X8a6w4Pzz0alVz+F3YMzM7ZwXPoU2sXwP5N37iPnNRNezD64+NmXgCjFqmmZiz23KSYY30wq/KT
 QwwoA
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
Similarly, an IPv4 client must not save its ops in the context of an
IPv6 listener: they could then be used with an IPv6 client.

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
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: if the listener is cloned after the release of its ULP, but before
its ops are cleared, the new subflow keeps the original sk_prot. This is
not new, and harmless, also with an MP_JOIN: cloned from a listener
already marked as shut down, the new subflow is closed by TCP as soon as
it is established.

Note: a BPF program can also read this context while it is being
released: this is not new, and fixed by "mptcp: bpf: fix NULL deref and
UAF in bpf_mptcp_sock_from_subflow()", under review:
https://lore.kernel.org/20261209100009.1798191-2-kalpan.jani@mpiricsoftware.com
---
 net/mptcp/subflow.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..1729c4db5f77 100644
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
@@ -1681,6 +1687,14 @@ void mptcpv6_handle_mapped(struct sock *sk, bool mapped)
 	if (likely(icsk->icsk_af_ops == target))
 		return;
 
+	/* ULP not cloned: don't modify the context of the closed listener */
+	if (unlikely(subflow->tcp_sock != sk)) {
+		target = icsk->icsk_af_ops;
+		subflow_ulp_fallback(sk, subflow);
+		WRITE_ONCE(icsk->icsk_af_ops, target);
+		return;
+	}
+
 	subflow->icsk_af_ops = icsk->icsk_af_ops;
 	WRITE_ONCE(icsk->icsk_af_ops, target);
 }
@@ -1875,8 +1889,8 @@ static void mptcp_subflow_ops_undo_override(struct sock *ssk)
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

