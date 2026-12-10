Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885197;
	b=QA5WNZRIXw548iTfzwm0nzavrUa10xsVmXLuW0c7cuXpXzBioEBsKwagCqjOP/M4/Bzd
	 YvhWyCr0RP4BwCD+uO1iVhQsQykUPf152VR3lMfKkjfLq0gk083s5oCGm7+pIhz6dFwKJ
	 /LePUBPVtCj0sOKpISh0rJXLNQX0GUu9DELKSGDtLrhLkkV1kkYYLYf7/O8N4jwqbCr+p
	 T0mTUdAsW+o/HLqnADdsgPVl/h6DwN21ghRPf+Hxhz97Gb5DDKfS6KrBJ49q+5FW/O7Ox
	 jd830LH3ixr3gNW/XezjYHXP63NzQcWKe1hNiIU8KmGqVIgOG83rvdTXar0++uTq/Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885197;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=NmJ55wRqUyOvJ4HCdl3YyUaPiLWbMwJPXzfZEe7wiZg=;
	b=zZBe/tBrWBLxy2cMaflEPBUGsz0lzuOCnuKoXKijmKj8ccwdnK9SkrzA7a8FhVG98neu
	 170r+q64440+NYpWbvP3x5v+dp8vicO+urXvkoUZKxs4cUw0dT6r5ooqtJFx/v/deMHhF
	 TUYtKYEfUU6W2mTswo9IMTcKY3abdDDe5ILWzJpaMHG6Aw1Gnw4Y6oKWN/HAFaeDpgrTJ
	 dIc7bGz4V6MJ8op0bO/m4m2i0w1oMZIHiBJymPgLBESKDTwRae3JGI4i8pEh2A4lwuQOd
	 oMrt7MbHM9LmyqVW6KVXTHlb2kXK8ejmZKL04tLuffo/82Rra+5YZ+X/MnCsQT6szZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6VY25eW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AD81606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A6VY25eW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53EE81F00A06
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885197;
	bh=NmJ55wRqUyOvJ4HCdl3YyUaPiLWbMwJPXzfZEe7wiZg=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=A6VY25eWtFepn0oFbWoDvXirtwS/JIOR54aHqOaRfQANCnpf/IXTAliw5NBgKCjWK
	 Hmsmr1IasaPqWYSzxzadU4Y8x0dI1KBwKFcGpytMj/haeMQ5iD+JqTfzzYKWG4gkOS
	 GBbzu168tlomNNUV+NtRi331bC3DeKEUCtvz/WqJWcvgPOkSE6HD/20MjnJ9GqpBi8
	 +/3NFnE0n4WiHvOES5YOIXm5KNieSxQ5K8LZraWrQGtQjwOAJf5JysyFW3Bz36mf6K
	 ZRvnZhkqdBesvUoff6ap9tTunBHPKzIoW2VpQlNyX2318Ztd5U0+joegbGv1jbBjf3
	 h/Be5IwDTj30w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 05/12] mptcp: handle SO_ZEROCOPY in setsockopt
Date: Thu, 10 Dec 2026 14:46:19 +0800
Message-ID: <2fa3d9607db475cfaf2dd787abc6fe0f07c9f278.1796884991.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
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
index 85695fe00cc3..26f90ad51c0e 100644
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

