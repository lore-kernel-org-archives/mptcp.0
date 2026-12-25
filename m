Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201487;
	b=naFzNEcIjAG6w82X32fpZpZtJ9fkfoh/1FPKK+kCP5o2eGccX/hR0lJSl7sbL0com2P8
	 fcvfc1OjOsBDDqFyV7Pr7trmKwZ4iEOd1f/3KQjD5yuFTZD7vRjUE7OqW21wXyzNt+95w
	 lS6mGl+65W87EThCEz9mGvWiCEECP3tT5UCBtzuiwsZBc6ChCziE3CTmN7XPuiAe5uekC
	 N/utwNgLxyLhPNZckELZiqjOSHLqBYm4S4LN05kXuGNrN5QME3ta01RNhXIVVhwR/ZzER
	 4bL4cWrI1HZXwAjQTmZLRtpzq+Ezlva08sVs3D19qwUcMPDQWA33uW1BI5tvMn5XPYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201487;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=U1O9riHySjWTpcJ+weaP31ZfyrUIj2crNUBqhs7/MXI=;
	b=FDVoBGtDM717ZIRWop2LtpfhXLke0dWh+Q2ifuVyrSazvYHJyBmgMHFHOvHOkrPWijN3
	 7zYyYV857Y8FoZozl4JgGD7eZjwKPrZ9+WbxBbuOukV8qL0m0nW8n7PWfy0Jp01ZYtNZT
	 mGJbrOiwE5iTyqeVo86jP6N3UxKFiqnEmS/moXTlKTPsJIWWBQZ0Et7baUbpWAwmuA3LE
	 v/9GSlT7GverPDnUi5yfTbiG7lH27IGAllHRdCgeBeKbzXoOqn2cZH8iJmSsxB1CyxHiM
	 NBkjARCKMlEQ9ycySshY30g0sVsnkYkfS3npFGTdCX1dFuvDguhwq1/nhVk6QJbiepA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DU/EyrSh";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24798606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DU/EyrSh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90F481F000DC;
	Fri, 25 Dec 2026 12:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201487;
	bh=U1O9riHySjWTpcJ+weaP31ZfyrUIj2crNUBqhs7/MXI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=DU/EyrShZmGlW9owC9cjtm6YAtKjTFLuc0YIy5H7vACB/gp4E6Jj3HdGdaCktunxv
	 OEyxG90b8oUWCe+VaGYZYmTijOKbKivGMjBHVEVA37esF4C1gvppG7f9bqU3EQps0D
	 rpMUnArWJFj9wuiVYBFVdPHo57tWE2OlwDeVlXIJz8RRgpgubEB/W3mhnRH6A+3/71
	 XvCClFeu5a985uaeOi7pdAdCmRIrz5n1WIIov1qzNTpVx++CpRNx5Ha9VsGsQJa0hP
	 Om4CIypRqxDDI659Yg2XXlT8M8NOW6D8VMX7OjsmuGihAbAec2OBklRQbSPqq0ta1J
	 pnli1TdFQR6+A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:06 +0100
Subject: [PATCH mptcp-net v3 02/19] tcp: ulp: fix torn ops when cloning a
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-2-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3637; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=Zw4tZ9y2fgUZ3WDzB27EzJjLf+RfJHfsLzQzvbT7MSM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EuqUg6t3FxR96vG8c2bp1T1qi+K2v9MNmOy049Lhn
 yZakczpHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMpWsvI8CBN4rn+//bKcG/b
 kB4bhVnx/V2GT/Re7knXre6foXG+kpHh0OTNf7+e8uATsV1xZ2VIfk3Aud9uK7WXCltJqmUd25r
 ABwA=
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

