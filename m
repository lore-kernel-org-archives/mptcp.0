Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485987;
	b=TUwsQYUtig3eLPoii+dYxpuhqACmbrfPayzp9hZZSAZLnUS6PWe61RfIicNHgNW3pFnw
	 6fdqPUxssWGgCdHVjRHoISiHf869s1zaFoE6O8DBIRdcwDQSnJnZeUcN0PGQyDhrKKKyh
	 EU/bvA/8+K6o8YL2qhA7vaaDz1xIjAbVmvwp+pDeu05FXXvneYzyv4mukid9M16rpRxwO
	 TpKVe+tDrA/qUnPmJ7+fM95kBt/V8r/MWllji7amgTlRjb1TIL2K52MrIZ1b/VAlRpXOQ
	 CTJAPNrpRXHF8fOZwBxhXOgeF5pkYpBBSJ0lTZ4PLMD++4zT7MMPa6Q8fZIHz0dah2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485987;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U1O9riHySjWTpcJ+weaP31ZfyrUIj2crNUBqhs7/MXI=;
	b=3bxJx/9/C8NNGkOR9vY7HlJYFEB7yGMyPB0TgL0N2D/ereFWFPE0B6SHVW5s5MeLzN6v
	 B3XtCfcyE8CXrwR3YrtVgJcH+CRbYQVIM65sH1edh/CwDiiLQyx17A/TYzgsMhhQa+HKb
	 q8kiKGB4TAFQGT1IbbTR+YFJOryRW+56/u2abcU6tyfH5qjge9RxDzGOT8om4NSGb4B6q
	 UKFXEsBKTib5gUh8VL1WzGgUc7x0I6ER0o9JMIZ5pQjsSeKwGEfZ4L9kBFgsvzyiE28xL
	 ZjCeB0agcee7XcxnT6vS/DfH5dBzCBmXhS217Q4kbevKjK+bUgr6roiiQLJlNRifxyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmrzO5mS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6AA3606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UmrzO5mS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0211F000DC;
	Mon, 28 Dec 2026 19:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485987;
	bh=U1O9riHySjWTpcJ+weaP31ZfyrUIj2crNUBqhs7/MXI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=UmrzO5mSAsIF0LLaqlOLlD5UK8oOhHJg2nHftxHJ4mxYB7cHxDjbAw4/sh3AU0S+1
	 0AcoGBo7sgkXE1DdsuEFr13LfxVhNW80GsL6pQMyxroLirB9unqm8SM7W/EKfncCIF
	 GAuRUq7nAXjT2NLJJL2VjE3uinpUgJz2BgHnUM+nobSviLN0xF394BwPujILwMajGU
	 uZOVeLmBuYNbf8bdsXbWc0SjsPAP3VKMZGL2lGVfai34pBQhotdqp3CgCk4oB2vF/1
	 WONt/PWvW978tDVaZvPBOJlt4vPMo19y2yfqrLFv+i5UXgfN4ad0iR434MBW9L6yAn
	 81oTEMoF6v/0w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:44 +0100
Subject: [PATCH mptcp-net v4 02/19] tcp: ulp: fix torn ops when cloning a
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-2-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3637; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Zw4tZ9y2fgUZ3WDzB27EzJjLf+RfJHfsLzQzvbT7MSM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl+OPft6kkR6dquWxPQ5wVvupWSLOLpqbtgizVDYK
 P4pN+d6RykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwERO/Wb4K/N/5e6zP7I6yvSu
 3rggVnStwnxWo6TGeSZxgRDu+emJkYwMUw6xPEtkvc+xQKui52hG+J7TD2T2mKlZ8lnHrp/1RqC
 dAQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When accepting a connection, the listener is cloned without its lock: it
can be closed at the same time. Its ULP is then released, and the
pointer to the ULP ops is cleared. If this happens during the copy, the
new socket can get only one half of this pointer: the copied area is not
aligned on 8 bytes. The kernel then crashes when using it to clone the
ULP.

To fix this, read this pointer from the listener again, in one go. If it
was not set, don't do that: a former listener can get a ULP that cannot
be cloned, e.g. espintcp. This other race is fixed by the next commit.

Only the MPTCP listeners are affected here, even with plain TCP clients:
the other ULPs cannot be used with a listener. The previous commit
handles the case where the ULP has already been released.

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
Changes in v3: commit msg: mention the other race. (Clashiko)
Changes in v2: don't read the pointer again if it was not set, and
    mention the right commit in the note for the backports. (Clashiko)
Since v4: new, for a crash observed while testing another patch

Note (Clashiko): SMC no longer uses a ULP in the stable versions either:
"net/smc: Introduce TCP ULP support" has been reverted there as well.

Note (Clashiko): no need for a WRITE_ONCE() when setting a ULP: with the
next patch, this is no longer done while the socket is being cloned.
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

