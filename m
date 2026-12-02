Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203566;
	b=rAiBtaVgrEKjThzySxrjSXIozbjaPiRM2hSv0BfW595DAik7Cz50o83GbBe78SQFl3Hj
	 IHAoUl6OC/h/qVjxZJHkw+aPGrbicfgfiIh/9HtbPtqTN5boRzdZWFjBvC22o7sFL+gsD
	 tCB3f7rPpLU6305+i+dT2qpCBJzzuxlLDWHzrnnQsr13rtdU/SbCde9+aWTb09jFpLw8i
	 Jelm4r7ocpPqlB1VrT+uCkEc7f+tv/Lmn/IQ8Sgzb7F+sdRGzK7b4wbZl1S/pZrQGilVO
	 KW8qDD6PUz7y1RBSYKkpqk5ynKgYwPYT4YSnQxPLsXiHtE5nuGrhRbEJmrsI8XGa+Kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203566;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Jm6D6H9GCR40/LnRPePn1OdsX9OyVhUcoqyYbNLyGY4=;
	b=nfzunnHyI6KriB5emGzgXfHPR+3IA0wL7KkoorxaZcSz8/wDeE2otTcI0QCpEJbwMI5F
	 uDcWRJF62zA2eQajGVcbZGsqA1euOueUBVmHJQEDmWALOSdx3gguxyR+hjT4dVcrFD275
	 YwFClpIoY5wx8M7/gflTuYXINeO150qw2Ki/HovjX0j7rRoMrnjaO2+cvd3ZZzqxjToIh
	 r8u+tZvbXB2dOEQPza/Zf30DD1u4gNT50WUa8lnnu1qmZiIVGDkS+magxzMVEIV/km2ej
	 QmJfJuh2z254O3Tqx+oCMr96W5O9WPHtxtKhI5MWb2YFD6mGM6+CgyX15zKldGcOLSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAKLr2T4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7908A606A336
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HAKLr2T4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E2B1F00896
	for <mptcp@lists.linux.dev>; Wed,  2 Dec 2026 09:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203566;
	bh=Jm6D6H9GCR40/LnRPePn1OdsX9OyVhUcoqyYbNLyGY4=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HAKLr2T4VjmPr4TEMhZjQTB9jMV8GmlPsiDm0iyJJ47svXsJAfbdvuDurxaUt7gzk
	 KiXYiFOSlXp0UZSQHopewgvxZb5L/o2PvPIxF2AO2QlNwKKNUiUOUwAJVyFnO5Qdkf
	 XQ/h4OEkIa7QJzaUxQH1XClaVR+KMtTF29+lNlqI5EnDK6ocAJ3D1O9HOZnZM6T+Pi
	 zwJJLNPz+becHf6cJcn9eOSOlN0oTdiWrVrCD1B/fvQiLy8WaRPF/9uIrWG+FCugwW
	 X9+UReZAxTgB8fJk9k7xqUcMdx8LBYQDjMZi8MKH3wq1z/ay4wXbdsPgZ1RwxclCjl
	 mfwuMP/qyLxcQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v30 5/9] mptcp: drop the mptcp_ooo_try_coalesce() helper
Date: Wed,  2 Dec 2026 17:25:41 +0800
Message-ID: <76d75c8665ed11c96de63285804ff2ced241dfab.1796202728.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796202728.git.tanggeliang@kylinos.cn>
References: <cover.1796202728.git.tanggeliang@kylinos.cn>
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
index c400c6edd034..bea3ec746a5f 100644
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
@@ -790,8 +782,7 @@ static void __mptcp_add_backlog(struct sock *sk,
 	if (!list_empty(&msk->backlog_list))
 		tail = list_last_entry(&msk->backlog_list, struct sk_buff, list);
 
-	if (tail && MPTCP_SKB_CB(skb)->map_seq == MPTCP_SKB_CB(tail)->end_seq &&
-	    ssk == tail->sk &&
+	if (tail && ssk == tail->sk &&
 	    __mptcp_try_coalesce(sk, tail, skb, &fragstolen, &delta)) {
 		skb->truesize -= delta;
 		kfree_skb_partial(skb, fragstolen);
@@ -909,7 +900,7 @@ static bool __mptcp_ofo_queue(struct mptcp_sock *msk)
 
 		end_seq = MPTCP_SKB_CB(skb)->end_seq;
 		tail = skb_peek_tail(&sk->sk_receive_queue);
-		if (!tail || !mptcp_ooo_try_coalesce(msk, tail, skb)) {
+		if (!tail || !mptcp_try_coalesce(sk, tail, skb)) {
 			int delta = msk->ack_seq - MPTCP_SKB_CB(skb)->map_seq;
 
 			/* skip overlapping data, if any */
-- 
2.55.0

