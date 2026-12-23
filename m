Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044071;
	b=L4NxPUwfsW/gAAXLHJvkkeu2ojx5oVwvsNZpDCMGQ+t5d8ZtWDdCI8xn2Aa3Dv14p5I0
	 9Psvq1durozg0fynvcOCO9AU7YITMBDBMMBnaLMg9fQDT0EQPei2q+KquteL18sSzVQiM
	 3/FTeQtgS4epkxch8iZA6d1x4z8ytDIFMHK2IPTYjQiG5grNSBsfDK7GMJ+8H4wTV8xjL
	 shRvzl5msoP87Uog/MbNP0+yYkIjCKwtPO6mvNsn0wv/BtozfccXa8adRsVe3y4d2QMgt
	 fU3iXKbw+THNXeg7YI5ld6wcur3RUZcFFRnq/eqrx5I9bezqa9iWcHd8l9MoMO2lEzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044071;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=1t8GctAkXRo8Bw68ACT17UsA4Cu/9p36pLnLOdnox7U=;
	b=C3SKfzEbTJRbsueAbsoeeCY8cCNO2C9Y2M1fIvTMOvLNFSaDixC107zrDVxbM6/+aCK1
	 nFqQi6AJ/K8v5WeSp51ejlxqZ3vOjLikedbsj4nCy4bSmVlUJ51JBpQhJXQyQul//bjWx
	 UkuZu12tGgoHVdfpw0icH18gsLUPxdlEaL6QR3t96YyifT37JjfMiGaiDGVCyqNshKulF
	 pgWDtj/U9vgGK2Vmko4ih4AgO3iChnCIHK8oE95U84/pFCmrrZ7KAebhJk7ksqZkyENzQ
	 OLi4WkeiaxFUtMJwAEa6mNNxy3ZH/loRUDcrSngliUFHdb3MKRlkVNOZ+FE3FM8ZiDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=binsMdHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA6A5606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=binsMdHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633D51F000D9;
	Wed, 23 Dec 2026 16:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044070;
	bh=1t8GctAkXRo8Bw68ACT17UsA4Cu/9p36pLnLOdnox7U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=binsMdHxFaZbtRd32e13HfRYUEXcuRVQlzjckGXUX3aQAIjq4CG0dZGW9/r9NEiBd
	 Py2gPKlAISZ74q9Q414g5xCI9u8TddTuGjfXSm7E7+lx5wvapjuTaDFiuFZsQnKKtH
	 5avmTTPA3u2GxYb+Rof8U+nU9h4v6Z8N2idgbQddnqxbWl15eBQ+cmqRTha9ut41/8
	 jvyiGt7A43jEJ13hA59mpOMPCJuHdUOtYhx88xB6fMsCdL3Uqf2+Q/6xCcOKsUMZjT
	 4zyonowzDV4kZJsoPYoz2lu49+1dIst4ppE3zb/Z+cyG41c8HkvHI09jXTk8wBYJkg
	 +gcBfAP4N73Ow==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:27 +0100
Subject: [PATCH mptcp-net v2 04/16] mptcp: reset MP_JOIN subflows on simult
 connect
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
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-4-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4819; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=hS5mTEwC1E1H/TB0uOKRbwr5yK6VomD7v745G0Qg/Mk=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1f85ovKKw1mzuw8dq0hnnBKW+KlaKz5vEFLqsylAo7
 Ivx6WrJjlIWBjEuBlkxRRbptsj8mc+reEu8/Cxg5rAygQxh4OIUgImkxzIyzNp35oT4l8+l+Ucq
 Jke66q5zfuOV/e9/LEs8Y9W1/Sl8XQz/y3/2P7be6mjV6/fxiqmiQ8RX15f/LHUuCqpYRRmUT0r
 jBQA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When the SYN of a new MP_JOIN subflow is answered with a SYN instead of
a SYN-ACK, TCP handles it as a simultaneous connect, and the subflow is
established without the MP_JOIN handshake: the peer's HMAC, normally
checked by subflow_finish_connect() when receiving the SYN-ACK, is never
received. This function is only called on the next packet, and then
resets the subflow, but the packet establishing the subflow is processed
before: with data, or urgent data, a warning was triggered in
subflow_data_ready(). Without MPTCP options, or with a reset, in reply
to the SYN or after the crossed SYN, the whole MPTCP connection could
fall back to TCP, depending on the peer's sequence number, while it
could still have other subflows.

The peer, or an attacker on the path of this new subflow, could then
trigger this warning, or force a fallback to TCP. Reset such subflows as
soon as they reach the ESTABLISHED state, before processing the packet,
as done when the SYN-ACK has no MP_JOIN option, and ignore the MPTCP
options received before. Subflows closed in the meantime never reach
this state: reset them when receiving the next packet.

This issue has been found by an AI code review agent (Sashiko), while
reviewing another fix, and confirmed with new Packetdrill tests: after
an ADD_ADDR, an MPTCP client creates a new subflow, and the peer replies
with a SYN, then an ACK with data, urgent data or without MPTCP options,
or a reset; or directly with a reset. Without this patch, the warning
was triggered:

  WARNING: net/mptcp/subflow.c:1634 at subflow_data_ready+0x11d/0x1a0, CPU#0: packetdrill/205
  Call Trace:
   <TASK>
   tcp_data_queue (net/ipv4/tcp_input.c:5791)
   tcp_rcv_state_process (net/ipv4/tcp_input.c:7706)
   tcp_v4_do_rcv (net/ipv4/tcp_ipv4.c:1925)
   tcp_v4_rcv (net/ipv4/tcp_ipv4.c:2310)
   (...)

And the connection fell back to TCP, e.g. after a reset:

  mp_join_client_syn_rst_seq1.pkt:32: error executing `test $(nstat -azj | jq '.kernel.MPTcpExtMPCapableDataFallback') -eq 0` command: non-zero status 1

Note for the backports: MPTCP_MIB_MPJOINSYNACKNOMPJOIN has been added in
v7.3, and reset_reason in v5.13: the lines using them can be dropped
before.

Fixes: ec3edaa7ca6c ("mptcp: Add handling of outgoing MP_JOIN requests")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: also reset the subflows closed before being established.
    (Clashiko, Sashiko)
v4: new, for an issue spotted by Sashiko

Note (Clashiko on v4, Sashiko): the comments about the MIB counter are
still valid: here too, no SYN-ACK with MP_JOIN has been processed.

Note (Clashiko, Sashiko): the packet causing the reset can still send a
SIGURG if it has a new urgent pointer. This is not new, and harmless: it
is the same when the SYN-ACK has no MP_JOIN option.

Note: with a simultaneous connect on the initial subflow, the first
received byte is dropped, and the MPTCP socket stays in SYN_SENT until
the next packet. These two other issues are fixed by "mptcp: keep the
first byte after a simult connect" and "mptcp: move to ESTABLISHED after
a simult connect", to be sent later.
---
 net/mptcp/options.c | 7 +++++++
 net/mptcp/subflow.c | 9 +++++++++
 2 files changed, 16 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 9964e049a12f..fe0e6ec25ccb 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1016,6 +1016,13 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		goto check_notify;
 	}
 
+	/* no MP_JOIN handshake: only accept resets, e.g. in reply to the SYN */
+	if (unlikely(subflow->request_join && !subflow->mp_join)) {
+		if (TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)
+			return false;
+		goto reset;
+	}
+
 	/* we must process OoO packets before the first subflow is fully
 	 * established. OoO packets are instead a protocol violation
 	 * for MP_JOIN subflows as the peer must not send any data
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 1729c4db5f77..b285bf8a7d3c 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -2001,6 +2001,15 @@ static void subflow_state_change(struct sock *sk)
 
 	__subflow_state_change(sk);
 
+	/* simult connect: the peer's HMAC was never checked */
+	if (unlikely(subflow->request_join && !subflow->mp_join &&
+		     sk->sk_state == TCP_ESTABLISHED)) {
+		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
+		subflow->reset_reason = MPTCP_RST_EMPTCP;
+		mptcp_subflow_reset(sk);
+		return;
+	}
+
 	/* Rx queue processing is unneeded, error reporting will take place at
 	 * __mptcp_close_ssk() time and subflow reset can't happen in case of
 	 * fallback: subflow_sched_work_if_closed() would be a no-op.

-- 
2.55.0

