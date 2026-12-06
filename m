Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796519253;
	b=W5aq25kDl4uLTWyLduXCJmooGdbp9XOMlV2WMC+okxjsVqgmd00yyNQIYnkNI92jij9g
	 hRL3Q4cMO0Xpr8wv/kAWcldN/Q3cQtm1Dp5RSnTBb50b+AD8cat2wwzTUQFLQLTDm/2W5
	 /NOZVRb5FvYEj3CHP3I9PR1eFRi9vcVtSlq7X9tGoKwpHjbbzfWts8Cc1wQX+ilOKUNdD
	 S+QIAaA0sh16RDP/iNOUD+7t5+FKDC93xcszLSTimuYNYXimz5zTVO21Htt3tDNjYPkRi
	 zjbelubzJoQ66V+YmHgKUkuGbQTt0EE0fZrxyBkgZbYzeKYGR+9+UrM3pP6oDjUwgWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796519253;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pyfl5ckQU/N3hS4lm6Q8Lh7aUdTsz53AKnTFHfd4aHI=;
	b=0a9Xn/zfRGmy/V8BXh1w2BSz7CDw7HDnizGOM9qoeMeXBt9uABxbXyk2RNgsavQAFvJ7
	 x15B1WSLOc187ysYr4oX0lkj9P5BSAPd3vEh4kpefb/dk5vo/YnEElAzS9wsqyad3a5ht
	 HvgfT4GbK5D24DNIEdObUUIEuBbTV0o+qHM6Lm0mYr7vmv6Wkjz2YkP/Q/aZ7orCwT8+H
	 Qz9V/UtJNpag00KpauiYt6R0hQJqfBABu09vAAbVsm0WLgqrFnGQHCK3gfiKIK8LOkVi8
	 ozek+QtCKz5XupTxpd+lbtdhdaB59nuQrZOKqSfflZpuG4Sde6YY6xZAr5pZnn0yJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp0nmy6d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B961E606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 01:07:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cp0nmy6d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B20171F0093B
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 01:07:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796519253;
	bh=pyfl5ckQU/N3hS4lm6Q8Lh7aUdTsz53AKnTFHfd4aHI=;
	h=From:To:Subject:Date;
	b=Cp0nmy6dQTR3cntQlISXkVSsug2eD978otpKiSxr9hn/TJrcURTNGtbRaUVOCTftw
	 DJxHWGpJwXKjTGI3NMxyYNEwsi+R+Bzb9cztyW51S31YAfsMhqlN+05Xo2x5XTbsvz
	 8yfz6i+Bi6V1snJdPUXsLtVYZD26lAfxMH6YqWwN6LAeVq2i2ZHvufEyEZLywV+pCQ
	 AZWH9jDo73r9N4LyGCENhEYmMXfh3Nw5JrGIM5nTTeu9ABeM0XbNZ5Km/OlBD18y21
	 oEwOLxvTdVat9j5MR8RKZPRVqd4gcvVabD/1EY4y66QLBwK1D2GNmUa9Z4+N0WbO/f
	 yGLr9cE2S75fg==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v9] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Sun,  6 Dec 2026 09:07:29 +0800
Message-ID: <30e3f1d6eabedf2cc62dbb742d48983187c90ffd.1796518897.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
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

Since mptcp_inq_hint() uses mptcp_data_avail(), it no longer counts the
DATA_FIN while data are still queued. With TCP, the FIN is counted in
the TCP_CM_INQ hint until it is read.

Add the FIN byte (+1) when SOCK_DONE is set, or when the new helper
mptcp_pending_eof() reports a pending EOF: an in-sequence DATA_FIN checked
by mptcp_pending_data_fin(), accepted on non-fallback connections, or on
fallback ones once tcp_fin() set SOCK_DONE on the first subflow, using
mptcp_check_fin_eof() shared with mptcp_check_data_fin().

The RX path may queue the data directly on the msk receive queue and
leave the DATA_FIN for the worker to process. If the receive queue is
drained before the worker runs, the hint would advertise the EOF byte
while SOCK_DONE is not set yet, and a non-blocking recvmsg() would
return -EAGAIN instead of 0. Process the pending DATA_FIN synchronously
in mptcp_recvmsg() to close this window.

Keep the 'seq' parameter of mptcp_pending_eof(), although the only caller
currently passes NULL, since it will be used in subsequent patches.

This way the fallback FIN is counted without waiting for mptcp_worker(),
while a RST-induced emulated DATA_FIN and a stale rcv_data_fin on
TCP_CLOSE are not counted.

This has been reproduced with new Packetdrill tests, checking TCP_CM_INQ
while data are queued with a DATA_FIN, or with a FIN after a fallback to
TCP:

  mptcp_inq_hint.pkt:37: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50
  fallback_fin.pkt:19: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50

Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v9:
 - Process the pending DATA_FIN synchronously in mptcp_recvmsg()
 - Mention in the commit log why the 'seq' parameter of mptcp_pending_eof()
   is kept: it will be used in subsequent patches.

v8:
 - https://patchwork.kernel.org/project/mptcp/patch/29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn/

v7:
 - https://patchwork.kernel.org/project/mptcp/patch/20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org/ 
---
 net/mptcp/protocol.c | 48 ++++++++++++++++++++++++++++----------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..7ae33bfd2d44 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -566,9 +566,9 @@ static void mptcp_check_data_fin_ack(struct sock *sk)
 }
 
 /* can be called with no lock acquired */
-static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
+static bool mptcp_pending_data_fin(const struct sock *sk, u64 *seq)
 {
-	struct mptcp_sock *msk = mptcp_sk(sk);
+	const struct mptcp_sock *msk = mptcp_sk(sk);
 
 	if (READ_ONCE(msk->rcv_data_fin) &&
 	    ((1 << inet_sk_state_load(sk)) &
@@ -588,6 +588,22 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	return false;
 }
 
+static bool mptcp_check_fin_eof(const struct mptcp_sock *msk)
+{
+	return !__mptcp_check_fallback(msk) ||
+	       (msk->first && sock_flag(msk->first, SOCK_DONE));
+}
+
+static bool mptcp_pending_eof(const struct sock *sk, u64 *seq)
+{
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+
+	if (!mptcp_pending_data_fin(sk, seq))
+		return false;
+
+	return mptcp_check_fin_eof(msk);
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
@@ -717,8 +733,7 @@ static void mptcp_check_data_fin(struct sock *sk)
 
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 		/* on fallback, also emulated after a reset: check for a FIN */
-		if (!__mptcp_check_fallback(msk) ||
-		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
+		if (mptcp_check_fin_eof(msk))
 			sock_set_flag(sk, SOCK_DONE);
 		smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
 
@@ -2480,22 +2495,15 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
-
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = mptcp_data_avail(msk);
+	u64 hint_val = mptcp_data_avail(msk);
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
-
-		return (unsigned int)hint_val;
-	}
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
+	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
+		hint_val += 1;
 
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
@@ -2544,6 +2552,12 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk))
 			continue;
 
+		/* The RX path may have queued the data directly and left
+		 * the DATA_FIN for the worker to process.
+		 */
+		if (unlikely(READ_ONCE(msk->rcv_data_fin)))
+			mptcp_check_data_fin(sk);
+
 		/* only the MPTCP socket status is relevant here. The exit
 		 * conditions mirror closely tcp_recvmsg()
 		 */
-- 
2.55.0

