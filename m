Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629793;
	b=hAWy/T/eg5Ush2ZwMITgaX6aqX6+utu3z3uDQykH0Yb5nz8NpOWYPrw/1M+uR+6gVD3o
	 FJJOMInQqQiFZ14pQ1xmvzFqR8CC+hsxkEL/mxhpEJ3MZULjXl18TRzZ2gvW8uimeBMju
	 YAo4aGhdpqCkpYI/8C/CoWwESXiZ6bMQ8du6hgAYCuF3yBTIRsB8Q4eWtHv7vIEHowHA+
	 t25dHodZggO5KconzuRNd0i1IbOKgVEbQGIVB0/3HiXl6s3q5M7iuT0hJqnlGcVhrBNhd
	 GkNyhYvUAAQg6FgwhaQSI32bkLGlnb0Vb9n1GMf3vy40IeWiyVG0J0EnDOz6dNUfdkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629793;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ZfBqbyHuaezGNEvfS42qoUh6b+nXhBot6OLvNY1KpA8=;
	b=fT5yXLmqdGXmuX/ZG95kL/uPnpnQ6ZbiK82j6LdeP064XYXhh17V0jRiH89qWHxT/6DL
	 Ua1eXWSI5ZJu2g6hncFQsD8svHeDsFNYVnQ1N7Gizf96Gr4KyOlCJxxhv44lN4dXJCYnI
	 lA8FkOkiREsHLLOAFnGt7HpmijYxpo3Nf3ssSngGwzbM3DgGxyr1gxTkisfegNmtxMKtt
	 U6DTir3FXsk/ApKD+oWEUAlEKysoraBskd1veKpyeDYW4VXLdM0aDPpwQPoHWL+SANt90
	 mCRR5F/vJtRo4JpmouMXV9Orp+IX2gz0v+HQQAqdqZlmgx5CsEQtshnMcmndyYgmWQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmwvhZiV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B9F7606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SmwvhZiV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17E6E1F00A07
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629792;
	bh=ZfBqbyHuaezGNEvfS42qoUh6b+nXhBot6OLvNY1KpA8=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=SmwvhZiVxbZaKKQxjzbDx6QrVFfW0RWUZnI/8SzsL8QOvW4dzyjT50bJv+AyA8pYV
	 J2vnr5MY9C4UlvVZ93lokWjwph1r1WNoZ1QrPQcRwtl/1G3WC8lqjE0xv7UATXUQcK
	 S3bU08eFoFhOABwsYn3YkTrXATSxky+7mhup95ixLoolGaif1SFrkfuzCDBsdP+DTK
	 qUeUmEWiVxHLEXL3q8jAt2SZBdGjzzfVBTtdQyFbenGkuvjA0/Kr0rEWEebceMrNeU
	 L6vevufy9Qc2mn1qcBQkn63r+M2X+a1UOWyeF/lx8voiQ0M+HD7b/y6hh4HZESpttV
	 kdbS78FO5elgQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v31 5/6] mptcp: remove CB offset field
Date: Mon,  7 Dec 2026 15:49:19 +0800
Message-ID: <810ef999db31a8d6bc817b120268f3ad964cbc79.1796629227.git.geliang@kernel.org>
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

Instead, use a new msk-level field to track the bytes already consumed
inside each skb, carrying the amount of bytes already copied to
user-space, alike what TCP is already doing.

The newly introduced 'copied_seq' field is accessed under the msk socket
ownership in process context, and under the msk data spinlock in BH
context only while the socket is not owned by user-space; updates
happening while the socket is owned are deferred to the msk release CB
via MPTCP_SYNC_SEQ. This covers the synchronization with IASN at remote
key reception time and preserves any partial progress (copy) made on the
TFO packet.

Note that the explicit synchronization in __mptcp_move_skb() is needed to
ensure that the TFO skb in the receive queue got its map_seq synched
before the next skb lands into the receive queue when spooling the backlog
at mptcp_release_cb() time, as the release CB synchronization will happen
later.

Prior to this patch, the TFO skb dummy mapping was always ignored, now it
affects the 'copied_seq' initial update: be sure to extend the sign
correctly of such mapping initialization time.

The end_seq field changes meaning: it now stores map_seq + copy_len
(where copy_len = skb->len - offset) rather than the end DSN. Helper
functions mptcp_dsn() and mptcp_end_dsn() are updated to compute the
actual DSN and end DSN from map_seq, end_seq and skb length.

The out-of-window check in mptcp_data_queue_ofo() is extended with the
unsigned distance comparison 'end_seq - ack_seq > max_seq - ack_seq',
which also catches DSNs ahead of the window edge by more than 2^63 that
the signed after64() comparison alone would miss. after64() is kept as
well, since it still covers the transient case where ack_seq overtakes
rcv_wnd_sent and the unsigned comparison becomes vacuous. The
MPTCP_MIB_NODSSWINDOW accounting is preserved.

Overall this simplifies a bit the __mptcp_recvmsg_mskq() and the
__mptcp_move_skb() code and will also make possible the next patch.

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
---
 net/mptcp/fastopen.c |   5 +-
 net/mptcp/protocol.c | 141 ++++++++++++++++++++++++++++++-------------
 net/mptcp/protocol.h |  10 ++-
 net/mptcp/subflow.c  |   6 +-
 4 files changed, 113 insertions(+), 49 deletions(-)

diff --git a/net/mptcp/fastopen.c b/net/mptcp/fastopen.c
index e18b31028e7e..1da1dd48daba 100644
--- a/net/mptcp/fastopen.c
+++ b/net/mptcp/fastopen.c
@@ -46,9 +46,9 @@ void mptcp_fastopen_subflow_synack_set_params(struct mptcp_subflow_context *subf
 	has_rxtstamp = TCP_SKB_CB(skb)->has_rxtstamp;
 
 	/* Only the sequence delta is relevant */
-	MPTCP_SKB_CB(skb)->map_seq = -skb->len;
+	MPTCP_SKB_CB(skb)->map_seq = -(u64)skb->len;
 	MPTCP_SKB_CB(skb)->end_seq = 0;
-	MPTCP_SKB_CB(skb)->offset = 0;
+	MPTCP_SKB_CB(skb)->flags = 0;
 	MPTCP_SKB_CB(skb)->has_rxtstamp = has_rxtstamp;
 
 	mptcp_data_lock(sk);
@@ -56,6 +56,7 @@ void mptcp_fastopen_subflow_synack_set_params(struct mptcp_subflow_context *subf
 
 	msk = mptcp_sk(sk);
 	msk->rcvd_dummy_seq = true;
+	msk->copied_seq = (u32)MPTCP_SKB_CB(skb)->map_seq;
 	mptcp_borrow_fwdmem(sk, skb);
 	skb_set_owner_r(skb, sk);
 	__skb_queue_tail(&sk->sk_receive_queue, skb);
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index feeddc7fdd4c..3df7f2223111 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -168,7 +168,7 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 	int limit = READ_ONCE(sk->sk_rcvbuf);
 
 	if (MPTCP_SKB_CB(from)->map_seq != mptcp_end_seq(to) ||
-	    MPTCP_SKB_CB(from)->offset ||
+	    (MPTCP_SKB_CB(from)->flags & MPTCP_SKB_CB_F_OFFSET) ||
 	    ((to->len + from->len) > (limit >> 3)) ||
 	    !skb_try_coalesce(to, from, fragstolen, delta))
 		return false;
@@ -176,7 +176,7 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 	pr_debug("colesced seq %llx into %llx new len %d new end seq %llx\n",
 		 MPTCP_SKB_CB(from)->map_seq, MPTCP_SKB_CB(to)->map_seq,
 		 to->len, MPTCP_SKB_CB(from)->end_seq);
-	MPTCP_SKB_CB(to)->end_seq = MPTCP_SKB_CB(from)->end_seq;
+	MPTCP_SKB_CB(to)->end_seq += from->len;
 	return true;
 }
 
@@ -306,14 +306,17 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)
 	struct rb_node **p, *parent;
 	u64 seq, end_seq, max_seq;
 	struct sk_buff *skb1;
+	u64 ack_seq;
 
 	seq = mptcp_map_seq(skb);
 	end_seq = mptcp_end_seq(skb);
 	max_seq = atomic64_read(&msk->rcv_wnd_sent);
+	ack_seq = READ_ONCE(msk->ack_seq);
 
 	pr_debug("msk=%p seq=%llx limit=%llx empty=%d\n", msk, seq, max_seq,
 		 RB_EMPTY_ROOT(&msk->out_of_order_queue));
-	if (after64(end_seq, max_seq)) {
+	if (!after64(max_seq, ack_seq) ||
+	    end_seq - ack_seq > max_seq - ack_seq) {
 		/* out of window */
 		mptcp_drop(sk, skb);
 		pr_debug("oow by %lld, rcv_wnd_sent %llu\n",
@@ -430,9 +433,10 @@ static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,
 	 * mptcp_subflow_get_mapped_dsn() is based on the current tp->copied_seq
 	 * value
 	 */
-	MPTCP_SKB_CB(skb)->map_seq = mptcp_subflow_get_mapped_dsn(subflow);
+	MPTCP_SKB_CB(skb)->map_seq = mptcp_subflow_get_mapped_dsn(subflow) -
+				     offset;
 	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + copy_len;
-	MPTCP_SKB_CB(skb)->offset = offset;
+	MPTCP_SKB_CB(skb)->flags = offset ? MPTCP_SKB_CB_F_OFFSET : 0;
 	MPTCP_SKB_CB(skb)->has_rxtstamp = has_rxtstamp;
 
 	__skb_unlink(skb, &ssk->sk_receive_queue);
@@ -455,9 +459,25 @@ void __mptcp_sync_rcv_sequence(struct sock *sk)
 	if (!skb)
 		return;
 
-	MPTCP_SKB_CB(skb)->map_seq = msk->tfo_iasn - skb->len +
-				     MPTCP_SKB_CB(skb)->offset;
-	MPTCP_SKB_CB(skb)->end_seq = msk->tfo_iasn;
+	MPTCP_SKB_CB(skb)->map_seq = msk->tfo_iasn - skb->len;
+	MPTCP_SKB_CB(skb)->end_seq = MPTCP_SKB_CB(skb)->map_seq + skb->len;
+}
+
+static bool mptcp_post_data_fin(struct sock *sk, const struct sk_buff *skb)
+{
+	const struct mptcp_sock *msk = mptcp_sk(sk);
+
+	/* A consumed DATA_FIN ends the byte stream. */
+	if ((READ_ONCE(sk->sk_shutdown) & RCV_SHUTDOWN) &&
+	    ((1 << inet_sk_state_load(sk)) &
+	     (TCPF_CLOSE_WAIT | TCPF_LAST_ACK | TCPF_CLOSING | TCPF_CLOSE)))
+		return true;
+	if (!READ_ONCE(msk->rcv_data_fin))
+		return false;
+
+	smp_rmb(); /* pair with smp_wmb in mptcp_update_rcv_data_fin */
+	/* Keep ack_seq from advancing past a pending DATA_FIN. */
+	return after64(mptcp_end_seq(skb), READ_ONCE(msk->rcv_data_fin_seq));
 }
 
 static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
@@ -475,6 +495,11 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 	if (unlikely(msk->rcvd_dummy_seq))
 		__mptcp_sync_rcv_sequence(sk);
 
+	if (unlikely(mptcp_post_data_fin(sk, skb))) {
+		mptcp_drop(sk, skb);
+		return false;
+	}
+
 	if (dsn == msk->ack_seq) {
 		/* in sequence */
 insert:
@@ -500,11 +525,9 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 
 	/* Partial packet */
 	if (after64(mptcp_end_seq(skb), msk->ack_seq)) {
-		copy_len = mptcp_end_seq(skb) - msk->ack_seq;
-		MPTCP_SKB_CB(skb)->offset += msk->ack_seq -
-					     MPTCP_SKB_CB(skb)->map_seq;
-		MPTCP_SKB_CB(skb)->map_seq += msk->ack_seq -
-					      MPTCP_SKB_CB(skb)->map_seq;
+		copy_len = (u32)mptcp_end_seq(skb) -
+			   (after(msk->copied_seq, (u32)msk->ack_seq) ?
+			    msk->copied_seq : (u32)msk->ack_seq);
 		goto insert;
 	}
 
@@ -918,6 +941,12 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 		p = rb_next(p);
 		rb_erase(&skb->rbnode, &msk->out_of_order_queue);
 
+		/* The DATA_FIN may have arrived after this skb was queued. */
+		if (unlikely(mptcp_post_data_fin(sk, skb))) {
+			mptcp_drop(sk, skb);
+			continue;
+		}
+
 		end_seq = mptcp_end_seq(skb);
 		if (unlikely(!after64(end_seq, msk->ack_seq))) {
 			mptcp_drop(sk, skb);
@@ -929,12 +958,9 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 		if (!tail || !mptcp_try_coalesce(sk, tail, skb)) {
 			int delta = msk->ack_seq - MPTCP_SKB_CB(skb)->map_seq;
 
-			/* skip overlapping data, if any */
 			pr_debug("uncoalesced seq=%llx ack seq=%llx delta=%d\n",
 				 MPTCP_SKB_CB(skb)->map_seq, msk->ack_seq,
 				 delta);
-			MPTCP_SKB_CB(skb)->offset += delta;
-			MPTCP_SKB_CB(skb)->map_seq += delta;
 			__skb_queue_tail(&sk->sk_receive_queue, skb);
 		}
 		msk->bytes_received += end_seq - msk->ack_seq;
@@ -2294,33 +2320,41 @@ static void mptcp_eat_recv_skb(struct sock *sk, struct sk_buff *skb)
 }
 
 static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
-				size_t len, int flags, int copied_total,
+				size_t len, int flags, u32 *seq,
 				struct scm_timestamping_internal *tss,
 				int *cmsg_flags, struct sk_buff **last)
 {
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct sk_buff *skb, *tmp;
-	int total_data_len = 0;
 	int copied = 0;
 
 	skb_queue_walk_safe(&sk->sk_receive_queue, skb, tmp) {
-		u32 delta, offset = MPTCP_SKB_CB(skb)->offset;
-		u32 data_len = skb->len - offset;
+		u32 data_len;
+		u32 offset;
 		u32 count;
 		int err;
 
-		if (flags & MSG_PEEK) {
-			/* skip already peeked skbs */
-			if (total_data_len + data_len <= copied_total) {
-				total_data_len += data_len;
+		if (unlikely(before(*seq, (u32)MPTCP_SKB_CB(skb)->map_seq))) {
+			if (!(flags & MSG_PEEK)) {
+				*seq = (u32)mptcp_end_seq(skb);
+				msk->bytes_consumed += MPTCP_SKB_CB(skb)->end_seq -
+						       MPTCP_SKB_CB(skb)->map_seq;
+				mptcp_eat_recv_skb(sk, skb);
+			} else {
 				*last = skb;
-				continue;
 			}
+			continue;
+		}
 
-			/* skip the already peeked data in the current skb */
-			delta = copied_total - total_data_len;
-			offset += delta;
-			data_len -= delta;
+		offset = *seq - (u32)MPTCP_SKB_CB(skb)->map_seq;
+		data_len = skb->len - offset;
+
+		if (offset >= skb->len) {
+			if (!(flags & MSG_PEEK))
+				mptcp_eat_recv_skb(sk, skb);
+			else
+				*last = skb;
+			continue;
 		}
 
 		count = min_t(size_t, len - copied, data_len);
@@ -2340,14 +2374,12 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 		}
 
 		copied += count;
+		*seq += count;
 
 		if (!(flags & MSG_PEEK)) {
 			msk->bytes_consumed += count;
-			if (count < data_len) {
-				MPTCP_SKB_CB(skb)->offset += count;
-				MPTCP_SKB_CB(skb)->map_seq += count;
+			if (count < data_len)
 				break;
-			}
 
 			mptcp_eat_recv_skb(sk, skb);
 		} else {
@@ -2487,8 +2519,10 @@ static bool mptcp_move_skbs(struct sock *sk)
 
 	mptcp_data_lock(sk);
 	while (1) {
-		if (__test_and_clear_bit(MPTCP_SYNC_SEQ, &msk->cb_flags))
+		if (__test_and_clear_bit(MPTCP_SYNC_SEQ, &msk->cb_flags)) {
+			msk->copied_seq += (u32)msk->tfo_iasn;
 			__mptcp_sync_rcv_sequence(sk);
+		}
 
 		if (!mptcp_can_spool_backlog(sk, &skbs))
 			break;
@@ -2528,6 +2562,7 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 	struct mptcp_sock *msk = mptcp_sk(sk);
 	struct scm_timestamping_internal tss;
 	int copied = 0, cmsg_flags = 0;
+	u32 peek_seq, *seq;
 	int target;
 	long timeo;
 
@@ -2546,6 +2581,11 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 
 	len = min_t(size_t, len, INT_MAX);
 	target = sock_rcvlowat(sk, flags & MSG_WAITALL, len);
+	seq = &msk->copied_seq;
+	if (flags & MSG_PEEK) {
+		peek_seq = msk->copied_seq;
+		seq = &peek_seq;
+	}
 
 	if (unlikely(msk->recvmsg_inq))
 		cmsg_flags = MPTCP_CMSG_INQ;
@@ -2555,7 +2595,7 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 		int err, bytes_read;
 
 		bytes_read = __mptcp_recvmsg_mskq(sk, msg, len - copied, flags,
-						  copied, &tss, &cmsg_flags,
+						  seq, &tss, &cmsg_flags,
 						  &last);
 		if (unlikely(bytes_read < 0)) {
 			if (!copied)
@@ -2565,8 +2605,11 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 
 		copied += bytes_read;
 
-		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk))
+		if (!list_empty(&msk->backlog_list) && mptcp_move_skbs(sk)) {
+			if (flags & MSG_PEEK)
+				peek_seq = msk->copied_seq + copied;
 			continue;
+		}
 
 		/* A pending EOF acts like a FIN at the queue tail. */
 		if (mptcp_pending_eof(sk, NULL))
@@ -2616,6 +2659,10 @@ static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
 			copied = copied ? : err;
 			goto out_err;
 		}
+
+		/* Recompute peek offset after eventual seq resync. */
+		if (flags & MSG_PEEK)
+			peek_seq = msk->copied_seq + copied;
 	}
 
 	mptcp_cleanup_rbuf(msk, copied);
@@ -3951,6 +3998,7 @@ static int mptcp_disconnect(struct sock *sk, int flags)
 	mptcp_pm_data_reset(msk);
 	mptcp_ca_reset(sk);
 	msk->bytes_consumed = 0;
+	msk->copied_seq = 0;
 	msk->bytes_acked = 0;
 	msk->bytes_received = 0;
 	msk->bytes_sent = 0;
@@ -4166,8 +4214,10 @@ static void mptcp_release_cb(struct sock *sk)
 		struct list_head join_list, skbs;
 		bool spool_bl;
 
-		if (__test_and_clear_bit(MPTCP_SYNC_SEQ, &msk->cb_flags))
+		if (__test_and_clear_bit(MPTCP_SYNC_SEQ, &msk->cb_flags)) {
+			msk->copied_seq += (u32)msk->tfo_iasn;
 			__mptcp_sync_rcv_sequence(sk);
+		}
 
 		spool_bl = mptcp_can_spool_backlog(sk, &skbs);
 		if (!flags && !spool_bl)
@@ -4916,7 +4966,16 @@ static struct sk_buff *mptcp_recv_skb(struct sock *sk, u32 *off)
 		mptcp_move_skbs(sk);
 
 	while ((skb = skb_peek(&sk->sk_receive_queue)) != NULL) {
-		offset = MPTCP_SKB_CB(skb)->offset;
+		if (unlikely(before(msk->copied_seq,
+				    (u32)MPTCP_SKB_CB(skb)->map_seq))) {
+			msk->copied_seq = (u32)mptcp_end_seq(skb);
+			msk->bytes_consumed += MPTCP_SKB_CB(skb)->end_seq -
+					       MPTCP_SKB_CB(skb)->map_seq;
+			mptcp_eat_recv_skb(sk, skb);
+			continue;
+		}
+
+		offset = msk->copied_seq - (u32)MPTCP_SKB_CB(skb)->map_seq;
 		if (offset < skb->len) {
 			*off = offset;
 			return skb;
@@ -4958,11 +5017,9 @@ static int __mptcp_read_sock(struct sock *sk, read_descriptor_t *desc,
 		copied += count;
 
 		msk->bytes_consumed += count;
-		if (count < data_len) {
-			MPTCP_SKB_CB(skb)->offset += count;
-			MPTCP_SKB_CB(skb)->map_seq += count;
+		msk->copied_seq += count;
+		if (count < data_len)
 			break;
-		}
 
 		mptcp_eat_recv_skb(sk, skb);
 		if (!desc->count)
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index 796dc89b32ea..a32f30ced8ae 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -130,10 +130,12 @@
 #define MPTCP_SYNC_SNDBUF	7
 #define MPTCP_SYNC_SEQ		8
 
+#define MPTCP_SKB_CB_F_OFFSET	(TCPHDR_FLAGS_MASK + 1)
+
 struct mptcp_skb_cb {
 	u64 map_seq;
 	u64 end_seq;
-	u32 offset;
+	u16 flags;
 	u8  has_rxtstamp;
 };
 
@@ -313,6 +315,7 @@ struct mptcp_sock {
 	u64		rcv_data_fin_seq;
 	u64		bytes_retrans;
 	u64		bytes_consumed;
+	u32		copied_seq;
 	int		snd_burst;
 	int		old_wspace;
 	u64		recovery_snd_nxt;	/* in recovery mode accept up to this seq;
@@ -1418,12 +1421,13 @@ static inline bool subflow_simultaneous_connect(struct sock *sk)
 
 static inline u64 mptcp_map_seq(const struct sk_buff *skb)
 {
-	return MPTCP_SKB_CB(skb)->map_seq;
+	return MPTCP_SKB_CB(skb)->map_seq + skb->len -
+	       (MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq);
 }
 
 static inline u64 mptcp_end_seq(const struct sk_buff *skb)
 {
-	return MPTCP_SKB_CB(skb)->end_seq;
+	return MPTCP_SKB_CB(skb)->map_seq + skb->len;
 }
 
 #ifdef CONFIG_SYN_COOKIES
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 600c591d5e5c..02d48bbb5e60 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -551,10 +551,12 @@ static void subflow_set_remote_key(struct mptcp_sock *msk,
 	atomic64_set(&msk->rcv_wnd_sent, subflow->iasn);
 	msk->tfo_iasn = subflow->iasn;
 
-	if (!sock_owned_by_user(sk))
+	if (!sock_owned_by_user(sk)) {
+		msk->copied_seq += (u32)subflow->iasn;
 		__mptcp_sync_rcv_sequence(sk);
-	else
+	} else {
 		__set_bit(MPTCP_SYNC_SEQ, &msk->cb_flags);
+	}
 }
 
 static void mptcp_propagate_state(struct sock *sk, struct sock *ssk,
-- 
2.55.0

