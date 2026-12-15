Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353270;
	b=Vkbr9Rq357IGQRo2wjpN4alRfW47CMolUUOdDdXTsl8a4S647JiDXAPWIik4p3vRJKmi
	 72cGpkOwcWBMtmpw0aBtcu6z0i+UC3urfo4/++dZEUH1YF151+JjyrsGvXsFQsX7L+KUl
	 LI8adk2JySF68vnLPp1VpNGEb3QK23hHVoSX0w0QF5XC+9MUlS+NCfDotXL/gLFHdoA/F
	 ouDqqGm3dW/HmSaNcHzEvNYC0qwo1xFFRP0s3bUm4DjpPnd/VigeWdEUFRV7D98/QbcFR
	 3zDOcjMFa6kG1KCV7ME13mGZ8kHacyzq2Bb2makmUwIxiqtX330wZf1c+QAZVKOcShg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353270;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=XoD27U2cKuQT0ZrQTCutjSOzgJfoLuRaOZtIXdpu/Ww=;
	b=cHh2ajpyN+dqWDfg+oRIFnvmvhVM5JYyg5aoSUl/yYvqZljRKfkhA/NYWJerh9nRB9OB
	 kLbO7kH2eKZyUSxL7K2/aFrBsv8Y9ZGlzDlGs7v/jn2YaepJEciHn5LFjZSWM8Oz1S1QL
	 eiiFDBchIptBFUzVASC09J7s+vMsMG+YG0wvRhBfFlrsblpSCUk9cQc5ZhYT7Za/yjaAv
	 KAgRm1JU5w+S+Zup4v0D55bx8TWB+jKDxhTrNpvedGvvDPa25vGPxYr1x17/KuLxMz7ZO
	 h8TN5G/14OETkCEnyirwhCPYTKEJx+8vyd3icMl+YM9vQlADr2ckCKncuNZ9Y1Acc3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROo9bi3k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8831F606A31D;
	Tue, 15 Dec 2026 16:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROo9bi3k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E9981F01564;
	Tue, 15 Dec 2026 16:47:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353270;
	bh=XoD27U2cKuQT0ZrQTCutjSOzgJfoLuRaOZtIXdpu/Ww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ROo9bi3kbRzT9zGiazU0DRuMzI40MZaKi5oqI15aAkDI0qQZsS+Wvsm0OBTkeeKtn
	 gz69dFnaoDHhzlnFefiZBbymM99NWkWnvR4MpztruO3zzROL0RDHPq1vqsyn5W2YCC
	 yOZo9wygsF8VH3mWwxGOo2wihCFkvLjJU4HGef2APnghkdgSYMTTO6uUAXab2ja5wt
	 yAhN4J62zlQTFLA8J7wD9UhFMFbsNg0tM2q7UZYpRINEqV5aKkpR3ppSi9Uq5BThld
	 oNygqO6CJ7DSGn5vnjcnNCZH5dZh/NUjk2h3RWGfpiUtEkJgl27CwMslrg68wLa/wr
	 NTcK/us15Gd4w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:08 +0100
Subject: [PATCH net 3/9] mptcp: force the charge for the first skb of a
 subflow
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-3-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Chris Mason <mason@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4194; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=lvo6uhcX+p73nBUKrPUtO78UrzVyQCGiMv7cgCZV24Y=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV81WZex89+OWtuYmlte/I6rJHv7Z932zJpar4/Fw+i
 9eesn0aHaUsDGJcDLJiiizSbZH5M59X8ZZ4+VnAzGFlAhnCwMUpABMRdWJkuLr/1d2wg3/Uf7jk
 Bv/+ti4kN4SXs9Jv2frnIUyMeUfN7zIyvK1ZWL+aJ+aFkNzCx7OdJvgvu266e9edaY1hUxR32Bg
 zMQEA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Chris Mason <mason@kernel.org>

After a fallback to TCP, an MPTCP connection can stay stalled once TCP
memory use is back below the hard limit of net.ipv4.tcp_mem, and above
that limit send() on an idle MPTCP socket can leave its data unsent.

A push moves data from the write queue of the MPTCP socket to a subflow,
and charges the subflow twice: for a new skb in __mptcp_alloc_tx_skb()
and for the payload in mptcp_sendmsg_frag(). On an idle socket, with
nothing queued, TCP forces both charges past the limit, in
tcp_stream_alloc_skb() and tcp_wmem_schedule(), since no ACK would ever
restart such a socket. But a push forces neither, so above the hard
limit both can be refused, and the push then moves no data.

Commit 29a4a1f948e9 ("mptcp: arm the rtx timer if a push leaves data
behind") repeats such a push from the MPTCP retransmission (rtx) timer.
But each attempt fails while memory use stays above the limit. After a
fallback that timer is disabled, so the data stays unsent until another
event, such as the next send(), repeats the push.

The fix used here is to:
- force the charge for the skb if the subflow has nothing queued
- charge the payload with tcp_wmem_schedule()
- send only the bytes that tcp_wmem_schedule() grants

The first skb of an MPTCP-level reinjection is then forced too, as it is
sent on a subflow with nothing queued. This is bounded the same way.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
a TCP memory shortage, for 30 seconds, during which each of ten idle
MPTCP clients calls send() once. Without this patch, only 5 of them had
their answer during the shortage, versus 8 with it: the 2 others are
blocked in send() during the shortage, which is not fixed here. Some
answers only came after the next send(), 300 seconds later, because of
the issue fixed by the commit mentioned above:

  IDLE label=behind-the-second-send t=338.9 conn=0 [...] answer_at=336.4
  IDLE label=behind-the-second-send t=338.9 conn=1 [...] answer_at=4.2

Fixes: 724cfd2ee8aa ("mptcp: allocate TX skbs in msk context")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comments. Commit message: the first skb of a reinjection is
  forced too + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 23 ++++++++++++++++-------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index bfbf33ec3a4b..2e74d4adb923 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1349,13 +1349,17 @@ static struct sk_buff *__mptcp_alloc_tx_skb(struct sock *sk, struct sock *ssk, g
 	if (!skb)
 		return NULL;
 
-	if (likely(sk_wmem_schedule(ssk, skb->truesize))) {
-		tcp_skb_entail(ssk, skb);
-		return skb;
+	/* like TCP, force the charge if nothing is queued */
+	if (tcp_rtx_and_write_queues_empty(ssk)) {
+		sk_forced_mem_schedule(ssk, skb->truesize);
+	} else if (unlikely(!sk_wmem_schedule(ssk, skb->truesize))) {
+		tcp_skb_tsorted_anchor_cleanup(skb);
+		kfree_skb(skb);
+		return NULL;
 	}
-	tcp_skb_tsorted_anchor_cleanup(skb);
-	kfree_skb(skb);
-	return NULL;
+
+	tcp_skb_entail(ssk, skb);
+	return skb;
 }
 
 static struct sk_buff *mptcp_alloc_tx_skb(struct sock *sk, struct sock *ssk, bool data_lock_held)
@@ -1412,6 +1416,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	bool reuse_skb = true;
 	struct sk_buff *skb;
 	size_t copy;
+	int avail;
 	int i;
 
 	pr_debug("msk=%p ssk=%p sending dfrag at seq=%llu len=%u already sent=%u\n",
@@ -1518,10 +1523,14 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	}
 
 	copy = min_t(size_t, copy, info->limit - info->sent);
-	if (!sk_wmem_schedule(ssk, copy)) {
+
+	/* like TCP, allow some progress up to tcp_wmem[0] */
+	avail = tcp_wmem_schedule(ssk, copy);
+	if (avail <= 0) {
 		tcp_remove_empty_skb(ssk);
 		return -ENOMEM;
 	}
+	copy = avail;
 
 	if (can_coalesce) {
 		skb_frag_size_add(&skb_shinfo(skb)->frags[i - 1], copy);

-- 
2.55.0

