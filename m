Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797943343;
	b=XuJwFoHKQ9KQxVPP/tFmQuwtt4+73XEE7oWQe2wznQsBzfR6qIJJMjLhhloHjTEDOEFb
	 qjRFF4jvSDN38iLLUc1TBxFojZvfg32tbQyjPLpXJRrXQgYJXxW6bLKoTIAM+otvDNKBZ
	 6/B+vSv1BdYKEvp2j+a/lKQbe+UXKD1OIm9oSJ/+ADd4W8VoAptH0iejqGwK0vZiYSyi+
	 o3FM4RExv9/bV30riCxn+DdRfgEK8aw3Ofs76zIQrFvxWtO7G8Bra9Vnsyyl+qB2PqPyn
	 w14UWoKQRHAsmLRQ1YeNK/6O3pFBwwQKoOzYz2229qgVh0lrBmvQf0OY+E+5XU27PQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797943343;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s/li2Syvax0b62WQVNpMqqsPdXOgRrSSNhQBI1uckSc=;
	b=frfcaxH6jb4vzTL4kq7aDAIxoVQqXV4IQA9Kgh5f6TaundaEbdisAOe1jRWX4Rp1Wekv
	 x0qQdcEDQJQGlmVwnwRdPMsf1hudr/1Wuc7f7HAHwYY4mLJ1yVxiSxX+VIi/tG9JUJAU5
	 cG95EmD+HHNstIl0LnbdtmZnp+R4t5JVWkpR4ox5A+euHRoR/bKpRxVyf549T1B94ESfi
	 wgr0BSS/mcPOpzrP6GdkozfiIl5vr8vv3JIuOfWAWdJQzptXeSM2TvcSgF3bf/XmnU+E5
	 QCGyNK52Jmv2GrZJFaqLHGCIvKekiTw83yxPEbdNg9aDedSwi6eOZ1u3gEUOOUfiICg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrjoyMRu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BF0606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 12:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XrjoyMRu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0B431F000D9;
	Tue, 22 Dec 2026 12:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797943343;
	bh=s/li2Syvax0b62WQVNpMqqsPdXOgRrSSNhQBI1uckSc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=XrjoyMRu/rdRz3uxJ08oJUkzN05VgDEavZ4W4OQoapxTc0kOMgWZ/PgADZTl7nPRr
	 YQ3QF23LvxMDnVD85qB5Euxl3qQu/zHqri8fzmu6xUuCDfljVWUGqqkmvmpyb1GIxm
	 80mHq254KTTw81noWZX68yYp98T7UoNmk4g4MrF1VqgZFnv7zUd/DcQ3OAuCKqmGYT
	 Jphxty8JOIH58AMqo148mRjTADuSXrRGgXvCvRjOv3u2JBm5KWFcwvcoGuBGsgeQ+6
	 dvle3dTjnT7GAAK1fdy19p4nzQF3Kdx7hRRRV0K7qRIyCvquwhe1EgXSNfjlo+q+Nd
	 a3duQBgKbQUpw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 22 Dec 2026 13:41:29 +0100
Subject: [PATCH mptcp-net 02/13] tcp: ulp: fix torn ops when cloning a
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
Message-Id: <20261222-mptcp-cmason-fixes-extract1-v1-2-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2945; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TMZi6KpLzqJfOpmhEYtP4v6tXyM6cOSDqDNvdqcyHXo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1ChR1feYLcerxzjZ87P1gxnT9tNAJYm32x4/9/xjyf
 c/GqgvaHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABN5HsTwv77MYuPcjebGPRWW
 7u28SpIcu/c2Cd9mzTqtuP9Nl9AcdobfbBvntXJW8qTO+vNH7mvZNj+5JS/fbA74tXSPrtbu41m
 u7AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. Its ULP is then released, and the
pointer to the ULP ops is cleared. If this happens during the copy, the
new socket can get only one half of this pointer: the copied area is not
aligned on 8 bytes. The kernel then crashes when using it to clone the
ULP.

To fix this, read this pointer from the listener again, in one go.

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

Note for the backports: before commit a3a128f611a9 ("inet: consolidate
inet_csk_clone_lock()"), in v6.15, inet_clone_ulp() was called from a
nested block: the new lines have to be added just before this call, with
one more tab.

Fixes: 1323059301c8 ("tcp, ulp: Add clone operation to tcp_ulp_ops")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Since v4: new, for a crash observed while testing another patch
---
 net/ipv4/inet_connection_sock.c | 2 ++
 net/ipv4/tcp_ulp.c              | 3 ++-
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index 7e1e8d3dc3a9..7c15562c22a6 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,8 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* a closing listener might have cleared its ops during the copy */
+	newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);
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

