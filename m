Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485989;
	b=0MhgGX80NNtG92/p/rRRcHUNg2LjJFCV/x8AW80DqrDgAstz9ORtKjPJyaxEiOD7z/aj
	 Ouhc3HRlEQoviuYHy7MfNrBIp51dH6V3hjLHdVm/YrdzSakSPB5/ekZWPxrXFGEX7Rty/
	 UoPBcr4purh7mT7mUSIRUiqADncW8h2DQaN22bu46EHpXtjyCIn0JARUh9mQ7LJvWaL1L
	 1Du/0wudnEezwQbmR+0XgW6G6ULjJmhjpTem7lBxvbVzuXGzvSo3rk/31Cz/GMHfjRFfQ
	 e/FW4AhZGSlvBCZC/HdmA92FFmwzysOvi6Ht9zaCC9y9VEvbbuRmIX8y9ONZ0UnGRlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485989;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/X1tqC4iIKczg3u11x8tedj2awqnjTlhDWig2lBDj9s=;
	b=b04DX6Yhq3FN7vmJCbafKYGF7O35vgH+LqomWYATd6u3jJEub9q10vgtVBdPmaWx1FUe
	 N6N8nadtXEZfZte/L23sNYQnshaP1tl+O2uCuXYN2RTo6KXyQ5WRKxlI6FKM5k/Erf147
	 pF9BPfVk6AogrFJd4g/GvdSQywUw1F/UAQRCpmdJgUVYe9NFScrfhwFluJEXI3buHCLQf
	 7udXy9kdCIvh1FMMfaNF4xWvWzYSsLha02RFPJX7lts2UkvTSauK7jF0VrzSyPCInZqOP
	 wEvqN5uLZbxy4ibPK2Nu5iam7Uvdhqi/cWu35Xsd1r/lq6Yukcwazxrp6UUYZ6KJf8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZxymMnw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD5E8606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FZxymMnw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 542031F000DC;
	Mon, 28 Dec 2026 19:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485989;
	bh=/X1tqC4iIKczg3u11x8tedj2awqnjTlhDWig2lBDj9s=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=FZxymMnwSx0iahsc/pi7DAP3uehw70b5KaYDsx9Qm2cDujkfEFhfyQ9dLFeXP6B/5
	 Dtn5+VAkFsEu0mJFDyCdDpZBgj9WDu05iSg6092H7Ao7usmapMCkrjTx/Hiku8JvL8
	 nVL60Xcv37/6fg2kJEkXI+DqvtzBsxkwMoVVCRcJxwBBgk2m7zVdKcBM4V1FWes61C
	 c1ILR5mOXQfybfZTtLTV0OziZWChPCv5okKKOrCUFusNo8/bWl+4BO6XEMlw9l0pHh
	 IjjGScjORfGwiJvKsYL8DzGi9W53oB17d6s/5pcz9B0a1QBbGsL6PvZsBC9RoI6AWX
	 D5Gld5eWwybFw==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:25:47 +0100
Subject: [PATCH mptcp-net v4 05/19] mptcp: reset MP_JOIN subflows on simult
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-5-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5717; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=D7cGXRIy11NXH6R77htoeyZMx61YhtJtCDFXsNcaZ2Y=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtl/95iWl1Hdlr82d7qOf45aXbmXULTitlWtywWf75
 g96EX/WdpSyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAExEzJvhf1Qk55NZ05fqNrFt
 W5HyUuFy2L/CPSz5XNxifhEnrJoqzjL8lYniP93PKHK05lD/piUvt6obCh1YeqLhU0Pe46/lTbo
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
before. In v5.15 and older, the check in subflow_state_change() has to
be added before the one for the simultaneous connect: the latter would
make the whole connection fall back to TCP.

Fixes: ec3edaa7ca6c ("mptcp: Add handling of outgoing MP_JOIN requests")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4: commit msg: order of the checks in the note for the
    backports. (Clashiko)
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

