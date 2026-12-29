Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586916;
	b=3SjpuzsB8Fi+wh95QzdXg5oQH2cV5Rm5QgmhxlPtEuZ7AeD2hXgdQG3FzLsWLTAiSF4b
	 sjA5Hk9nhbTHm3mHU+20Tldjc2USiy3aX8DIbrlQg2CeeAd0k9xstsaKLxWW2zDh4umfx
	 lDGvj85nsiLSbXLshKZjhsqcd9fU+zlCqSXuSRVpGwXtE+WLSaknpO1tt7dUQGMlsaNEJ
	 ncC8ANhTqWMvhCbaBCVjvgo412BfYePQw9cesrjYh33hCLuqNagDBogNnqONqpGVtdIKk
	 NPBDghw6+jgQXyd1TmBbXFfuqj90KPjLUIFu8IhwxIVGMOLXJ0K7ZFMV/uT39DQc7bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586916;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MrbZghZOH0q3PibidqbaP9vg6KBIzvpSugJX+JVq9ZM=;
	b=vnff+UtFmymmi8No4IY7AusvnynUTeGx+yivVQrJOh2IBu7KW7h1Ez8M5R9+pX4cVka7
	 cb1IRITKFWtPRsDBNNQSl3ksj1QPqxYkvQouji0ZyUqJF2HmT5iVvGNWgCnoFusIr7cSE
	 cBq0+m8D7aS8fKyXDBH0w3Lu27C7/c8YgoeqOhyrK/aGshln8jpCelb/I1qQTumF9W4wB
	 foKioioRZsahMuvznHwjyIAmyk1owaa9thlbP+LobZ56JacO+WDsZeS+sD0r63MTr1Mrj
	 YHaZXsVOEtibDIWkQlJT9LFijwfmywdzg/XszXYokimdexewtfznomiK4ULZOtf9MIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFYxLo3l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747F5606A31F;
	Tue, 29 Dec 2026 23:28:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jFYxLo3l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAE151F000DC;
	Tue, 29 Dec 2026 23:28:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586916;
	bh=MrbZghZOH0q3PibidqbaP9vg6KBIzvpSugJX+JVq9ZM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jFYxLo3lCJ4PVpTEVtBsiW6ml8SW1XfwAsVP0Dx1SpeEpKUFMoYIkqQElCZFkqoK1
	 8mWieGpc5GR8ys7WY18XaspAe168D3A8JAYy+MLbx9HCIO3nE91hy3wAB0e5Z1JcQH
	 MvRekTxYp9bOILVl2cBbKHvcExQJgjHahUArZ4Ff+JtMObHlsCu+y5uj7l/OOuXnXf
	 y1iDBXoaVU52/3QeIsaZb8rCLns/rlun4b2n151OTp+drSrcAP3lEWGIL3EGZQoWfq
	 ed7+B2RML6wRZK5vTKvk8o6W7oiYJUKBF/reGxMSAtM/lasR1yjBQ1UKRaU13hHH7c
	 cRWaB3lWh969g==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:09 +0100
Subject: [PATCH net 01/11] mptcp: reset MP_JOIN subflows on simult connect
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-1-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5751; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=BOTo6KM2xFLJgWJA5zcAskAJc8bYs5opXQdK7m1SzXM=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnIT7Y67cENIJ+pg721tdeecE1uSkv0U352kEyqlYF
 LLYySh3lLIwiHExyIopski3RebPfF7FW+LlZwEzh5UJZAgDF6cATGTzbYb/ro2if6sTIjlbLFl2
 PA/hipA24HBtvtg5QeiO7YmotX6SDH84w36HHn5UMlFycrVA0M8SeeVmab5IoYnvLUU+F5l/WcI
 LAA==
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
trigger this warning, or force a fallback to TCP. More importantly, its
data and MPTCP options were accepted, while it never proved that it
knows the keys of this connection. Reset such subflows as soon as they
reach the ESTABLISHED state, before processing the packet, as done when
the SYN-ACK has no MP_JOIN option, and ignore the MPTCP options received
before. Subflows closed in the meantime never reach this state: reset
them when receiving the next packet.

This issue has been found by an AI code review agent (Sashiko), while
reviewing another fix, and confirmed with new Packetdrill tests: after
an ADD_ADDR, an MPTCP client creates a new subflow, and the peer replies
with a SYN, then an ACK with data, urgent data or without MPTCP options,
or a reset; or directly with a reset. Without this patch, the data was
passed to the application, and the warning was triggered:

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
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: the comments about MPTCP_MIB_MPJOINSYNACKNOMPJOIN are still valid:
here too, no SYN-ACK with MP_JOIN has been processed.

Note: the packet causing the reset can still send a SIGURG if it has a
new urgent pointer. This is not new, and harmless: it is the same when
the SYN-ACK has no MP_JOIN option.

Note: after a fallback to TCP, check_fully_established() is no longer
called. This is harmless: tcp_shutdown() waits for the ESTABLISHED
state, where the subflow is reset, and a subflow closed before that no
longer passes data to the MPTCP socket.

Note: two resets can be sent if a subflow being closed receives new
data. Harmless, and the same with the other resets sent from
check_fully_established().

Note: "mptcp: get the reset reason in reply to an MP_JOIN" is going to
be sent to net-next later: the reason given by the peer when it resets
the subflow in reply to the SYN is still ignored, this is not new.

Note: "mptcp: keep the first byte after a simult connect" and "mptcp:
move to ESTABLISHED after a simult connect" are going to be sent to -net
later. They fix two other issues with the initial subflow: its first
received byte is dropped, and the MPTCP socket stays in SYN_SENT until
the next packet.
---
 net/mptcp/options.c | 9 +++++++++
 net/mptcp/subflow.c | 9 +++++++++
 2 files changed, 18 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index ddf62c610397..4ac0f916e40d 100644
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
index 0352a7ea8960..d9f88f73ab15 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1987,6 +1987,15 @@ static void subflow_state_change(struct sock *sk)
 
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

