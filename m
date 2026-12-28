Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485987;
	b=SW9R99QTCG5dUfTXlTF4qgg+ZuAYAWFem07yQlCrwVXD6/hvjTrRKLfxIYiywtz57Jf2
	 ESq0IPQLjiEAaJYtzFZ6pSNAUOpLT7FYWMmhdzvlKnft6vYcp1viIUn5opEK8zPwTF2tR
	 MaTHHShVf5YCDH+wSBkxLAvL//OHIBjHCSisYR05aXLm7Ua5wOAc480JaY09l47H05Xa/
	 hJTT2qXP3AQKLUdA6DNAuYfzrd18eDJxrzVFYAmOqMzhQS1OBgrxv5XwtDr1qtx/7vhpd
	 YD67s5bxs5CyVTQDezkuWFXx5XCGri/txQo3PyfGSryzkvxicxqEHRnwjj5XAlYBXTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485987;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=zvuYIdSrASk91YS8ljHnrddWjECvL4iJ+xxJB1cODsE=;
	b=aBaMjpRjyXKVJINEagMiDDeIcZTXWs0UFJbGqnKKRAThWXUTraD7YOE/vbIGizo69F/z
	 xPKeKUk8ftEImwP0Csr4QhaX+6VLczzddXWrb3swnalYWO0H5Y6Y6/4BUTYfxnAepXWyw
	 bRIo9/efw/f+GNeMGD9UmbiM7qtn+/yx+8YAfMtRad/AU3ji2Uh9npZtcblm7HccJj+XV
	 K/ZERMIqk7v0gqo7BxDKYkSRe8XB6DBeVvhFY7hGqjDWEJPZf94o+VwSwCW+C3PGPRXE1
	 sVrLGeek0z0ZO/0E+TOb1LsZadbzwBU9UigEU7ZqyDX2c3KYbvSvfN+AQMkbnnkzKgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qyhan2to;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50AC606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qyhan2to
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167081F000D9;
	Mon, 28 Dec 2026 19:26:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485986;
	bh=zvuYIdSrASk91YS8ljHnrddWjECvL4iJ+xxJB1cODsE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Qyhan2to1IbFZBaojvfFY4QihQktnSMX8wHVwvIYnZBtitOp00fXYyEsBD3rsFlmM
	 c6YnG9/X4coSYiVQyvQQyIkk6NSRSWiYfsrMYVWroMj+1DW/uCoVJAHFITLo6R5TIB
	 2+UWc643leQu4s880ctl1mZXHcc0kztHLioIhg0c9V34LbzLNn6Cj0NNAvD2WDdiWn
	 zcVVGzhko7XYym/3iruOD0V606r0uUcnK3bNxUKzdPehRjw3/MP806gnemayV3+Pcp
	 UxfXTOQO55mV4kJ9ZteF0644ZySlUBj+AgzNBVjvYmYTux0UOzvumMYSS9atBOMMAO
	 uaXdHYU4irvLg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:43 +0100
Subject: [PATCH mptcp-net v4 01/19] mptcp: don't release the listener's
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-1-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3905; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=LGKj5YkFnkuf8wdWv/AOqajnT0zWTdBcGeV1/ip1iYE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl+q2rTQrnGi0otPdkZrny1nOuDFcuXEkQceH3s2n
 2vknr2kt6OUhUGMi0FWTJFFui0yf+bzKt4SLz8LmDmsTCBDGLg4BWAiZe8Z/kcVGlWXcvTc5b/3
 pk3e38M5oyh35kHb7J2PI3fKLJ9oUcjwzyz5TtC0uavP/in+OH95wu0d8z9e/nH+tSr/xOv7bE9
 YXWcHAA==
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
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: don't modify the context of an IPv6 listener with an IPv4
    client. (Clashiko, Sashiko)
Since v4: new, for a crash found while fixing the one of the next patch

Note (Clashiko): if the listener is cloned after the release of its ULP,
but before its ops are cleared, the new subflow keeps the original
sk_prot. This is not new, and harmless, also with an MP_JOIN: cloned
from a listener already marked as shut down, the new subflow is closed
by TCP as soon as it is established.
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

