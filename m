Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885191;
	b=bLfRn5zGJ5xVhLedCl4lhcsh5ahyntNlmwZ6K9tD79rGK8XglS58X6C0FKFoa1f45J40
	 CouKZ/Y9o4GP8ymPtSa08nTUdzqHTVNqkPpdLYciXS1vF0bX8Fl+xxu9fYv/RdyGJzjYi
	 Wyk/HwXu7UyhwqGu0AqE0dFn+GIk7rRlgCeWEFl9gQ5X5Uqd3Li7B7vfBlLEYS0NLEqU4
	 0bj4G48mDn1p1Go17LwMer5LLZRjzj3vD5+eJDQt+bxiygVmBUxC4XF7lfeJpjo6b8nzL
	 UEK981RV1789s1lsc4nVSchMbA9EBqCgxeTg6RWvJ+Z7iUmJMIO0krCgCbkb0sF7h9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885191;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ISu2Y4gkx8lPRN2V2NsM2daHI8j+e9MYnDnDKLVUXBA=;
	b=LZl0AxRooO1IKgIPsuQK5RSygMOgD4ff4W3+Wai/frbJLwq9IXZBs70Z7AoH9oUtDz0P
	 KopEZ6EXM7+WBtcRMMmXmWNjJxUGFinhFzrADHFto8byaE+hpRNnelYAvdOlJOW+CfPxk
	 9kL6JISibkn2O5+IjYC/jGinRwXrf26w2IkUdVz9rvLwzGVxVs8rcGn5OTRLkDMcIOU5N
	 eXf+usBojgr63Lt2cxczYhfsBolAFdHfaB+fBzDILHYiG7t9JyB+L+5MWt3uOYvWSlLls
	 VA3aqo3D8AVrWq94JEggIJUaQVY8m4zlfs/9YFs0CoCvHPuD8GECNsFmNxUfNtoEYzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6wbOexd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFFAD606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n6wbOexd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFF01F0092B
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 06:46:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796885191;
	bh=ISu2Y4gkx8lPRN2V2NsM2daHI8j+e9MYnDnDKLVUXBA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=n6wbOexdVijXJA5FJDriCghLLz7KxoU+8hQ4ZEwLbiL3vFj9VVZincsP87e/Qg4mP
	 In8I8eRoDzh4/OYp2ZMk5EmQzCFLKaLWg24avdBlHg2fzjX0heDcgD4c0jqJSZEWMv
	 RHCwMVA1YeYnBnDCGd4m38bbFeeiOM9JrPybni8l4QX0eIgU+S8pbtam9wNZvoa2sA
	 KmkWSwFSBn0D5L+twZ/OIFC9U7yU2dap+v0tgmZEoXZ+8/Z7m8S+si+E+6YvDZa4G1
	 5K77CaJOBiZJlJOo2qAVuNMbQXcsNO1Q1CPtWci+HXKfNcgzxhWcszXLnSHo60ePuX
	 0kGn3d4RRsY8g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v16 01/12] mptcp: use local variables tp and subflow in sendmsg_frag
Date: Thu, 10 Dec 2026 14:46:15 +0800
Message-ID: <adc857a72e13e266c9e0c0744c4287f99d0fa6c6.1796884991.git.tanggeliang@kylinos.cn>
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

In mptcp_sendmsg_frag(), tcp_sk(ssk) is called multiple times. Introduce
a local variable 'tp' to hold the tcp_sock pointer and use it throughout
the function.

Also the local variable 'subflow' is already defined in it, but some
places still use mptcp_subflow_ctx(ssk) to get the subflow context. Use
'subflow' instead to avoid the repeated calls.

This improves code readability, with no functional change.

Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 25 ++++++++++++-------------
 1 file changed, 12 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..fbc0b1700206 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1458,6 +1458,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	u64 data_seq = dfrag->data_seq + info->sent;
 	int offset = dfrag->offset + info->sent;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct tcp_sock *tp = tcp_sk(ssk);
 	bool zero_window_probe = false;
 	struct mptcp_ext *mpext = NULL;
 	bool can_coalesce = false;
@@ -1486,8 +1487,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	/* Once the infinite mapping is sent, the MSS no longer includes its DSS
 	 * option: send it in a single segment.
 	 */
-	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
-		     !mptcp_subflow_ctx(ssk)->old_data_pending))
+	if (unlikely(subflow->send_infinite_map && !subflow->old_data_pending))
 		copy = info->mss_now;
 
 	/* after a fallback, the subflow got all data below snd_nxt already */
@@ -1507,14 +1507,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		mpext = mptcp_get_ext(skb);
 		if (!mptcp_skb_can_collapse_to(data_seq, skb, mpext)) {
 			TCP_SKB_CB(skb)->eor = 1;
-			tcp_mark_push(tcp_sk(ssk), skb);
+			tcp_mark_push(tp, skb);
 			goto alloc_skb;
 		}
 
 		i = skb_shinfo(skb)->nr_frags;
 		can_coalesce = skb_can_coalesce(skb, i, dfrag->page, offset);
 		if (!can_coalesce && i >= READ_ONCE(net_hotdata.sysctl_max_skb_frags)) {
-			tcp_mark_push(tcp_sk(ssk), skb);
+			tcp_mark_push(tp, skb);
 			goto alloc_skb;
 		}
 
@@ -1561,7 +1561,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
 		     !test_bit(MPTCP_JOINED, &msk->flags) &&
-		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
+		     after(tp->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
@@ -1592,14 +1592,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	skb->truesize += copy;
 	sk_wmem_queued_add(ssk, copy);
 	sk_mem_charge(ssk, copy);
-	WRITE_ONCE(tcp_sk(ssk)->write_seq, tcp_sk(ssk)->write_seq + copy);
+	WRITE_ONCE(tp->write_seq, tp->write_seq + copy);
 	TCP_SKB_CB(skb)->end_seq += copy;
 	tcp_skb_pcount_set(skb, 0);
 
 	/* old data mapped again: no fallback until acked with MPTCP opts */
 	if (unlikely(before64(data_seq, msk->snd_nxt))) {
-		mptcp_subflow_ctx(ssk)->old_data_end = tcp_sk(ssk)->write_seq;
-		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
+		subflow->old_data_end = tp->write_seq;
+		subflow->old_data_pending = 1;
 	}
 
 	/* on skb reuse we just need to update the DSS len */
@@ -1611,7 +1611,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	memset(mpext, 0, sizeof(*mpext));
 	mpext->data_seq = data_seq;
-	mpext->subflow_seq = mptcp_subflow_ctx(ssk)->rel_write_seq;
+	mpext->subflow_seq = subflow->rel_write_seq;
 	mpext->data_len = copy;
 	mpext->use_map = 1;
 	mpext->dsn64 = 1;
@@ -1622,7 +1622,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	if (zero_window_probe) {
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_WINPROBE);
-		mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+		subflow->rel_write_seq += copy;
 		mpext->frozen = 1;
 		if (READ_ONCE(msk->csum_enabled))
 			mptcp_update_data_checksum(skb, copy);
@@ -1634,11 +1634,10 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		mptcp_update_data_checksum(skb, copy);
 
 	/* the infinite map implies a fallback: wait for old data acks */
-	if (mptcp_subflow_ctx(ssk)->send_infinite_map &&
-	    !mptcp_subflow_ctx(ssk)->old_data_pending)
+	if (subflow->send_infinite_map && !subflow->old_data_pending)
 		mptcp_update_infinite_map(msk, ssk, mpext);
 	trace_mptcp_sendmsg_frag(mpext);
-	mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+	subflow->rel_write_seq += copy;
 
 	/* if this is the last chunk of a dfrag with MSG_EOR set,
 	 * mark the skb to prevent coalescing with subsequent data.
-- 
2.55.0

