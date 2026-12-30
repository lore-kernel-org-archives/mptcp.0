Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621961;
	b=cDCMAlHn4tN+zdtlsOviFMq3TtVapAVd9SCN1uFJlcvWUi6Dpm98o98n+krLRMqwrDnP
	 4/Aq3VVCy9tfSSPLPoss03D9oK+8/xz9o+dFuCyKnCA4dNdNP4PPcynN4MDYyBT7SMKBi
	 hucnQH9ErvyJgAjGP/JugyMy4uSTOqZq7FT0BmUgfg4BWVS1CbKRM0hVDB7WYcvPcXKIt
	 ZLUrLHcbHwYQTv/FvW0Xx4gUiZjIcoIbQY1LA7U4otoZS5LG9ljub7CER3aBQUB4h91xS
	 yMBBhJNREmG2qk92gsbVA1Ibhg8vdQB3/U8A0JSBb4qEInxxl0WkjSasA9wAV1gJCug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621961;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uTJA6THCXl0URNO4KDXO+rCevWbcsODqhv1fmR7l9+o=;
	b=VF38sMAAyYbfaIDcc3ce6pL77kiI3u/B5zz1qg/a/rdbmYTHluQGCVcPytspirUlapoY
	 S4uYXo0EhWaQwfk2QptEPronPOMZMxiUuRJWuG1BzzNnFmWxyXrcQXdr3+7JUtjRclsDu
	 VWQn+ejigWi1er7K+fGrN0Wths396EtEgvGnaq0hplL9fbFCndwxWs6PPqOKvCkZ3TsjB
	 kq/8k9lce62TPSiaUEi1qWiBgX3t95zytmeBYibG+BP41W4H+9/p5gnGJjJpYDMVrPN+X
	 2IDEkuq3M1r8oNrNzi/5HpGRvBEssY4fn/f7KDvB/vTDUowU4JTYozlfPwi4NyVBu3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMDYsMcU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B31606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMDYsMcU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3B391F000DA;
	Wed, 30 Dec 2026 09:12:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621961;
	bh=uTJA6THCXl0URNO4KDXO+rCevWbcsODqhv1fmR7l9+o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=fMDYsMcU5QVzqyFpD4vLEC4XGzLhacez4VRA4hWZ6hQ4VZVG+rBMeCKiQ1e5EFcTr
	 a4N3uf7AYGwVZS7AZkppxeEp4cUMB/rPBw3SOg6gmm6WRTHXjCDcuE709oyAM14D/R
	 8RoQusNUnjK3L44AwxmJskYhcj1//3K2K23n+GpvBhDqRyfi4B8BKcOMYQ6if2LJ/W
	 RGAzg4C66VHbb3qLN0GpZZGpT9jMT+aEm7JC0OludfMPJ7UnPjHtnEAthcAjRMO/ad
	 rLCE5FTPQL8rIZmHZzSvQVa2HYffkenXifiv6lq1Iu/AuirnSY7xD9rVhb0pwranhH
	 NSKzWDRosTpwg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:20 +0100
Subject: [PATCH mptcp-next mptcp-net v2 5/8] mptcp: propagate rcvbuf to new
 subflows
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-5-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3228; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=g7eYwZRA4xSQnG6gZzws9CyjQXKD6fbgyFqn4Gd5fJw=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTjNcYZ7cPTPkemLoxdudB34o7NpRKPZr4+/pUX8qO
 rrzL1Z+7ihlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIuCzD//z1s+9/eyDUvfS8
 1D6TMy5Sa/O0ve1jrjKslGQLfm0jUcLwz2SDkqD7mznzv0pxb9D79qbx9dLPaUfZlifLNTc9cHu
 kww0A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A subflow joining late, e.g. for a handover, can have a low throughput
until the end of the connection.

The receive buffer of the subflows is only updated when the one of the
MPTCP socket grows. A new subflow starts with the default size, and it
keeps it if the buffer of the MPTCP socket is already big enough for the
path, and no longer grows. The window announced by this subflow is then
limited to less than 100 KB with the default sysctl values.

Give the receive buffer of the MPTCP socket to the subflows when they
join the connection, if it is bigger.

This issue has been found by an AI code review agent, while checking a
patch modifying how the receive buffer of the subflows grows. It has
been reproduced with a handover to a new subflow in the middle of a
transfer, on paths with an RTT of 50 ms: the goodput dropped from 94 to
15 Mbit/s, in both directions. New Packetdrill tests also confirmed that
the receive buffer of the new subflow kept the default size.

Note for the backports: before commit b025461303d8 ("tcp: update
window_clamp when SO_RCVBUF is set"), in v7.1, tcp_set_rcvbuf() does not
exist: tp->window_clamp can be set to tcp_win_from_space(ssk, rcvbuf)
instead, as done in mptcp_rcv_space_adjust() before v6.18.

Fixes: a6b118febbab ("mptcp: add receive buffer auto-tuning")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v2: new, for mptcp-next, for an issue found while reviewing "mptcp:
    avoid underflow when growing subflow rcvbuf", from Lin Lei.

Notes:
- A concurrent growth is not missed: a passive join is finished when the
  msk is not owned by the user, or when it is released, and an active
  one with the subflow lock, which mptcp_rcv_space_adjust() takes after
  having updated the msk.
- With the first patch of this series, the subflows also follow when the
  buffer of the MPTCP socket is already big enough, but still only when
  more data is read per RTT than before: a new subflow can still keep
  the default size.
---
 net/mptcp/protocol.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index b131777aa5dc..c14a664087db 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1122,6 +1122,8 @@ void mptcp_data_ready(struct sock *sk, struct sock *ssk)
 
 static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 {
+	int rcvbuf = READ_ONCE(((struct sock *)msk)->sk_rcvbuf);
+
 	/* some data can already be mapped if the join has been deferred */
 	if (!mptcp_subflow_ctx(ssk)->map_valid)
 		mptcp_subflow_ctx(ssk)->map_seq = READ_ONCE(msk->ack_seq);
@@ -1129,6 +1131,12 @@ static void mptcp_subflow_joined(struct mptcp_sock *msk, struct sock *ssk)
 	/* an active join is added once fully established, see options.c */
 	if (!mptcp_subflow_ctx(ssk)->request_join)
 		set_bit(MPTCP_JOINED, &msk->flags);
+	/* else, not updated until the msk rcvbuf grows again */
+	if (rcvbuf > ssk->sk_rcvbuf &&
+	    !(ssk->sk_userlocks & SOCK_RCVBUF_LOCK)) {
+		WRITE_ONCE(ssk->sk_rcvbuf, rcvbuf);
+		tcp_set_rcvbuf(ssk, rcvbuf);
+	}
 	mptcp_event(MPTCP_EVENT_SUB_ESTABLISHED, msk, ssk, GFP_ATOMIC);
 }
 

-- 
2.55.0

