Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353282;
	b=0E/FCnm+FlAXr6WS3OFSDe7IwbZjiJCcT6rAgWjqq9KO50wQ0mv718mejFGK/VhAnbLh
	 P4NygMSvxJR7Tt7FWZXcUyudr9opEkPhNhcYIYBCCUXk4JTe4TRP7e9c+4Dh76J2H0ZpA
	 TGPug/nUEhFBfyhZxvR4f793HF8tWU/3xoYUcs0FR/DNSXoCv8HR4Gt0eb/dBJcYnqqz5
	 AxMSvr54fNseXxPUwKhEl0B6h6HjpouvYkAv08A3dph5Xf+LjcecEckX5yCI4V92BwL41
	 kIPK3kcWKI+3MkLJL+CfmG6r+wsLoHHgMDWwm3kNAmkxdgRVMd+rwomOOIM/h8+STYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353282;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4zZISKOWT9WzoGpvtG6mpTMzh/adDzG9fuvBChCSHuc=;
	b=ZkvIM1AJMOMIaE/zJusiQK4S2MF2aCy4yq+Yo4sx5B1KxwXvQmQhUcLGNKA53LAg6iII
	 Sa9hpt/hzt3ahTEVH9KYjkAs1AuFObQMRB6M+NOKxrkTdXhQinomJKe0ENMAhn70sEs3m
	 P/GMn7X1LrChi600GYOZx2y9AMtu28PL/CrwYjDv46kGOV0ajApWIxUc22ZVsf984K5+b
	 D07dp16f063blo8BeINufR+Xy0vHxjIa3h+AILBt+xIx6RFxzKdpslihKcn0TwPpqhTRl
	 tTl72WrZzK5r1cQUL88xiWrft2O6a91n7hhaCKUk29coSq6zvYFIq/TngTiR0OF5FaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1qTSjzh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52926606A326;
	Tue, 15 Dec 2026 16:48:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1qTSjzh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1251F01564;
	Tue, 15 Dec 2026 16:47:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353282;
	bh=4zZISKOWT9WzoGpvtG6mpTMzh/adDzG9fuvBChCSHuc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=a1qTSjzhblR1B5t9h9dU3awEtH3gy9pZj1BCG8Jwhp4SxuzoLWUNkn5o5Ew0S6E5P
	 g8IYRrLRkzainOVQ8KYFzeAfbYVCWrAY7Tmki2JCztd4H86hRgVt/Cq5C+wIrPIt/l
	 zAYhUO6T+yDow76Pff4n6KtR0nuBs82v4NNx/9J67XmHMYC6z/y8E3jGIJgPx8AwOZ
	 ZN9kwkE6JGg4BaJnoaNeHRFD/9X5AzykEKoo9z+4kOWSh3TJIZtI3mh/SV0kdZV+h8
	 9SjGIfWrtq9D6l3TurvBOmph/Vywp3kngiWhSikwAn1vqvyiTqnXAr+7cd8JX/cw5s
	 nUNVmVsY/n+nw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:12 +0100
Subject: [PATCH net 7/9] mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-7-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Geliang Tang <geliang@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2559; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=tvaMZ70dJc4xNeyyHjQAC81cLCx/8MeZKKZexuk9sss=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV8zVEvD2fB2297GPDqLx/RkxDlJblfDeFa/yaAVMlF
 998d56/o5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIO+owMK25HCvwRKdFUqr9+
 5+afZZLKDXdinjU1d65iU2lsfJizgZHh0f5pxjnPJ/h5zn3ZqHbkSrrQTSNfx7TlL286ThdT2ba
 YEwA=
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
Cc: stable@vger.kernel.org
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/protocol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 98467231dbf3..86c468aa34a4 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2424,7 +2424,7 @@ static unsigned int mptcp_inq_hint(const struct sock *sk)
 
 	skb = skb_peek(&sk->sk_receive_queue);
 	if (skb) {
-		u64 hint_val = READ_ONCE(msk->ack_seq) - MPTCP_SKB_CB(skb)->map_seq;
+		u64 hint_val = mptcp_data_avail(msk);
 
 		if (hint_val >= INT_MAX)
 			return INT_MAX;

-- 
2.55.0

