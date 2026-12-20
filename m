Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725762;
	b=44TevcgFZJ07VbI5+oe4t5r7Q0pQ0UfbWDCOGmr3M+VRcmJCwQwoJeh41PuR5LFCFWZv
	 Efo5pfNQwI57hl6yQoXWY1t/EGK0Xbd2E94gMQcEF2MngfZul3lZO77BFKIGzNE02YKU7
	 zhq5ToT+t58mhay2NqWjwIzV4MV2KETsGgTO7oTaLQ08oQi7uPCztVomZNJHE7i92/Jz1
	 l2UgVltAVSu5xNau1hBdwj+oDtodat6rzp8yBaABhHlj7qpvTd4T7maKjAr0UWay1J/TF
	 j82J0N82qwYODt32w+Ai7aLjDC+pl/ijwljcXukaQBLb5yBF3lHXauutANJX8wTD+ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725762;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=OgQrf0jAZiCUAdrFnXlh3ukHN/W++HDKzqQ7GRv9MrU=;
	b=lgp3NVrj7rtsAe84O9WsoW1mynP645wTsKbZjMZ5D5wHoFgv3oF+fe3APd6UqhN6XRkJ
	 h12yHpvhxE2O0LuabKtS5pNiH9s513E1bjzn4xB3LTpg9vg8T1nHczMxVu8ObZe9EqvjQ
	 neOr1pV/HIygVQD2ahXJwbAnvgvDxxKx/1dQtMDKL8PfmScgCC0+JMIrlX/dfL9/ztgA5
	 Gno2swMsk0tCqK4+LHGYz7mtkxZMvevr4x7MGm6GBvKws39Eg6Jh8CXBjl5dBxD6K9f/C
	 MswtN6tqDqLmsb6ShIeg8xrTOMPYCy57Mv+S1eWejVy53M1N3ebpfqNx5XmefrJjByg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4IQiy9x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17C93606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S4IQiy9x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50E361F000DE
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:16:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725761;
	bh=OgQrf0jAZiCUAdrFnXlh3ukHN/W++HDKzqQ7GRv9MrU=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=S4IQiy9xzLWPSqz/sXEgV2EnwTpXhSAU2Xm34k8/0pMvy/TmXRlYPYVrr5l0x5aaq
	 PH7AEiHC4dU1DQfLT4GhS7x7RnM5+nmZ1AGM3aRD+cSW9fpFpz/e4HU5123Bkj2xGu
	 Pkn92pAib01eh6Vxk5F0k1551cish9O/GFo6KnEo3adyzPTsPJPStt5nZ1tpmWAkKJ
	 vt/lpjVwrKRdicRRat7Hua3shX3qDXJ53azEubhFAnpF10lgk8/nYuvEoDAvOGi+A9
	 gkfAqhFTemjeK4fkuvRfSFGz79su/k4cspVVXd1LSUlNzdd80nurK/a1vICKGNpRlb
	 8S/26HnA0dVRA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 4/6] mptcp: handle SO_ZEROCOPY in setsockopt
Date: Sun, 20 Dec 2026 08:15:26 +0800
Message-ID: <c366cf0275901f8b07239184df05139f0f3c0400.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

SO_ZEROCOPY is currently rejected by MPTCP setsockopt with -EOPNOTSUPP,
even though the matching MSG_ZEROCOPY path in mptcp_sendmsg() is wired
up. As a result MSG_ZEROCOPY silently falls back to a copy on MPTCP
sockets because the opt-in flag is never set.

Expose SO_ZEROCOPY through the SOL_SOCKET setsockopt dispatcher. The
new mptcp_setsockopt_sol_socket_zerocopy() helper validates that val is
0 or 1 (matching standard TCP sk_setsockopt), toggles SOCK_ZEROCOPY on
the msk, and propagates it to all subflows. Annotate the setsockopt_seq
write with WRITE_ONCE and the lockless read in subflow_syn_recv_sock()
with READ_ONCE. sync_socket_options() also synchronizes the flag to keep
subflows consistent.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/sockopt.c | 30 +++++++++++++++++++++++++++++-
 net/mptcp/subflow.c |  2 +-
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
index 922f6ae5c80c..641d0e789796 100644
--- a/net/mptcp/sockopt.c
+++ b/net/mptcp/sockopt.c
@@ -184,6 +184,31 @@ static int mptcp_setsockopt_sol_socket_tstamp(struct mptcp_sock *msk, int optnam
 	return 0;
 }
 
+static int mptcp_setsockopt_sol_socket_zerocopy(struct mptcp_sock *msk, int val)
+{
+	struct mptcp_subflow_context *subflow;
+	struct sock *sk = (struct sock *)msk;
+
+	if (val != 0 && val != 1)
+		return -EINVAL;
+
+	lock_sock(sk);
+	sock_valbool_flag(sk, SOCK_ZEROCOPY, val);
+	sockopt_seq_inc(msk);
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+		bool slow = lock_sock_fast(ssk);
+
+		sock_valbool_flag(ssk, SOCK_ZEROCOPY, val);
+		WRITE_ONCE(subflow->setsockopt_seq, msk->setsockopt_seq);
+		unlock_sock_fast(ssk, slow);
+	}
+
+	release_sock(sk);
+	return 0;
+}
+
 static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 					   sockptr_t optval,
 					   unsigned int optlen)
@@ -212,6 +237,8 @@ static int mptcp_setsockopt_sol_socket_int(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
 		return mptcp_setsockopt_sol_socket_tstamp(msk, optname, val);
+	case SO_ZEROCOPY:
+		return mptcp_setsockopt_sol_socket_zerocopy(msk, val);
 	}
 
 	return -ENOPROTOOPT;
@@ -351,6 +378,7 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	case SO_TIMESTAMP_NEW:
 	case SO_TIMESTAMPNS_OLD:
 	case SO_TIMESTAMPNS_NEW:
+	case SO_ZEROCOPY:
 		return mptcp_setsockopt_sol_socket_int(msk, optname, optval,
 						       optlen);
 	case SO_TIMESTAMPING_OLD:
@@ -396,7 +424,6 @@ static int mptcp_setsockopt_sol_socket(struct mptcp_sock *msk, int optname,
 	 * SO_CNX_ADVICE is currently unsupported, could possibly be relevant,
 	 * but likely needs careful design
 	 *
-	 * SO_ZEROCOPY is currently unsupported, TODO in sndmsg
 	 * SO_TXTIME is currently unsupported
 	 */
 
@@ -1682,6 +1709,7 @@ static void sync_socket_options(struct mptcp_sock *msk, struct sock *ssk)
 	}
 
 	sock_valbool_flag(ssk, SOCK_DBG, sock_flag(sk, SOCK_DBG));
+	sock_valbool_flag(ssk, SOCK_ZEROCOPY, sock_flag(sk, SOCK_ZEROCOPY));
 
 	if (inet_csk(sk)->icsk_ca_ops != inet_csk(ssk)->icsk_ca_ops)
 		tcp_set_congestion_control(ssk, msk->ca_name, false, true);
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..7c9e5a7cf600 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -963,7 +963,7 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 		}
 
 		/* ssk inherits options of listener sk */
-		ctx->setsockopt_seq = listener->setsockopt_seq;
+		ctx->setsockopt_seq = READ_ONCE(listener->setsockopt_seq);
 
 		if (ctx->mp_capable) {
 			ctx->conn = mptcp_sk_clone_init(listener->conn, &mp_opt, child, req);
-- 
2.55.0

