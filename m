Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796532131;
	b=r8//Ifrs0K+twe4X5UR0p3xA+mSKKWfudNs6GOmIVDSyCOJWmoroN6Gi4PNIMQggc3IY
	 JaAVxPUY3RZ7J0rvpD7WKruvnFNXlW+qB9lyhxIbR3V/ji4laRCO/AUF0K+vrd/v0lMPr
	 ENyQoo2XwFBp07xKqDI7hKu1dWoDkxU0OmM2t/ZiFPXW4I/pszTEre1I6lrNUpuKKZG8d
	 dBmoKUC/TaHTHJ0D9kzAXDQxBndGbX/rTxPp9mhdCCQr2GqOn9/eAWd9TviiN0SwJdJjp
	 9bqIwj6JuI6dUeGVLyPppLdpsZ2+ML7KyXJiVw5neYKrOGNH2IXwxSuzEyqxpT1nATw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796532131;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OoBCjuDgGdj/Eed9HX2VY2NU5qy+RfTVzx+hQ1GZAK0=;
	b=PK6s20KqX7bGwJdMOEzPLLWMeXwgHjN/8FcJvPzE3eTiIm3N86eguijpE8GF8DYhv4BS
	 Y2LBg3ehLegakYaIsJqxZ8kAL6capEelm2FQOQfjTY5VGJio03QSFxQLOvsuKlSQA43nU
	 bLas6ROjTV367Qapvg+WrwN+Ti4ytWLJTvVuddiX7Bws7YXSgvOh3HKSwU7QrzuMpUjmt
	 i2PebZHVhXnBzXH1geSvGiuLa9iettJgvcN/vvLxg4XWIH8Dktu2rsfnaIm0peODRnKJi
	 n7cCe9vNTxwkw1ooMmwkctAvZPV7Bt9f+1bvz1Zf+FlTp3k9QWIqq3uLgTJYM1nMuxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3sGLz7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A19606A31F
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 04:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3sGLz7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC16D1F0092B
	for <mptcp@lists.linux.dev>; Sun,  6 Dec 2026 04:42:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796532130;
	bh=OoBCjuDgGdj/Eed9HX2VY2NU5qy+RfTVzx+hQ1GZAK0=;
	h=From:To:Subject:Date;
	b=V3sGLz7h6XKzq+evfk7wnZkJVDjs2bfIiwvwCejmKG769x03rVYnMF1Gv70ueACbD
	 H8MJcNTbZhh7V9AUVA5idJQ4ibs2OD3b9bLHRm4q3OEA3vj1BwTcQJtk/Co9xvV9xU
	 F3rkZqigG82X/Ev5BXtRhFEZe4ths7qSkwzEoj2zyoERTU8K4PdNbkF2GcAHtLZ82x
	 E69Q80fN6+z8DayvbpkAmH09r/ykNUVpzQ5IkywX3xvsJdmf1ka0C22bJrhYD3uZVN
	 6zRAsIGFsw32nWd5ZjaDRS41D235hnQiRfdeDBxvcLhO/OAA3qZsL35iCjg0kMJ9Ik
	 U9n0LYsX2C/kQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v10] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Sun,  6 Dec 2026 12:42:06 +0800
Message-ID: <41d066cd5e7a602c2e909acd83c43672f213795e.1796531907.git.tanggeliang@kylinos.cn>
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
mptcp_pending_eof() reports a pending EOF, using mptcp_check_fin_eof()
shared with mptcp_check_data_fin(): on fallback, the FIN is counted only
once tcp_fin() set SOCK_DONE on the first subflow, so a RST-induced
emulated DATA_FIN is not counted.

The RX path may leave the DATA_FIN for the worker to process. If the
receive queue is drained before the worker runs, the hint would advertise
the EOF byte while a non-blocking recvmsg() returns -EAGAIN. Treat a
pending EOF as a loop exit condition in mptcp_recvmsg(), like a FIN at
the queue tail, so the read returns the data or EOF without waiting for
mptcp_worker().

Keep the 'seq' parameter of mptcp_pending_eof(), although the callers
currently pass NULL, since it will be used in subsequent patches.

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
v10:
 - check mptcp_pending_eof() instead of rcv_data_fin in mptcp_recvmsg.

v9:
 - Process the pending DATA_FIN synchronously in mptcp_recvmsg()
 - Mention in the commit log why the 'seq' parameter of mptcp_pending_eof()
   is kept: it will be used in subsequent patches.
 - https://patchwork.kernel.org/project/mptcp/patch/30e3f1d6eabedf2cc62dbb742d48983187c90ffd.1796518897.git.tanggeliang@kylinos.cn/

v8:
 - https://patchwork.kernel.org/project/mptcp/patch/29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.cn/

v7:
 - https://patchwork.kernel.org/project/mptcp/patch/20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org/ 
---
 net/mptcp/protocol.c | 43 ++++++++++++++++++++++++++-----------------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..7527d1757260 100644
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
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = mptcp_data_avail(msk);
-
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
-
-		return (unsigned int)hint_val;
-	}
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
+	/* Like TCP, keep the hint non-zero when only EOF is left. */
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
-- 
2.55.0

