Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725754;
	b=hccHCEJK4mF0X3kgIGSkeHczOM+VOCNVLy94hUz95R88i8664O05KubTUbDIaoaqDEt3
	 fwQOJfD530USIDKmgkyfv1wmv9HMOfmd3MlpP/Ra3ULNJ3PkPViVUkMVMBhgPCz2A3APz
	 AAXaQUPx3AyDa+7Uh5xsEPaqsfB1RBeaz/HIpzuJ1sG6DTlmIrdVFnZ2gBCeMbYoSAU2j
	 VMFF8IqPZpSLR8V3tzeMgMMEY/ON/2F2cWUmMhx9rOmS8DUf2hqiw4pxbOpeOKx/iEtR/
	 JzW/UxrU/t5fesDHRk1zRQIKqfEKyP0Xnlnt0yKkpWekzMsUo7wSj7CaQUhOmpSlelg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725754;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ISu2Y4gkx8lPRN2V2NsM2daHI8j+e9MYnDnDKLVUXBA=;
	b=M2b+cgWCLYej6uJPDrM3crfC5q98elg5OqGDpVy13vVWOXyyoBobG5nFo6nLkAAq7LEF
	 UK6DZQHKPMpAaREoVie+wie9SMey6uKCCra2Nr0pRQxlSs6g0stmUgvWczikjGAe8CYVu
	 Q7vXern6SNzTDxBxir7YKdtKVNw8JT+b9wBttMfp572s8+19crZP4JQLD3AuSP3XSSx0h
	 SMRnNekzd0jWGSxQCXHGKMrBBW932XNRfmDs6PrWpJZBIxjlyKivXawSOVGM/YaiXi1k+
	 dL0S5aZOtvi72dbVh7v6fz8sYsbc87QXegUqS7zkdehHLt9rImVHfMgJoIClcj8nBZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQygOOVC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D87E8606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQygOOVC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 868E21F000E4
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725754;
	bh=ISu2Y4gkx8lPRN2V2NsM2daHI8j+e9MYnDnDKLVUXBA=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jQygOOVC4cGcicQaN4Xv23DHLvHFJviH7ej9qjZ/KxCJEeGcB9S7RITx2v49zEQuC
	 Ysxu8Sa3auquRPZ07T3vy2SwjznsTfcYbtZE88E+Yw0xfLdDC3/pFgUDCnUC0JDYdP
	 uaZU0ZHY7OAsHq1wrABAx7dyuCE2p6gkk1/Mbqb0EeRbWawciXDVwrppzCgTk0MKAi
	 BEhaJH6yRpJBXbAkNB1Cenqa1TNaNwixT7+ykYrqSEZkqEgPuKGC7vNb7ouS4GkDZa
	 z3JxuZMfgzCwL96ReUXxho9abamS/uHJyYIleklTRMraPsHKEm3Q8PMc53uFPGyacx
	 RjnXBuKWKTqGA==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 1/6] mptcp: use local variables tp and subflow in sendmsg_frag
Date: Sun, 20 Dec 2026 08:15:23 +0800
Message-ID: <10cd56cbb1b3fad6c1a80ce1b1f11b03b4dde053.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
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

