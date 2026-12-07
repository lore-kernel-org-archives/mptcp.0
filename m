Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629797;
	b=jDrMAW461UphKw9PRtrtUQIJ12rxNED6eeKyOM3uBewHejTOZsh5dYlPubNfyU6kt9DK
	 OrM/0VhuK2DPE1S6HuuS6H1jVyPxilAo9q1u9zfTzZ1Felq9gO80iLRyyd/9FZtDlGsuY
	 76lDiELT9STPJ/9eHDZq6GcDJThM+G9YXSk7vpgUS4VIHObT4mtnBOvNfrsjuftDY09vV
	 64XjTXL9R/F/txbxSUDu6zVx27G71yr9d9XMOF19wvmEdg607JmWo+xLXK9VabRtNs63s
	 EbPmuh1NJSUx8iKM+PBaCa10YhdZ7OI8x5wznpP/RIW0KSSZRqM+BAJ4h2hKCegow/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629797;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=O5KLRnnjQJ5H87BbzKkupVbihVAliXVHSRlMDY7r9Lw=;
	b=fQAK5iH74PvElYlY6+/BcNMJF58CC/wfJbiQ8FSqsY1a8ugLsplastgg+MM/mz4tZK6b
	 gduRpfdfv/LcX5UeSuOiFwx2QXXhr+zL8txPbt/vgMtvzDksleS5RgAyZPCJDz9hUeukj
	 4ONsNq/5GDPqrQVn0Rhq6EQ5Vv4YgSzs7KA9ZZgHjVy3x9JwG/t+FZjunTg9ljCo1oMJS
	 E4USJ9a/sNOZI4KQrQW/TB7nVtM7Zjhg2XgL7w6sQ2irTDsINuTA4KmxsGpyHAR/mp077
	 pLMUujQhW2SxcGQcyhhmCW5/Q4XNJSiDL4HUOdEIBnqUjUCq3CnYzECHW5Gh5DrZzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbqrzCQb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6590E606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbqrzCQb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8C11F00936
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629797;
	bh=O5KLRnnjQJ5H87BbzKkupVbihVAliXVHSRlMDY7r9Lw=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=mbqrzCQb9jqGemD6Cf9mFsRZkjoNgrMhmBpaxSpfSs50qhuHKPso8/NVdeqkIk9NP
	 UKnVVLeshfF2D1Pppe3l9hklnV5GTJungtcc0mJHTO5d+2X4/AjQgwVrQmoUpPu8h3
	 0Bbb4Q34XUTXoMglYr21NGpR6TlEQ/HzLWCcHGvoeh6EpmiYY0i1bSvi+5xNQVzhGd
	 b2HKd6E+uTQE8ZZSOqooPoaaljykcnBjPbcCt78kpNGQtQoLlYB2qazIp0kXSprnmr
	 EQKTsrmXMUErTXpXTSu1+CSH5NYci0IfLs9+mRfro0+6LcrlEtfgD2tP/pK+u4mtzd
	 7pJDBHFpaPWrA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v31 6/6] mptcp: sync mptcp skb cb layout with tcp one
Date: Mon,  7 Dec 2026 15:49:20 +0800
Message-ID: <bb1734d213e2a59ddaf5f80127c4ecd11905181e.1796629227.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796629227.git.geliang@kernel.org>
References: <cover.1796629227.git.geliang@kernel.org>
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

From: Paolo Abeni <pabeni@redhat.com>

The MPTCP protocol uses a significantly different CB layout WRT TCP, as it
includes different information and uses 64 bits for the sequence numbers.

The CB layout changes map_seq and end_seq from u64 to u32, adds a new
map_seq64 field to track the full 64-bit DSN, and aligns the existing flags
field with TCP's tcp_flags offset. Add a build time check to ensure the CB
layout matches TCP's layout for the three shared fields: map_seq, end_seq,
and flags.

The 32-bit sequence numbers are safe because the relative distances remain
small. For OFO queue skbs, sequence numbers are validated against
rcv_wnd_sent in mptcp_data_queue_ofo(), bounded by the TCP-scaled receive
window. For receive queue skbs, no window check is performed, but the
unsigned offset calculations in __mptcp_recvmsg_mskq() and mptcp_recv_skb()
are safe because copied_seq always falls inside or at the edge of the head
skb. This ensures that 32-bit arithmetic (comparisons and subtractions)
produces correct results even when 64-bit values cross the 2^32 boundary.

map_seq64 is computed as mptcp_subflow_get_mapped_dsn() in mptcp_init_skb()
minus offset, and map_seq is the lower 32 bits.

The receive path now uses 32-bit before()/after() helpers for most sequence
comparisons, while map_seq64 is used for window validation and coalescing
checks. __mptcp_try_coalesce() gains a map_seq64 contiguity check to ensure
skbs are truly adjacent in the 64-bit DSN space.

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
---
 net/mptcp/fastopen.c |  5 +++--
 net/mptcp/protocol.c | 53 +++++++++++++++++++++++++++-----------------
 net/mptcp/protocol.h | 10 +++++----
 3 files changed, 42 insertions(+), 26 deletions(-)

diff --git a/net/mptcp/fastopen.c b/net/mptcp/fastopen.c
index 1da1dd48daba..0179b097414d 100644
--- a/net/mptcp/fastopen.c
+++ b/net/mptcp/fastopen.c
@@ -46,7 +46,8 @@ void mptcp_fastopen_subflow_synack_set_params(struct mptcp_subflow_context *subf
 	has_rxtstamp = TCP_SKB_CB(skb)->has_rxtstamp;
 
 	/* Only the sequence delta is relevant */
-	MPTCP_SKB_CB(skb)->map_seq = -(u64)skb->len;
+	MPTCP_SKB_CB(skb)->map_seq64 = -(u64)skb->len;
+	MPTCP_SKB_CB(skb)->map_seq = MPTCP_SKB_CB(skb)->map_seq64;
 	MPTCP_SKB_CB(skb)->end_seq = 0;
 	MPTCP_SKB_CB(skb)->flags = 0;
 	MPTCP_SKB_CB(skb)->has_rxtstamp = has_rxtstamp;
@@ -56,7 +57,7 @@ void mptcp_fastopen_subflow_synack_set_params(struct mptcp_subflow_context *subf
 
 	msk = mptcp_sk(sk);
 	msk->rcvd_dummy_seq = true;
-	msk->copied_seq = (u32)MPTCP_SKB_CB(skb)->map_seq;
+	msk->copied_seq = MPTCP_SKB_CB(skb)->map_seq;
 	mptcp_borrow_fwdmem(sk, skb);
 	skb_set_owner_r(skb, sk);
 	__skb_queue_tail(&sk->sk_receive_queue, skb);
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 3df7f2223111..7d7418c852c7 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -167,13 +167,13 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 {
 	int limit = READ_ONCE(sk->sk_rcvbuf);
 
-	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_seq(to) ||
+	if (MPTCP_SKB_CB(from)->map_seq64 != mptcp_end_seq(to) ||
 	    (MPTCP_SKB_CB(from)->flags & MPTCP_SKB_CB_F_OFFSET) ||
 	    ((to->len + from->len) > (limit >> 3)) ||
 	    !skb_try_coalesce(to, from, fragstolen, delta))
 		return false;
 
-	pr_debug("colesced seq %llx into %llx new len %d new end seq %llx\n",
+	pr_debug("coalesced seq %x into %x new len %d new end seq %x\n",
 		 MPTCP_SKB_CB(from)->map_seq, MPTCP_SKB_CB(to)->map_seq,
 		 to->len, MPTCP_SKB_CB(from)->end_seq);
 	MPTCP_SKB_CB(to)->end_seq += from->len;
@@ -431,10 +431,11 @@ static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,
 
 	/* the skb map_seq accounts for the skb offset:
 	 * mptcp_subflow_get_mapped_dsn() is based on the current tp->copied_seq
-	 * value
+	 * value; note that end seq number is only available in 32bits format.
 	 */
-	MPTCP_SKB_CB(skb)->map_seq = mptcp_subflow_get_mapped_dsn(subflow) -
-				     offset;
+	MPTCP_SKB_CB(skb)->map_seq64 = mptcp_subflow_get_mapped_dsn(subflow) -
+				       offset;
+	MPTCP_SKB_CB(skb)->map_seq = (u32)MPTCP_SKB_CB(skb)->map_seq64;
 	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + copy_len;
 	MPTCP_SKB_CB(skb)->flags = offset ? MPTCP_SKB_CB_F_OFFSET : 0;
 	MPTCP_SKB_CB(skb)->has_rxtstamp = has_rxtstamp;
@@ -459,7 +460,8 @@ void __mptcp_sync_rcv_sequence(struct sock *sk)
 	if (!skb)
 		return;
 
-	MPTCP_SKB_CB(skb)->map_seq = msk->tfo_iasn - skb->len;
+	MPTCP_SKB_CB(skb)->map_seq64 = msk->tfo_iasn - skb->len;
+	MPTCP_SKB_CB(skb)->map_seq = (u32)MPTCP_SKB_CB(skb)->map_seq64;
 	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + skb->len;
 }
 
@@ -482,7 +484,7 @@ static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *skb)
 
 static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 {
-	u64 copy_len = MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq;
+	u32 copy_len = MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq;
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	u64 dsn = mptcp_map_seq(skb);
 	struct sk_buff *tail;
@@ -927,15 +929,16 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 {
 	struct sock *sk = (struct sock *)msk;
 	struct sk_buff *skb, *tail;
+	u64 ack_seq, end_seq;
 	bool moved = false;
 	struct rb_node *p;
-	u64 end_seq;
 
 	p = rb_first(&msk->out_of_order_queue);
 	pr_debug("msk=%p empty=%d\n", msk, RB_EMPTY_ROOT(&msk->out_of_order_queue));
 	while (p) {
+		ack_seq = msk->ack_seq;
 		skb = rb_to_skb(p);
-		if (after64(mptcp_map_seq(skb), msk->ack_seq))
+		if (after64(mptcp_map_seq(skb), ack_seq))
 			break;
 
 		p = rb_next(p);
@@ -948,7 +951,7 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 		}
 
 		end_seq = mptcp_end_seq(skb);
-		if (unlikely(!after64(end_seq, msk->ack_seq))) {
+		if (unlikely(!after64(end_seq, ack_seq))) {
 			mptcp_drop(sk, skb);
 			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DUPDATA);
 			continue;
@@ -956,14 +959,12 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 
 		tail = skb_peek_tail(&sk->sk_receive_queue);
 		if (!tail || !mptcp_try_coalesce(sk, tail, skb)) {
-			int delta = msk->ack_seq - MPTCP_SKB_CB(skb)->map_seq;
-
-			pr_debug("uncoalesced seq=%llx ack seq=%llx delta=%d\n",
-				 MPTCP_SKB_CB(skb)->map_seq, msk->ack_seq,
-				 delta);
+			pr_debug("uncoalesced seq=%llx ack seq=%llx delta=%llu\n",
+				 MPTCP_SKB_CB(skb)->map_seq64, ack_seq,
+				 ack_seq - MPTCP_SKB_CB(skb)->map_seq64);
 			__skb_queue_tail(&sk->sk_receive_queue, skb);
 		}
-		msk->bytes_received += end_seq - msk->ack_seq;
+		msk->bytes_received += end_seq - ack_seq;
 		WRITE_ONCE(msk->ack_seq, end_seq);
 		moved = true;
 	}
@@ -2334,7 +2335,7 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 		u32 count;
 		int err;
 
-		if (unlikely(before(*seq, (u32)MPTCP_SKB_CB(skb)->map_seq))) {
+		if (unlikely(before(*seq, MPTCP_SKB_CB(skb)->map_seq))) {
 			if (!(flags & MSG_PEEK)) {
 				*seq = (u32)mptcp_end_seq(skb);
 				msk->bytes_consumed += MPTCP_SKB_CB(skb)->end_seq -
@@ -2346,7 +2347,7 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 			continue;
 		}
 
-		offset = *seq - (u32)MPTCP_SKB_CB(skb)->map_seq;
+		offset = *seq - MPTCP_SKB_CB(skb)->map_seq;
 		data_len = skb->len - offset;
 
 		if (offset >= skb->len) {
@@ -4967,7 +4968,7 @@ static struct sk_buff *mptcp_recv_skb(struct sock *sk, u32 *off)
 
 	while ((skb = skb_peek(&sk->sk_receive_queue)) != NULL) {
 		if (unlikely(before(msk->copied_seq,
-				    (u32)MPTCP_SKB_CB(skb)->map_seq))) {
+				    MPTCP_SKB_CB(skb)->map_seq))) {
 			msk->copied_seq = (u32)mptcp_end_seq(skb);
 			msk->bytes_consumed += MPTCP_SKB_CB(skb)->end_seq -
 					       MPTCP_SKB_CB(skb)->map_seq;
@@ -4975,7 +4976,7 @@ static struct sk_buff *mptcp_recv_skb(struct sock *sk, u32 *off)
 			continue;
 		}
 
-		offset = msk->copied_seq - (u32)MPTCP_SKB_CB(skb)->map_seq;
+		offset = msk->copied_seq - MPTCP_SKB_CB(skb)->map_seq;
 		if (offset < skb->len) {
 			*off = offset;
 			return skb;
@@ -5233,11 +5234,23 @@ static int mptcp_napi_poll(struct napi_struct *napi, int budget)
 	return work_done;
 }
 
+#define CHK_CB_FIELD(mptcp_field, tcp_field)	\
+	({					\
+		BUILD_BUG_ON(offsetof(struct mptcp_skb_cb, mptcp_field) !=    \
+			     offsetof(struct tcp_skb_cb, tcp_field));	      \
+		BUILD_BUG_ON(offsetofend(struct mptcp_skb_cb, mptcp_field) != \
+			     offsetofend(struct tcp_skb_cb, tcp_field));      \
+	})
+
 void __init mptcp_proto_init(void)
 {
 	struct mptcp_delegated_action *delegated;
 	int cpu;
 
+	CHK_CB_FIELD(map_seq, seq);
+	CHK_CB_FIELD(end_seq, end_seq);
+	CHK_CB_FIELD(flags, tcp_flags);
+
 	mptcp_prot.h.hashinfo = tcp_prot.h.hashinfo;
 
 	if (percpu_counter_init(&mptcp_sockets_allocated, 0, GFP_KERNEL))
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index a32f30ced8ae..7fc3574e83f5 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -133,10 +133,12 @@
 #define MPTCP_SKB_CB_F_OFFSET	(TCPHDR_FLAGS_MASK + 1)
 
 struct mptcp_skb_cb {
-	u64 map_seq;
-	u64 end_seq;
+	u32 map_seq;
+	u32 end_seq;
+	u32 unused;
 	u16 flags;
 	u8  has_rxtstamp;
+	u64 map_seq64;
 };
 
 #define MPTCP_SKB_CB(__skb)	((struct mptcp_skb_cb *)&((__skb)->cb[0]))
@@ -1421,13 +1423,13 @@ static inline bool subflow_simultaneous_connect(struct sock *sk)
 
 static inline u64 mptcp_map_seq(const struct sk_buff *skb)
 {
-	return MPTCP_SKB_CB(skb)->map_seq + skb->len -
+	return MPTCP_SKB_CB(skb)->map_seq64 + skb->len -
 	       (MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq);
 }
 
 static inline u64 mptcp_end_seq(const struct sk_buff *skb)
 {
-	return MPTCP_SKB_CB(skb)->map_seq + skb->len;
+	return MPTCP_SKB_CB(skb)->map_seq64 + skb->len;
 }
 
 #ifdef CONFIG_SYN_COOKIES
-- 
2.55.0

