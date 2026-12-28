Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485989;
	b=ay//5oOkMyvHaqivDii3U+SVoczYsAkyDAJH20lJtCGljPT/oRDPgW2KR0E7Y/e/KwxB
	 sDLi0jbVh6FPAZOZQC752DnnZQlVh7k4jy3f0lx3xi8a20vIqLTefq6dlsYufACjIfa16
	 8Qxk7sbAAVvF8qTLyer1YPBo8vb4FvAIg38duzGPzPtJJmtEEOZpmuBmXVLDcQy8FTgNc
	 hFrH6XQRXAqtMzVUgmv/9d6vt7NJHXzL8dUwQNvqEtLBQa9oDuzGnthyDmMe6CP+TzLDh
	 e1pSRoiVpLMUG4dkM+FZMUdjNmalh4GdZg+KPpv5rQ+Iv2QDGqdZEoEu83TJAlPo4pA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485989;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZsfDOPiHY3oMei2Dq4ij7KfndkXujgp1ZB5LNZPiYNw=;
	b=mTf4U5nnGHsCz0k15AUeuk6s0dMAUQcShsx8HJNfIx8IMjgeoaYVW1zCGqQ215NIpHZp
	 k7jVxC0tGRmD3OXJzq0RjUCYtFannqwYgq+A/6SwgdlKzJ8TQVgDqwt2mhAvLqZz52y+7
	 SAC6d3GTfZq3YGHjoXE/H4Ubs1LDqt4tTEytEODq2kB+poDSDkjBhAsKU8k7I5mwZclT2
	 cQjOym76COFH0vVtFuuiRoCmreJvVaaocB/eSm2TRokp1iiTjqXXvmlRGUgUBRFruaIti
	 2UAuRg1DqvzS7ARcfyt8HnkY9NKVtAL1rH63ez7ktzEWvji/0UcNGtGBnKmAbo2kaLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOAUjSj2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1528A606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FOAUjSj2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 815F11F000DC;
	Mon, 28 Dec 2026 19:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485988;
	bh=ZsfDOPiHY3oMei2Dq4ij7KfndkXujgp1ZB5LNZPiYNw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FOAUjSj2Ywt+eXf0q3qr0Qg/tLjuv0JiIBv6b7P0cesIQvQuPLo+n/z49fv3NLHQ6
	 xlGHb7jJMsKg9vzfn/WfuDDDejkNZQEu4IMTHNQJcytKId76W7wDkOxN5CyJVaTqcq
	 IrHPNy0seL38Gc8Q9QvT9QSisBRettJ5ZgLElOxrZCsqEFtfqsduAo9nXqrtzpkH+f
	 dFL0Sv8PcTYOavWtHqVp9uHQDkA7g+RYJDXmihklvqvEueErxUutJMhAPzM3xYok18
	 OpPI43lv4luKmaXCqLTwE8aUdBrgbeICDLHae1P7F6RlrxnBS3VbC/GtbaqcqqD2fF
	 v1polJMt4jNTw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:46 +0100
Subject: [PATCH mptcp-net v4 04/19] tcp: fix torn CC ops when cloning a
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-4-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2622; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=JgQelCBQfqWl8w86xlQDGU6glybqlP+OW7+s4onPJKQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl8Re+z75uWhhNoZ/Gn7Oaec4opPbFayPGlwWGXCL
 wnn37PPdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEyEqYmR4dIOt7BXAfdM8yVr
 otgyF/64rrSEYWnUJL5rM+Z28QofmMvIMIkz0mUt143ZJ61sT3OGPgvftnHnkxPzn6TNXlOc9nv
 THh4A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A listener is cloned without its lock when accepting a connection. Its
congestion control can then be changed during the copy: the new socket
can get one half of the pointer to the previous ops, and the other half
from the new one. The kernel then crashes when using it.

The ops from the kernel image and its modules usually have the same
upper half: this should only happen when switching from or to a BPF one,
allocated dynamically.

To fix this, read this pointer from the listener again, in one go.

This issue has been found by an AI code review agent (Clashiko), while
reviewing a similar fix for the ULP ops, and confirmed with a debug
patch registering a congestion control allocated dynamically, as with
BPF. A listener was switching between it and Reno in a loop, while
clients were connecting to it:

  BUG: unable to handle page fault for address: ffffffff02992af0
  Oops: Oops: 0000 [#1] SMP NOPTI
  RIP: 0010:tcp_ca_openreq_child (include/linux/bpf.h:2497 net/ipv4/tcp_minisocks.c:524)
  Call Trace:
   <IRQ>
   tcp_v4_syn_recv_sock (net/ipv4/tcp_ipv4.c:1781)
   tcp_check_req (net/ipv4/tcp_minisocks.c:942)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2228)
   ip_protocol_deliver_rcu (net/ipv4/ip_input.c:207 (discriminator 2))
   (...)

Note for the backports: before commit 55250b83b02a ("inet: reduce
inet_csk_clone_lock() indent level"), in v6.15, this code was in a
nested block: the new lines have to be added just after the call to
inet_sk_set_state(), with one more tab.

Fixes: 0baf26b0fcd7 ("bpf: tcp: Support tcp_congestion_ops in bpf")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4: commit msg: explicit note for the backports, and no more
    references to the previous commit, which is now another one.
    (Clashiko, Sashiko)
v2: new, for an issue spotted by Clashiko
---
 net/ipv4/inet_connection_sock.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
index d4185f561d3b..07bc242c8833 100644
--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1267,6 +1267,9 @@ struct sock *inet_csk_clone_lock(const struct sock *sk,
 	newicsk->unhashed_state = 0;
 	inet_sk_set_state(newsk, TCP_SYN_RECV);
 
+	/* the CC of the listener might have been changed during the copy */
+	newicsk->icsk_ca_ops = READ_ONCE(inet_csk(sk)->icsk_ca_ops);
+
 	/* a closing listener might have cleared its ops during the copy */
 	if (newicsk->icsk_ulp_ops)
 		newicsk->icsk_ulp_ops = READ_ONCE(inet_csk(sk)->icsk_ulp_ops);

-- 
2.55.0

