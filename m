Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796621858;
	b=IdM6mjXAJGQjZ/1EujNj/or8se08MmITY+gGIF1CN/T5O+ACg2JUfDcHXAH43Cq2xiDE
	 rM3Qx3k0GXhkL9lzPWxq1vGoLbvxRJcE+q+Oo9XqW9c2BBRz3fRhi4oGzIColWSPoxnYK
	 3JhAaG5+TJfwsNzv9Dqgtku3p2CcAEjEODilGZ9KAtoyjR2P1g+Kf2rz8tMZ0TQkDXTgW
	 ABdRyIXB5Ijlttk7XGD8o/ufyHlAauZ+lpvVg0BoD9lD5sy9eoqMkBxXGP/6yTrcvJkcY
	 fTnYKxeXM1D1YRp9bkLEwV2fTYn6DgciTz3/9RK9TyjWcd7wc42/oi5TIMaiHTj/bGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796621858;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SIbwOJVDZpRENpqiymdOfHyq01LPnuY+UjWY/C21nyI=;
	b=hmgIPs+YtIF+kEY3JGQLLPQrPQ1NPXKegznvSm1OCtbVb57OnDs3IMnMFF09MT/KXlLP
	 hiaQ042O27d/SypEE47QequsjRYhOZSEPpMOPTC8WUAvIBUPVRmMaKPmfa/XGuf2FD9Jf
	 9kQ9HoseouWe8osL9N4OV4DkbRqS5Nvkryatc9o1JsEa+cts3Ob27C/odQLFVCFLvj551
	 fInoZ5MlaJQ9CBsG8Fh5R4Ga6uWoHx2MV4gt13tncT97yNl/LaianwsMxApLBZ0k9NUTc
	 L1x9uzWKUnVs38fJPsM36W6Mn5lfRQqCa5aMbUvE9ZMB7fGRCcKsVxqugKLya4Vfzog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD48hdif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A30E7606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 05:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HD48hdif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73FBB1F0093B
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 05:37:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621858;
	bh=SIbwOJVDZpRENpqiymdOfHyq01LPnuY+UjWY/C21nyI=;
	h=From:To:Subject:Date;
	b=HD48hdifmximdEOKJE8YoR1/M/EUNNAqUZoeX7iVE+EqLaaACz9yhbIXaWgaYylZo
	 ZczmyEBHpVsxWnKALparZNdVppIwb7bzM2rV697U52M6rLWBB7eZvl+owAUgzZW3mz
	 gSv3b6nnzBtlVJLAo1cu0kFzJcHZTGzSkzLLhm5Lf2RX67oSpCnYbwofqvPe20EBjP
	 HlpO4PwkUVpBCUhENO5ocY97qbPehzI8bWxoDG+WfzytU4Spdfu3H2T0zqVenEYjkY
	 iqbjkkavBkl+8N1RFpY+AwsVCOTIaF+Ba1TFPyp+e27vAcu7lhlCyIhWZCh0JUoAVs
	 gNPEfCyWSbxQA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v11] mptcp: count the DATA_FIN in mptcp_inq_hint
Date: Mon,  7 Dec 2026 13:37:34 +0800
Message-ID: <95e997da6e0a914ce9c0d008bd1939fd8e66009d.1796621748.git.geliang@kernel.org>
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
the EOF byte while a non-blocking recvmsg() or splice() returns -EAGAIN.
Treat a pending EOF as an exit condition in mptcp_recvmsg() and
mptcp_splice_read(), like a FIN at the queue tail, so the read returns
the data or EOF without waiting for mptcp_worker().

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
v11:
 - also treat a pending EOF as an exit condition in mptcp_splice_read().

v10:
 - check mptcp_pending_eof() instead of rcv_data_fin in mptcp_recvmsg.
 - https://patchwork.kernel.org/project/mptcp/patch/41d066cd5e7a602c2e909acd83c43672f213795e.1796531907.git.tanggeliang@kylinos.cn/

v9:
 - Process the pending DATA_FIN synchronously in mptcp_recvmsg()
 - Mention in the commit log why the 'seq' parameter of mptcp_pending_eof()
   is kept: it will be used in subsequent patches.
 - https://patchwork.kernel.org/project/mptcp/patch/30e3f1d6eabedf2cc62dbb742d48983187c90ffd.1796518897.git.tanggeliang@kylinos.c    n/

v8:
 - https://patchwork.kernel.org/project/mptcp/patch/29b6798cd39edaab5dcd58f10148067edecb4f1e.1796509287.git.tanggeliang@kylinos.c    n/

v7:
 - https://patchwork.kernel.org/project/mptcp/patch/20261203-mptcp-fixes-for-siocinq-v7-6-e6d589de9cf8@kernel.org/
---
 net/mptcp/protocol.c | 46 +++++++++++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 18 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..fd714a5a5677 100644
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
@@ -5013,7 +5022,8 @@ static ssize_t mptcp_splice_read(struct socket *sock, loff_t *ppos,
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

