Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721321;
	b=yFVpJ8N7yJtqOlRHlKpnW5E6jb/Xmie1XUpWxKRzpCnEEkSIMKESKwBcZrfMuWkIA4DT
	 9QDyQ7vcuWY3J9wVsEg5fjermqaCZj5042PVNUNZ1ZfE742sRQ64HC3ZERtra9QBQuXLA
	 Cbn9TnfdTjIRgjJh5rxW04CXqsXaghVM2pl3v2218OqSXBATI6f8vMpKwmn4elqteFszX
	 5NfzfD3Ss49UmS6QY6W2tr8RK08Rca7f+qOrJbTD3+jaBhi8NbnIFXQBOx7WPv6hEL9k2
	 mIEp/WYmMhvGQ8dHLMxtGwgBki5HmggO+BplV1KWvUk3ZwAY5dGjyaUZasRuku6W7Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721321;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dai2nXKNxptTsyEX94ND775esWp3Pzrq2tPg7A1fGxE=;
	b=DmTx91zf70vix7sD7rlVRWB1VU+Z8MHGfT+B7C/7IG8XcRjACJQgTXJLUsObd0W78Ttu
	 5qlSn2JQEjPwa+lMBQPP7yoZ0C3IywoDYfXxVDRKdhpQHW8f/dygxI8+LtIubz6HEuxo+
	 gI6c6j7ZqlTK4Nexpnjt1/qJe14bYaHKSg+XhVtNkihwlvKybYRNsHuIxHwxjxyX7NmLT
	 cJ9PMuAyqsW2SqYhCwMvM8/dST6XJA42982MwFzgg3+7hS5083jYNgU+cQbO8E8LznEk1
	 YW7xXlE/sC2E/y+lWHE6bGK9AQZmolrhShKHt7wBwvi1jC1z6uLzhhoJXN5+EvGfvWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KawiSMHd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1AF606A31D
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KawiSMHd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B25111F00A07
	for <mptcp@lists.linux.dev>; Tue,  8 Dec 2026 09:15:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796721320;
	bh=dai2nXKNxptTsyEX94ND775esWp3Pzrq2tPg7A1fGxE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=KawiSMHdlr7jL4+dV7FQv0gRBbJBV70id7TCifaT+w36AgpYZJuGjUYnPxEeazUOr
	 5htZL+rRu5ku7I73eO3aSGiqT2dpk8XcS4F8nKaqW+JlHw1U7PXiGgUerLkdiKwrQJ
	 LTjC1B7fObWoxBY1rFgzHFMXdHOEKOYt+hCdHoxC1/OURWAL54U3xtRCj6fjts5NES
	 M6WqaIlzHnzxBD4rtmIwiYIVzW8v8olmy4VmuwcuFrZKrRCSpUu7cNgWJBmT4pXlGR
	 m+DuOgdhUZ9mSkvTcEVUhNKvAs0y9bXwd+qhDz6b7vCPZkIgk/UF2Mb0uyF9WO+rCW
	 PNzWsN/OpImCA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 3/4] mptcp: drop skbs beyond the DATA_FIN
Date: Tue,  8 Dec 2026 17:15:11 +0800
Message-ID: <0739070b53ea011fd0a38fdcce4b9e4d408247ef.1796720923.git.tanggeliang@kylinos.cn>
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

A misbehaving peer can send data past the DATA_FIN sequence number.
Such data is accepted by the receive path: __mptcp_move_skb() queues it
when in sequence, and __mptcp_ofo_queue() splices it in from the
out-of-order queue. Either way ack_seq advances past rcv_data_fin_seq.

mptcp_pending_data_fin() only fires when ack_seq equals rcv_data_fin_seq
exactly, so once ack_seq overshoots it the DATA_FIN is never processed
and the connection stalls. Data arriving after the DATA_FIN has been
consumed could likewise be queued and read past the end of the stream.

Add mptcp_post_data_fin() and call it in __mptcp_move_skb() and
__mptcp_ofo_queue() to drop such skbs: it returns true once the DATA_FIN
has been consumed (RCV_SHUTDOWN in a closing state), or while a DATA_FIN
is pending and the skb ends after rcv_data_fin_seq. This keeps ack_seq
from advancing past a pending DATA_FIN. A skb straddling the DATA_FIN is
a protocol violation, so it is dropped as a whole.

Add a DataFinDrop MIB counter and increment it at both drop sites, so
these drops are visible in /proc/net/mptcp instead of only sk_drops.

Fixes: 3721b9b64676 ("mptcp: Track received DATA_FIN sequence number and add related helpers")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/mib.c      |  1 +
 net/mptcp/mib.h      |  1 +
 net/mptcp/protocol.c | 30 ++++++++++++++++++++++++++++++
 3 files changed, 32 insertions(+)

diff --git a/net/mptcp/mib.c b/net/mptcp/mib.c
index 608cb568897c..9532b93a0e00 100644
--- a/net/mptcp/mib.c
+++ b/net/mptcp/mib.c
@@ -95,6 +95,7 @@ static const struct snmp_mib mptcp_snmp_list[] = {
 	SNMP_MIB_ITEM("BacklogDrop", MPTCP_MIB_BACKLOGDROP),
 	SNMP_MIB_ITEM("RcvPruned", MPTCP_MIB_RCVPRUNED),
 	SNMP_MIB_ITEM("OFOPruned", MPTCP_MIB_OFOPRUNED),
+	SNMP_MIB_ITEM("DataFinDrop", MPTCP_MIB_DATAFINDROP),
 };
 
 /* mptcp_mib_alloc - allocate percpu mib counters
diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
index 34a065b9e8dd..beefb4095342 100644
--- a/net/mptcp/mib.h
+++ b/net/mptcp/mib.h
@@ -98,6 +98,7 @@ enum linux_mptcp_mib_field {
 	MPTCP_MIB_BACKLOGDROP,		/* Backlog over memory limit */
 	MPTCP_MIB_RCVPRUNED,		/* Dropped due to memory constraints */
 	MPTCP_MIB_OFOPRUNED,		/* MPTCP-level OoO queue pruned */
+	MPTCP_MIB_DATAFINDROP,		/* Skbs dropped at DATA_FIN */
 	__MPTCP_MIB_MAX
 };
 
diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 83920fbcf69c..135dacf23325 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -452,6 +452,23 @@ static void mptcp_init_skb(struct sock *ssk, struct sk_buff *skb, int offset,
 	skb_dst_drop(skb);
 }
 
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
+	return after64(MPTCP_SKB_CB(skb)->end_seq, READ_ONCE(msk->rcv_data_fin_seq));
+}
+
 static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 {
 	u64 copy_len = MPTCP_SKB_CB(skb)->end_seq - MPTCP_SKB_CB(skb)->map_seq;
@@ -460,6 +477,12 @@ static bool __mptcp_move_skb(struct sock *sk, struct sk_buff *skb)
 
 	mptcp_borrow_fwdmem(sk, skb);
 
+	if (unlikely(mptcp_post_data_fin(sk, skb))) {
+		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DATAFINDROP);
+		mptcp_drop(sk, skb);
+		return false;
+	}
+
 	if (MPTCP_SKB_CB(skb)->map_seq == msk->ack_seq) {
 		/* in sequence */
 insert:
@@ -904,6 +927,13 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 		p = rb_next(p);
 		rb_erase(&skb->rbnode, &msk->out_of_order_queue);
 
+		/* The DATA_FIN may have arrived after this skb was queued. */
+		if (unlikely(mptcp_post_data_fin(sk, skb))) {
+			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DATAFINDROP);
+			mptcp_drop(sk, skb);
+			continue;
+		}
+
 		if (unlikely(!after64(MPTCP_SKB_CB(skb)->end_seq,
 				      msk->ack_seq))) {
 			mptcp_drop(sk, skb);
-- 
2.55.0

