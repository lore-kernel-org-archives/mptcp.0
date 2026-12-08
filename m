Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721319;
	b=a9+g2e1qGcBSwefedPcR7YyaBGQ6cwWxXfJ95Z982kePZ4rMI/YarpNxgwYKNH475NPe
	 iyZz7h4mCywZH1juQpo1XPWxYFKNO5XmuQ3Stwd0I0Lu7UQ84aNiARBvVSBgvEIl1Lz1P
	 rCvV1USXXRNfcmsAK64gX2EtQsiZHASiKh49ZUH1PYHI4G+R08vdxOTiBk3SNnkafdeie
	 TWCyeOyHk3zpAvPxiZT+1TNmHOZCS/gAxfVxE680TEIqafEdr6f18/gnhM8itY9YPbPa1
	 qsJKhQ0ARh+ra2NT6/HrIbwy3sfDITmNcg35GkN9vcTiDZZZD8tVjlGnmaJf6V+5uZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721319;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0BvjjYqs5cFngO+kQ+zoG70ASldnA/FKlXleVfvDRAI=;
	b=NBUQlLJUCMgztvGnfbAxmVpeGaLFCNE0I7uXavjWEgJOr0RPEG7+TxpC+RxPvZRxTtsy
	 T5OABxPkMF9ijMgLQjcTrmDqlZgqU1Vat1kIfiaZmvVIANA7Wqe4xpDCTSKC9Ez1TLYAF
	 UMHvbUbbDF6WFy60Qbz0kTQVRyg9P/3xT/ltQ+n9yFqAQTp4iZMlzS2JNs8ImFbQq9s24
	 lytfIC/jMLbzlLuh5pyqPfvzAwUPs2R7y0fSdMetwYSpawxjpr27/9+rd3gyKEv6yJZqY
	 4bXbeaPgosIW4ZiBJHF+QGyStJbC4Gb57Vpf6os3pFfRqVDv+LDGVBmrpY8JlYnYLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byOZXS7a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 797D4606A32F
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=byOZXS7a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F2121F00A12
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721319;
	bh=0BvjjYqs5cFngO+kQ+zoG70ASldnA/FKlXleVfvDRAI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=byOZXS7aTXeFtK2wWWWGIdh5JbPdvNHy44dEI+Bb/6djAP4BhlgXGbGAqY8SA1yMo
	 hLn3NNbT6Hek+0/alFi0Nhs7faP7U5xDBNH2IPlg3vRfv8H6qNqNvDZ13RialQ7haE
	 lBvd/mBdlC/79xthNMy0Pk6Re6Ilm5mS2436ypBmvpz2oAuMvxFA1RLGdMLFXnQFSW
	 Pwxe1IKQZQ8tqikhTy6qx9Tgp41ZmsNp9XISkibldAkH0P2K7hrJtBayv/L+lJ29Yf
	 jL73GGXiVFVs0zaRWURoIqPXJqTYR2y4kEKI4zT18z0Lwz5hqO+YiK1TcrDHzgVaYQ
	 BZxlT8E7Wy8fA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 2/4] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Tue,  8 Dec 2026 17:15:10 +0800
Message-ID: <ac86030198523fb42bf05ce1983593dcd881e382.1796720923.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796720923.git.tanggeliang@kylinos.cn>
References: <cover.1796720923.git.tanggeliang@kylinos.cn>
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

mptcp_inq_hint() uses mptcp_data_avail(), which does not count the
DATA_FIN. With TCP, the FIN is counted in the TCP_CM_INQ hint until it
is read.

Add the FIN byte (+1) when SOCK_DONE is set or the new mptcp_pending_eof()
helper reports a pending EOF. It uses mptcp_check_fin_eof(), shared with
mptcp_check_data_fin(), so on fallback the FIN is counted only after
tcp_fin() set SOCK_DONE on the first subflow, not on a RST-induced
emulated DATA_FIN.

The RX path may leave the DATA_FIN to the worker. Treat a pending EOF as
an exit condition in mptcp_recvmsg() and mptcp_splice_read(), and let
mptcp_stream_is_readable() return true on it, so the read paths and
mptcp_poll() report the data or EOF consistently with the hint, without
waiting for mptcp_worker() to set RCV_SHUTDOWN.

Keep the 'seq' parameter of mptcp_pending_eof() for subsequent patches.

Reproduced with new Packetdrill tests checking TCP_CM_INQ with a DATA_FIN,
or a FIN after fallback to TCP:

  mptcp_inq_hint.pkt:37: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50
  fallback_fin.pkt:19: runtime error in recvmsg call: Bad data in cmsg 0: expected=51 actual=50

Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 48 +++++++++++++++++++++++++++-----------------
 1 file changed, 30 insertions(+), 18 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index f41944dfd8d5..83920fbcf69c 100644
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
@@ -588,6 +588,18 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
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
+	return mptcp_pending_data_fin(sk, seq) &&
+	       mptcp_check_fin_eof(mptcp_sk(sk));
+}
+
 static void mptcp_set_datafin_timeout(struct sock *sk)
 {
 	struct inet_connection_sock *icsk = inet_csk(sk);
@@ -717,8 +729,7 @@ static void mptcp_check_data_fin(struct sock *sk)
 
 		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | RCV_SHUTDOWN);
 		/* on fallback, also emulated after a reset: check for a FIN */
-		if (!__mptcp_check_fallback(msk) ||
-		    (msk->first && sock_flag(msk->first, SOCK_DONE)))
+		if (mptcp_check_fin_eof(msk))
 			sock_set_flag(sk, SOCK_DONE);
 		smp_mb__before_atomic(); /* SHUTDOWN must be visible first */
 
@@ -2480,22 +2491,16 @@ static bool mptcp_move_skbs(struct sock *sk)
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
+	/* Like TCP, count the FIN byte on top of any queued data. */
+	if (sock_flag(sk, SOCK_DONE) || mptcp_pending_eof(sk, NULL))
+		hint_val += 1;
 
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
@@ -2544,6 +2549,10 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk))
 			continue;
 
+		/* A pending EOF acts like a FIN at the queue tail. */
+		if (mptcp_pending_eof(sk, NULL))
+			break;
+
 		/* only the MPTCP socket status is relevant here. The exit
 		 * conditions mirror closely tcp_recvmsg()
 		 */
@@ -3712,6 +3721,8 @@ static bool mptcp_stream_is_readable(struct sock *sk)
 {
 	if (mptcp_epollin_ready(sk))
 		return true;
+	if (mptcp_pending_eof(sk, NULL))
+		return true;
 	return sk_is_readable(sk);
 }
 
@@ -5016,7 +5027,8 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
 		} else if (!ret) {
 			if (spliced)
 				break;
-			if (sock_flag(sk, SOCK_DONE))
+			if (sock_flag(sk, SOCK_DONE) ||
+			    mptcp_pending_eof(sk, NULL))
 				break;
 			ret = sock_error(sk);
 			if (ret)
-- 
2.55.0

