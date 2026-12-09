Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808872;
	b=0MkEsY4oAnScTwKwHF7LF4KkWIfIJCvB1o+BRko7FvdPdflof+8/cXiOeCEVIpikNLwi
	 2Oo974mderL+LmWJOCTe7sbVyAAh0zHvaSk/OcApHaShNlFrIFY9omAzdpZeejzLL2Dwz
	 w1VitVZ8Tg+U+0Szq29d/xIuf0GfWoUc+7JZtjk/FIBvP33LcrGTYfQWMMiSfioHz0AiS
	 LbwYhnHhyT+B7juWYO8FL/I6p6Zjqt2HAK3l8+Ljrs8oXTX3/7PUalZIlowhrTWm+ejRc
	 SDB4t9THxZW0+5W7RCnIydXI1s483DGi+ZAuapjVw3drgZEKbJ5SA6LDYdFrowCCOfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808872;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	b=epc80HWsvx775ttJZtVmxYNkdTJUZhtFFsord14ZtCq1nYW9jk7TNYv7ytfnJByNk59h
	 tyJP1jrh3QArGM5DTPKt76SSc+I5GjTd8EPN9UhxppUXSiPC8A8yMQX95fCE5Wz8qFppY
	 D8KuvUro5XQAnlZMiSd7PwJVhe0C18+Rv2YxI5jF3GAeH4j+O3ATuQhYOYcPp3ktYqATa
	 ADZox0DUICTEiH386Xwu7NlFfYrgDWwSV/+lcx1Ksa3POrZXSOGFuLQafukZqAuv0UOka
	 5y+sr38HM0LoaQHrxYp17aNyEI95H3T9rs2Kkt5LZd1jrMu+z3FxOd9+Qyo+L0c9HiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPo4qZnl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9B4D606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YPo4qZnl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768811F00A04
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 09:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808872;
	bh=o5+LLU3ehD64JMKcB5FlIldZlJVMxjZUgBlFw+5UgBM=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=YPo4qZnlDkmO0H8lJIX0HsD5Ce/iKM+8ZiPs/oFFO2RNzprHy27qJcht0VIA4Lw/l
	 HUeIKCeSCdfez0/RFhNWVRM/EjZplAbX0qIlqJvPEaXZqj4hmVRD3NKMZjN8V14WLq
	 ENAp7AD229rdAtzWV6yEyOXwZanr+pYyGmsyxiTXgIZ6X3mwMWW/+Xw25kP7+uPGth
	 l33cA0WwEnmltV/2IxR1a9pxzJRwMU2sS26NNXzwuah5viYk1hDjqsJCUWNJNRQhTf
	 LI0kcLfV2TsnrFWnW+N84qheD4QuuBTdSuPDBrhybu2LqE8Ma3Xt7XKeOazNyA6tzv
	 jm+cHBd1r7a/A==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v14 01/11] mptcp: use local variable tp in sendmsg_frag
Date: Wed,  9 Dec 2026 17:34:17 +0800
Message-ID: <01234bb0982ed46323651e80baceb7e61d710890.1796808587.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796808587.git.tanggeliang@kylinos.cn>
References: <cover.1796808587.git.tanggeliang@kylinos.cn>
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

In mptcp_sendmsg_frag(), tcp_sk(ssk) is called multiple times.
Introduce a local variable 'tp' to hold the tcp_sock pointer and
use it throughout the function. This improves code readability,
with no functional change.

Suggested-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 14fca55d4619..6238acd1e640 100644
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
@@ -1507,14 +1508,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
 
@@ -1561,7 +1562,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	 */
 	if (unlikely(before64(data_seq, msk->snd_nxt) &&
 		     !test_bit(MPTCP_JOINED, &msk->flags) &&
-		     after(tcp_sk(ssk)->snd_una, subflow->opt_ack_seq))) {
+		     after(tp->snd_una, subflow->opt_ack_seq))) {
 		tcp_remove_empty_skb(ssk);
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_FALLBACKFAILED);
 		subflow->reset_transient = 0;
@@ -1592,13 +1593,13 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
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
+		mptcp_subflow_ctx(ssk)->old_data_end = tp->write_seq;
 		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
 	}
 
-- 
2.55.0

