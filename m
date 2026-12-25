Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201489;
	b=CTmKEL/IElVLcIsXZb3r9/zTyd2x8/P3SgKvhuFvzWpt1THBjsdN5QhvGHZ7ur43V2eQ
	 BXZj3mGwM4vy4I6m1J43h20HeN3/03it6w0Q2bPYQgmC8YEDhrGrgmj45zd+jawFEKCQ4
	 rIAD6WACpX1TiV2hd72uk5QV/V3MFXYvqYr+XDOfwFhcqxDtCqGeubhQ5dEJSb1Eo6xbc
	 bMItFiiVw2mYaCI5QgR1FV3O+PUdKMpuzs9FZjFJBpJyEIbDwEC6dwSo369hSotn/+25t
	 bK1d5STJNkz6B0XjniRkrgE0Urkh8ElsCj6/N1uGhKz3OdgqJZOCxFqSUmvwoz6Rd9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201489;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p5jWGoqpwMm1hZvKaWkoE/rgBmZqmNcoA0BNjNuqXPA=;
	b=3snth2SsTTW3+RTU4ugD1dOWCqu2YPOlm7oQNDXw+IWf0v+r7JAYWmH5Wfp+7Vqf/+Ks
	 8ml3qTH9aKBBuoBzVsLpRMQ5lzvxnxFjrusMH0Hl3UUCjg6G4dKfxSDacVT3KvlIQRfw5
	 mFRboztozmwsyoedOjPzraCu1klsvItOVFZv0Wl/xxZ/DiR6xS5gOmqU198JGhKXMUGEB
	 O72AxG19Stvir9DGmTJnS65mMoBlCfMVnedRSZCVANNPXlLc5BIXxAfMIJPmhjZTHRt6t
	 kgLKtVTvDdy9lC7Pvf+sb1MkID3sMCqRILcQHmrAXsw2Nz8bTVUYn034ic/O60uoSDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyG8gq8u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28C6606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iyG8gq8u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064B81F000D9;
	Fri, 25 Dec 2026 12:24:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201489;
	bh=p5jWGoqpwMm1hZvKaWkoE/rgBmZqmNcoA0BNjNuqXPA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=iyG8gq8uYIt5l7MvP3ek4IgL99H0eC5aqmISQAL8OuVfr236FqJrwrVLsqv8lFoMq
	 CwB0Ble5OlJs5YLMhL80IN4u9JN4Nki3qmNZMxpfd0yNOX26ncQQTwxYHGRluLuEob
	 QtPqgZX5Hgqk1kWHFJOlX2a1QULssUGhe/QfGzK7jWpNfe51ZrmjcfDt3T9dXooEMU
	 ALNkxN2Z7nNFbOZ8cf7NtBgFdQT65Aa0pB9+JGG+pCYVBFiLZU9Tgh1R7xiZsrdOjm
	 vWdel3lhC/cKQww9R/UUAzLXwgfvJCoO2hkgFGEs/b+58LRGrM5DJ3+7YOrO5H+Nuw
	 0JeI2U26755ug==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:09 +0100
Subject: [PATCH mptcp-net v3 05/19] mptcp: reset MP_JOIN subflows on simult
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-5-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5442; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=TLV709r0YcovRg40U4JbFL/DYPwyMaCV0DZiuUBTDd8=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EhouT+oPz9wb/vvXepNW1ziFN99kmJWvuFpm8xyb8
 uRXaUJGRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwETW7mP4K6zxf/fjy4fWHNB/
 7L450kWGN+bcinizLNc7Vpd+HdRhZWVk+O79Rnzyi+3Tz4RPvsVpnRqie8PT9k0gI7ex3a4Kwxe
 6LAA=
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
Changes in v3: set the reset reason, and count the subflows closed
    before being established. (Clashiko)
Changes in v2: also reset the subflows closed before being established.
    (Clashiko, Sashiko)
v4: new, for an issue spotted by Sashiko

Note (Clashiko on v4, Sashiko): the comments about the MIB counter are
still valid: here too, no SYN-ACK with MP_JOIN has been processed.

Note (Clashiko, Sashiko): the packet causing the reset can still send a
SIGURG if it has a new urgent pointer. This is not new, and harmless: it
is the same when the SYN-ACK has no MP_JOIN option.

Note (Clashiko): two resets can be sent if a subflow being closed
receives new data. Harmless, and the same with the other resets sent
from check_fully_established().

Note (Clashiko): the reason given by the peer when it resets the subflow
in reply to the SYN is still ignored. This is not new, and fixed by a
patch for mptcp-next: "mptcp: get the reset reason in reply to an
MP_JOIN".

Note: with a simultaneous connect on the initial subflow, the first
received byte is dropped, and the MPTCP socket stays in SYN_SENT until
the next packet. These two other issues are fixed by "mptcp: keep the
first byte after a simult connect" and "mptcp: move to ESTABLISHED after
a simult connect", to be sent later.
---
 net/mptcp/options.c | 9 +++++++++
 net/mptcp/subflow.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 9964e049a12f..5dfa29f9e35d 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1016,6 +1016,15 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 		goto check_notify;
 	}
 
+	/* no MP_JOIN handshake: only accept resets, e.g. in reply to the SYN */
+	if (unlikely(subflow->request_join && !subflow->mp_join)) {
+		if (TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)
+			return false;
+		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
+		subflow->reset_reason = MPTCP_RST_EMPTCP;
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

