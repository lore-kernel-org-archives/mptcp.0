Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796008979;
	b=KIKOHWuhUx9RJaoQTU2tmku/mJeihKohTuOhrVQ4r3Z7sf4TxHbtkLlyL+eVGJu64AFT
	 iyhjFOo5pEnqPAkMu7beysl7xCT6hLMxShQg558wQLuc7MFOYxGH9dKGMimsrRN1XLK46
	 lrDRxkQRRkSPGFPaxu7aJWC4aezkM6TlHphJHT2GF+9mCQTdn5FljGc4J8ybpuSL3FfZY
	 e3+BWZKO7mq4hh9gOPBeyufGvy8ot8v3Es7FeP2U/SDHzJiT6QoJZv/b0rzqdhIkimXV0
	 SQNGCvtbd5kUtozGVlfLmfo9EV4v78PNsrQKLScUTHo10yPBXN6YrCD6qvXkpOSTNxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796008979;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KDv/BAbcVeCD5zMEi4OsF73DGbx5Ww1k8ybPDace8lM=;
	b=GCxF1xBywb2mCO4u5/J7H/N/JNthobU86/JXTLCNtK2ZBNDnNXBgeVLmUrD5eFe87jR5
	 wSzuhvPp58mSt4Zo/QvtnLlDcn2ZCnqFybC6mrSnUQXm/osHz+ytn6xQ5jizcsUsXMBBM
	 1Db2DghLBhhVzeAOsP4ALyr64rCK0qInJ8uiUtc2XpeX5WxKYduj09pcnzQIWi95gdSMu
	 mEOgivhISQTlBWs9dhE3wwHQ/NibI92/zODvnXOWztGakayQcD7F5D35ZDqclsbZJ7bgU
	 dEG5xH7hUtNuny+lL442Tb0ICFPiGsPvknMWJoM7xSA77JfnToSRZKzz+7aO5KPFzbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5REmM09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99365606A31C
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5REmM09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 657041F000C1
	for <mptcp@lists.linux.dev>; Mon, 30 Nov 2026 03:22:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796008979;
	bh=KDv/BAbcVeCD5zMEi4OsF73DGbx5Ww1k8ybPDace8lM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=n5REmM09EQBPUPRY+4WcouVSZiUvjwj+E3p+845H71am+j5Kxh4AEkkbExSMHF6hA
	 XC734Pz+dNXZZLnWCAGqTFHWyXhOXskwnk2UCu0DbgTu2i5kdEYX3nLKUhLYqxRCWm
	 Sil7NQiOE5wXov5KXvy56CVc3kw0yeypxhn5nX3GpU+7diqS6rm4bXHYTXzmJMYBQP
	 Bk83b8Ewn+wkkNngxW0n9c2AIYy5HdgIF8zDdAN9/AN+/C/c+E1AqzdytxVBAD3fuT
	 0rfjb/B+jnbwQNOOMMig+pUREEjrXPYIGuZ52Cl+rYa96FPScFfVK6QIAq7wmGBrd+
	 En7oWnDlXtbRw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v5 3/4] mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
Date: Mon, 30 Nov 2026 11:22:48 +0800
Message-ID: <e634a57a36faf9cb99c58b72f7ce488145b8cdd9.1796008859.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796008859.git.tanggeliang@kylinos.cn>
References: <cover.1796008859.git.tanggeliang@kylinos.cn>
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

Fix mptcp_inq_hint() to compute available bytes using mptcp_data_avail()
(bytes_received - bytes_consumed) instead of ack_seq minus the head skb's
map_seq.

On passive TFO connections, the TFO skb has map_seq set to -skb->len.
Without the removed __mptcp_fastopen_gen_msk_ackseq() to adjust the TFO
skb's map_seq, mptcp_inq_hint() computes "ack_seq - map_seq = iasn + len",
almost always >= INT_MAX, causing SIOCINQ/FIONREAD and TCP_CM_INQ to
report INT_MAX. This also breaks receive buffer autotuning, as
mptcp_rcv_space_adjust() uses mptcp_inq_hint() to measure consumed data.

Using mptcp_data_avail() avoids this by tracking bytes directly. Introduce
a mptcp_data_fin() helper to check if ack_seq has reached rcv_data_fin_seq.
The FIN byte (+1) is added when SOCK_DONE is set, or when not in fallback
and rcv_data_fin is set with ack_seq caught up. The fallback rcv_data_fin
path is excluded because subflow_sched_work_if_closed() sets it after any
subflow close (including RST), which would count a spurious FIN byte.
Also reset rcv_data_fin_seq to 0 in mptcp_disconnect().

Fixes: f03afb3aeb9d ("mptcp: drop __mptcp_fastopen_gen_msk_ackseq()")
Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 49 +++++++++++++++++++++++---------------------
 1 file changed, 26 insertions(+), 23 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a1a8fb71f21d..ea71a429a42b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -565,6 +565,21 @@ static void mptcp_check_data_fin_ack(struct sock *sk)
 	}
 }
 
+static bool mptcp_data_fin(const struct mptcp_sock *msk, u64 *seq)
+{
+	u64 rcv_data_fin_seq;
+
+	smp_rmb(); /* pair with smp_wmb() in mptcp_update_rcv_data_fin() */
+	rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
+	if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {
+		if (seq)
+			*seq = rcv_data_fin_seq;
+
+		return true;
+	}
+	return false;
+}
+
 /* can be called with no lock acquired */
 static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 {
@@ -573,16 +588,7 @@ static bool mptcp_pending_data_fin(struct sock *sk, u64 *seq)
 	if (READ_ONCE(msk->rcv_data_fin) &&
 	    ((1 << inet_sk_state_load(sk)) &
 	     (TCPF_ESTABLISHED | TCPF_FIN_WAIT1 | TCPF_FIN_WAIT2))) {
-		u64 rcv_data_fin_seq;
-
-		smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
-		rcv_data_fin_seq = READ_ONCE(msk->rcv_data_fin_seq);
-		if (READ_ONCE(msk->ack_seq) == rcv_data_fin_seq) {
-			if (seq)
-				*seq = rcv_data_fin_seq;
-
-			return true;
-		}
+		return mptcp_data_fin(msk, seq);
 	}
 
 	return false;
@@ -2639,22 +2645,18 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = READ_ONCE(msk->ack_seq) - MPTCP_SKB_CB(skb)->map_seq;
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (!__mptcp_check_fallback(msk) &&
+	     READ_ONCE(msk->rcv_data_fin) &&
+	     mptcp_data_fin(msk, NULL)))
+		hint_val += 1;
 
-		return (unsigned int)hint_val;
-	}
-
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
-
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
@@ -4075,6 +4077,7 @@ static int mptcp_disconnect(struct sock *sk, int flags)
 	WRITE_ONCE(msk->can_ack, false);
 	WRITE_ONCE(msk->fully_established, false);
 	WRITE_ONCE(msk->rcv_data_fin, false);
+	WRITE_ONCE(msk->rcv_data_fin_seq, 0);
 	WRITE_ONCE(msk->snd_data_fin_enable, false);
 	WRITE_ONCE(msk->rcv_fastclose, false);
 	WRITE_ONCE(msk->use_64bit_ack, false);
-- 
2.55.0

