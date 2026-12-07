Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629779;
	b=1mxCcCLHDlRFqiqMAtmi48o2XgA4A9ji4DSAuVvy4rekr6rUsx9MK3GTwXr3nMS3QfZo
	 rt/dz5Kstm5DPdxGE4m0c8eHx23+DPa9T+atGiemA7TpbM37Kr16cvNDySiNOXfVQ93NG
	 mYkEjk90CYISVoUvQRgdT9dgPn081OtoZ/nfnHXgu5eglElcQVzhBmsLhTa6N9T8QaDHY
	 FoE9kus98rBC1lLzoJmwA/ktlQrEYruekMWLdpq3Sj1kQnmt2s5nMdfuTCZfoeJDnR6sE
	 R6f0sCby0xuvnEpexTxUONVPSn/8gdkPivNBf045wS2iDZ8TlKdw7GVzbCrZO6BNzCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629779;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=DK/dsJORsp6hD1cN9sniy3y/WfFxZr3lW1mJQyRPXCM=;
	b=nEqRoESvi9vk7m0mle93CR5HYjM1K2UPG05zaWEbVx8mB9Jv9sWgBHyifsY05pXNSH64
	 iEd9T3SDv8O9NukyPA6hsymaJLBBGF24zAu+BHBzeBls2oChRBDwiqiFCAQSjaJuUx/VL
	 9xz7DNjPZAmUhWP5EZwsIDe2plBX7t35XHPjCbr92akiigJImxCYz7htjReDWT/fVFXQZ
	 vpDyODWG44FKpKbDklaguNziOTRCkXP55TtcHTJJeKytRMDn2tE+BpLKSxBc4qqvRJ/t9
	 xdQpku7hej2pkM6LXQB2QKpMywTGOgAJSk9+xK4vNeIebE69Xi059NEj0UG7irQThVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SQwO9W/X";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE48C606A31D
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SQwO9W/X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A18321F00A07
	for <mptcp@lists.linux.dev>; Mon,  7 Dec 2026 07:49:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796629778;
	bh=DK/dsJORsp6hD1cN9sniy3y/WfFxZr3lW1mJQyRPXCM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=SQwO9W/XlGHJkzxejMhykJiTVTU/NPdmKRyp+wvAFHuXyUu9uE+KRDvyRyiloX07A
	 naznCuH6SANgIOglv24o16fZWcV1KRrQlJOWVZV87NkqCMEFggz76ECo4SWjJQZTRp
	 pYD9do9/XTqHEVHQBbJ/aQQyBGyB937nhAoLFbrWyICx+rvGcluUCCrpG8xEORsYgF
	 Gx1Fn41HaGWWA8LopkwOKCI9JUdAC+8cOZouI7uRKVA6idDXBVhgYWHeP+5G8DYtZP
	 u1Zo64r5iaf3N0OQU6lYV36m2IMAIRyt1mipSlnBqQEGEH3QaW0rA+y6QNuJdQZeVd
	 VxZbwyovMQ0RQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v31 2/6] mptcp: drop the mptcp_ooo_try_coalesce() helper
Date: Mon,  7 Dec 2026 15:49:16 +0800
Message-ID: <c3a7350633c6052219f0d76bff9d45604eb314ca.1796629227.git.geliang@kernel.org>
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

It's used to save an additional comparison for in-order skbs, but is
also a barrier to remove CB offset. Remove the helper, let
__mptcp_try_coalesce() always perform the sequence check and remove
duplicate checks from the callers.

Co-developed-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Geliang Tang <geliang@kernel.org>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
---
 net/mptcp/protocol.c | 21 ++++++---------------
 1 file changed, 6 insertions(+), 15 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index fd714a5a5677..b4ecae9b3219 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -167,7 +167,8 @@ static bool __mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 {
 	int limit = READ_ONCE(sk->sk_rcvbuf);
 
-	if (unlikely(MPTCP_SKB_CB(to)->cant_coalesce) ||
+	if (MPTCP_SKB_CB(from)->map_seq != MPTCP_SKB_CB(to)->end_seq ||
+	    unlikely(MPTCP_SKB_CB(to)->cant_coalesce) ||
 	    MPTCP_SKB_CB(from)->offset ||
 	    ((to->len + from->len) > (limit >> 3)) ||
 	    !skb_try_coalesce(to, from, fragstolen, delta))
@@ -203,15 +204,6 @@ static bool mptcp_try_coalesce(struct sock *sk, struct sk_buff *to,
 	return true;
 }
 
-static bool mptcp_ooo_try_coalesce(struct mptcp_sock *msk, struct sk_buff *to,
-				   struct sk_buff *from)
-{
-	if (MPTCP_SKB_CB(from)->map_seq != MPTCP_SKB_CB(to)->end_seq)
-		return false;
-
-	return mptcp_try_coalesce((struct sock *)msk, to, from);
-}
-
 /* "inspired" by tcp_rcvbuf_grow(), main difference:
  * - mptcp does not maintain a msk-level window clamp
  * - returns true when  the receive buffer is actually updated
@@ -351,7 +343,7 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)
 	/* with 2 subflows, adding at end of ooo queue is quite likely
 	 * Use of ooo_last_skb avoids the O(Log(N)) rbtree lookup.
 	 */
-	if (mptcp_ooo_try_coalesce(msk, msk->ooo_last_skb, skb)) {
+	if (mptcp_try_coalesce(sk, msk->ooo_last_skb, skb)) {
 		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OFOMERGE);
 		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OFOQUEUETAIL);
 		return;
@@ -397,7 +389,7 @@ static void mptcp_data_queue_ofo(struct mptcp_sock *msk, struct sk_buff *skb)
 				MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_DUPDATA);
 				goto merge_right;
 			}
-		} else if (mptcp_ooo_try_coalesce(msk, skb1, skb)) {
+		} else if (mptcp_try_coalesce(sk, skb1, skb)) {
 			MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_OFOMERGE);
 			return;
 		}
@@ -794,8 +786,7 @@ static void __mptcp_add_backlog(struct sock *sk,
 	if (!list_empty(&msk->backlog_list))
 		tail = list_last_entry(&msk->backlog_list, struct sk_buff, list);
 
-	if (tail && MPTCP_SKB_CB(skb)->map_seq == MPTCP_SKB_CB(tail)->end_seq &&
-	    ssk == tail->sk &&
+	if (tail && ssk == tail->sk &&
 	    __mptcp_try_coalesce(sk, tail, skb, &fragstolen, &delta)) {
 		skb->truesize -= delta;
 		kfree_skb_partial(skb, fragstolen);
@@ -913,7 +904,7 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 
 		end_seq = MPTCP_SKB_CB(skb)->end_seq;
 		tail = skb_peek_tail(&sk->sk_receive_queue);
-		if (!tail || !mptcp_ooo_try_coalesce(msk, tail, skb)) {
+		if (!tail || !mptcp_try_coalesce(sk, tail, skb)) {
 			int delta = msk->ack_seq - MPTCP_SKB_CB(skb)->map_seq;
 
 			/* skip overlapping data, if any */
-- 
2.55.0

