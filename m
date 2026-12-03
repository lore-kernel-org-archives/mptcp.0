Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316509;
	b=c8VOP1yyXk6dJt/ZFVau0yxq8fs3567T6mYjw97K7ux281fpKBrkX4eQqewW6IWW+fHk
	 04//KyfXfALrOOlvPPc9SJOSw4UWEM0JrpHJZ0cmU6hIbiyb3vIwYBZac05gScF2sDj7x
	 iLotk/wBUPRal6X8natD+hiibtNAhKoKHz5mPVXgvTwZ76ytjrJU132zyZ7OXF5PTWzCr
	 sSJb+9B3/3ExzetmzJfegiCWgg9kfpsz3m9vcDPe/EFPoHOU25GgEPm1j1fMBTQgrzTN5
	 lDdGwPIljrKnzFo0LxoeGE5ZBZmNNfBhnDQlkKmbT6TmD5n56bnY6UDr1vGtyVfiyug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316509;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9XNPmojwRTp2wD5VpIEq8cDCRlelCNbsP5DF3lhudPk=;
	b=28MpJnFb3PHPRAdRU39DtmGdis3y4mewGS96d6+cb0k8Ve1HuqJdg7VAcIUg+CDh3wzD
	 kWNBQKWVdQfaTcau+VPAp32l/pDDc229BocA3WqEgrlpNriqOkYkdMDrDaeJPaWtV0TOS
	 7CerSXTZyHdFx8VTH6fhg2t9LAymPWzK/WBOjNNX3LxpcaJNDDaqQWfRoNK9dqh+AIRLn
	 pH6UdRaq08aAzd9agmDvqVe9IDdgtJ9r4FrFUAWXRdAiaJp80dMYkAGr6jNQqdQn2J884
	 SLeB9c6/GFvo9Yt2CpwD2g1SMDrLpg9POc2hakeGWtRxhs5xoZOJUHIZSXBpZ5wub2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8tjyMs3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E84606A32F
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 16:48:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8tjyMs3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DC4F1F000C1;
	Thu,  3 Dec 2026 16:48:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796316509;
	bh=9XNPmojwRTp2wD5VpIEq8cDCRlelCNbsP5DF3lhudPk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=S8tjyMs3cGAxQ9kU8VFZy5TOL8i3cuq0s4nvzdJRWg6iWEqVmx7UwewyKV5KbSrJQ
	 39kydBSkN8f2MQwK+K+CggbQk21VZ3nyx9jvn8AuoWWNFwCclVIwPM3ZR/LvkQ3BDJ
	 vJ3naR0x3t0dU4yZQukw+BCxwbQfQNXo+uJs3vQo+K15bxliYzOepU0JuUDKyH06Vp
	 F7UAeaJ3Tt1mB0mZEVK3p9EO22o1qzHa7+EEUUVC7T7M0FlYkxHkbIzHFtqTWp9aIq
	 aOKE8hj8tvorAnhNFS544/HDTAaK+zGcWu7YUFb0QpiHtLcFfyTIJC/YS0+oIwfuJ0
	 h7KWEGrsGreWw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Thu, 03 Dec 2026 17:48:15 +0100
Subject: [PATCH mptcp-net v7 1/6] mptcp: fix TFO SIOCINQ overflow in
 mptcp_inq_hint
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
Message-Id: <20261203-mptcp-fixes-for-siocinq-v7-1-e6d589de9cf8@kernel.org>
References: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
In-Reply-To: <20261203-mptcp-fixes-for-siocinq-v7-0-e6d589de9cf8@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2609; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=6VrldBqjt9UkQaPnydok2PsNPlfPnqbkTMgSzFViTmE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIF54a7WnXarXE27NDRqlzyOeddUO7pAvvrSz9FLDjWJ
 fh5UtPcjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgIkUJzD8j9I2U4re5jA5SX55
 sDv/Hy7nA5fmnv/0sPT006IUsb7dZQy/2fRaj2/eUZpyNNnZtfvym+Q4uTnhd0q/dysq6Gx+blP
 HAAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Geliang Tang <tanggeliang@kylinos.cn>

On passive TFO, the map_seq of the skb carrying the data from the SYN is
set to -skb->len, computed on 32 bits, then shifted by ack_seq at the
3rd ACK until commit f03afb3aeb9d ("mptcp: drop
__mptcp_fastopen_gen_msk_ackseq()"). Either way, "ack_seq - map_seq" in
mptcp_inq_hint() is above INT_MAX while this skb is queued, and
SIOCINQ/FIONREAD/TCP_CM_INQ report INT_MAX. Since commit 7272d8131a9d
("mptcp: add receive queue awareness in tcp_rcv_space_adjust()"), this
also affects the receive buffer autotuning, in mptcp_rcv_space_adjust().

This has been reproduced with a new Packetdrill test, checking SIOCINQ
after the 3rd ACK, while the data received in the SYN are still queued:

  server-tfo-inq.pkt:17: runtime error in ioctl call: Bad ioctl optval: expected: 500 actual: 2147483647

Use mptcp_data_avail() (bytes_received - bytes_consumed) instead. With
it, the DATA_FIN is no longer counted while data are queued: SIOCINQ
then reports the number of bytes to read, as TCP does. TCP_CM_INQ, using
the same helper, no longer counts it either in this case, unlike TCP.

Counting the DATA_FIN in TCP_CM_INQ requires more modifications, which
will be done in net-next. Omitting it for the moment is fine: the hint
is only one byte lower than with TCP while data are queued, and it still
reports 1 once only the DATA_FIN is left, as TCP does to tell userspace
to continue reading until the EOF.

Note for the backports: a conflict is expected in v6.6, because commit
9426ce476a70 ("mptcp: annotate lockless access for RX path fields") is
not in this version. It can be resolved by using mptcp_data_avail() the
same way: this helper and the accounting of the TFO data are available
there too.

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v7: only the TFO fix of v6's patch 4, for -net, with an older Fixes tag
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b9c6e5a615c8..72be0a8f9d87 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2482,7 +2482,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 
 	skb = skb_peek(&sk->sk_receive_queue);
 	if (skb) {
-		u64 hint_val = READ_ONCE(msk->ack_seq) - MPTCP_SKB_CB(skb)->map_seq;
+		u64 hint_val = mptcp_data_avail(msk);
 
 		if (hint_val >= INT_MAX)
 			return INT_MAX;

-- 
2.55.0

